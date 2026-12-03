// D05: callout through the JsonPlaceholder Named Credential (no URL or secret in code)
HttpRequest req = new HttpRequest();
req.setEndpoint('callout:JsonPlaceholder/users/1');
req.setMethod('GET');
HttpResponse res = new Http().send(req);
System.debug('STATUS: ' + res.getStatusCode());
Map<String, Object> user = (Map<String, Object>) JSON.deserializeUntyped(res.getBody());
System.debug('NAME: ' + user.get('name') + ' | EMAIL: ' + user.get('email') + ' | COMPANY: ' + ((Map<String, Object>) user.get('company')).get('name'));
System.debug('BODY: ' + res.getBody());
