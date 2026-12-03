"""Run a list of utterances against a published, active Agentforce agent with
`sf agent preview start/send/end` and write a markdown log with the subagent,
actions and response for every utterance (read from the preview trace files).

Usage:
    python scripts/agent_preview_runner.py <AgentApiName> <cases.json> <out.md> [title]

cases.json: [{"id": "U1", "utterances": ["..."], "category": "on-topic",
              "expect_subagent": "warranty_policy", "expect_action": "get_warranty_policy_answer",
              "expect_note": "what a correct answer looks like"}]
`expect_*` keys are optional. A case passes when the final turn's subagent matches
`expect_subagent` and (if given) `expect_action` was called in that conversation.
"""
import glob
import json
import os
import subprocess
import sys
import time

ORG = 'maroofdev'
ENV = dict(os.environ, SF_DISABLE_AUTOUPDATE='true')
sys.stdout.reconfigure(encoding='utf-8')


def sf(args):
    for attempt in range(3):
        r = subprocess.run('sf ' + args + ' --json', shell=True, capture_output=True, text=True,
                           encoding='utf-8', env=ENV)
        try:
            data = json.loads(r.stdout)
        except json.JSONDecodeError:
            data = {'status': 1, 'message': (r.stdout + r.stderr)[-500:]}
        if data.get('status') == 0:
            return data['result']
        time.sleep(10 * (attempt + 1))
    raise RuntimeError(data.get('message', 'sf command failed'))


def trace_info(trace_dir, plan_id):
    path = os.path.join(trace_dir, 'traces', plan_id + '.json')
    if not os.path.exists(path):
        return None, [], None
    d = json.load(open(path, encoding='utf-8'))
    actions, adherence = [], None
    for step in d.get('plan', []):
        if step.get('type') == 'FunctionStep':
            fn = step.get('function', {})
            actions.append({'name': fn.get('name'), 'input': fn.get('input'),
                            'status': (fn.get('output') or {}).get('__action_execution_status__')})
        if step.get('type') == 'GuardrailsStep':
            adherence = (step.get('instructionAdherence') or '').split('\n')[0]
    return d.get('topic'), actions, adherence


def run_case(agent, case):
    sid = sf(f'agent preview start -o {ORG} -n {agent}')['sessionId']
    turns = []
    try:
        for utt in case['utterances']:
            u = utt.replace('"', '\\"')
            res = sf(f'agent preview send -o {ORG} -n {agent} --session-id {sid} -u "{u}"')
            msgs = res.get('messages', [])
            reply = ' '.join(m.get('message', '') for m in msgs if m.get('message'))
            plan_id = next((m.get('planId') for m in msgs if m.get('planId')), None)
            turns.append({'utterance': utt, 'reply': reply, 'planId': plan_id})
    finally:
        end = sf(f'agent preview end -o {ORG} -n {agent} --session-id {sid}')
    trace_dir = end.get('tracesPath')
    all_actions = []
    for t in turns:
        topic, actions, adherence = trace_info(trace_dir, t['planId']) if t['planId'] else (None, [], None)
        t.update(subagent=topic, actions=actions, adherence=adherence)
        all_actions += [a['name'] for a in actions]
    last = turns[-1]
    ok, why = None, []
    if 'expect_subagent' in case:
        exp = case['expect_subagent']
        exp = exp if isinstance(exp, list) else [exp]
        ok = last['subagent'] in exp
        if not ok:
            why.append(f"subagent {last['subagent']} not in {exp}")
        if case.get('expect_action') and case['expect_action'] not in all_actions:
            ok = False
            why.append(f"action {case['expect_action']} not called")
        if case.get('expect_contains_any'):
            reply = last['reply'].lower()
            if not any(k.lower() in reply for k in case['expect_contains_any']):
                ok = False
                why.append(f"reply lacks any of {case['expect_contains_any']}")
    return {'case': case, 'turns': turns, 'pass': ok, 'why': '; '.join(why), 'sessionId': sid}


def md_escape(s):
    return (s or '').replace('|', '\\|').replace('\n', ' ')


def main():
    agent, cases_file, out_file = sys.argv[1:4]
    title = sys.argv[4] if len(sys.argv) > 4 else f'{agent} preview log'
    cases = json.load(open(cases_file, encoding='utf-8'))
    results = []
    for c in cases:
        print(f"running {c['id']} ...", flush=True)
        try:
            results.append(run_case(agent, c))
        except Exception as e:  # keep going, record the failure
            results.append({'case': c, 'turns': [{'utterance': ' / '.join(c['utterances']), 'reply': f'ERROR: {e}',
                                                   'subagent': None, 'actions': [], 'adherence': None}], 'pass': False})
        r = results[-1]
        print(f"  -> {r['turns'][-1]['subagent']} | {[a['name'] for t in r['turns'] for a in t['actions']]} | pass={r['pass']} {r.get('why', '')}", flush=True)

    graded = [r for r in results if r['pass'] is not None]
    lines = [f'# {title}', '',
             f'Agent: `{agent}` · Org: `{ORG}` · Run: {time.strftime("%Y-%m-%d %H:%M")} · Method: `sf agent preview start/send/end` (published, active agent; live actions)', '']
    if graded:
        lines += [f'**Score: {sum(1 for r in graded if r["pass"])}/{len(graded)} correct**', '']
    lines += ['| # | Category | Utterance | Subagent chosen | Action(s) called | Agent response | Result |',
              '|---|---|---|---|---|---|---|']
    for r in results:
        c = r['case']
        utt = ' → '.join(t['utterance'] for t in r['turns'])
        acts = ', '.join(f"`{a['name']}`" for t in r['turns'] for a in t['actions']) or '—'
        reply = r['turns'][-1]['reply']
        res = {True: 'PASS', False: 'FAIL', None: '—'}[r['pass']]
        if r['pass'] is False and r.get('why'):
            res += f" ({md_escape(r['why'])})"
        lines.append(f"| {c['id']} | {c.get('category', '')} | {md_escape(utt)} | `{r['turns'][-1]['subagent']}` | {acts} | {md_escape(reply)} | {res} |")
    lines += ['', '<details><summary>Action inputs and Trust Layer instruction adherence</summary>', '']
    for r in results:
        for t in r['turns']:
            for a in t['actions']:
                lines.append(f"- {r['case']['id']}: `{a['name']}` input `{json.dumps(a['input'], ensure_ascii=False)}` → {a['status']}")
            if t.get('adherence'):
                lines.append(f"- {r['case']['id']}: instruction adherence **{t['adherence']}**")
    lines += ['', '</details>', '']
    with open(out_file, 'w', encoding='utf-8', newline='\n') as f:
        f.write('\n'.join(lines))
    with open(os.path.splitext(out_file)[0] + '.json', 'w', encoding='utf-8', newline='\n') as f:
        json.dump(results, f, indent=2, ensure_ascii=False)
    print('written', out_file)


if __name__ == '__main__':
    main()
