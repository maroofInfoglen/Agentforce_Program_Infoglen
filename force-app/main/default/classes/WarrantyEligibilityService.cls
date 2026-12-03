/**
 * D09: Agent action that checks whether a NovaHome appliance is still under warranty.
 * Exposed to Flow and Agentforce through @InvocableMethod. The labels and descriptions
 * below are read by the LLM when it decides whether and how to call this action, so keep them precise.
 */
public with sharing class WarrantyEligibilityService {

    public class Request {
        @InvocableVariable(
            label='Serial Number'
            description='Product serial number printed on the appliance label, for example NH-RF-1001. Required.'
            required=true)
        public String serialNumber;

        @InvocableVariable(
            label='Customer Email'
            description='Email address the customer registered the warranty with. Optional; when provided it must match the registered owner.'
            required=false)
        public String customerEmail;
    }

    public class Result {
        @InvocableVariable(label='Is Eligible' description='True when the warranty is Active and not past its expiry date, so a free repair claim can be opened.')
        public Boolean isEligible;

        @InvocableVariable(label='Reason' description='Plain-language explanation of the eligibility decision to share with the customer.')
        public String reason;

        @InvocableVariable(label='Product Name' description='Appliance model covered by the warranty.')
        public String productName;

        @InvocableVariable(label='Warranty Status' description='Stored warranty status: Active, Expired, Claimed or Void.')
        public String warrantyStatus;

        @InvocableVariable(label='Coverage Type' description='Standard manufacturer warranty or Extended Care plan.')
        public String coverageType;

        @InvocableVariable(label='Expiry Date' description='Date the warranty coverage ends.')
        public Date expiryDate;

        @InvocableVariable(label='Days Remaining' description='Number of days of coverage left; 0 or negative when expired.')
        public Integer daysRemaining;
    }

    @InvocableMethod(
        label='Check Warranty Eligibility'
        description='Checks whether a NovaHome appliance is still covered by warranty using its serial number (and optionally the customer email). Returns eligibility, a plain-language reason, product name, coverage type, expiry date and days remaining.'
        category='NovaHome')
    public static List<Result> checkEligibility(List<Request> requests) {
        Set<String> serials = new Set<String>();
        for (Request req : requests) {
            if (req != null && String.isNotBlank(req.serialNumber)) {
                serials.add(req.serialNumber.trim().toUpperCase());
            }
        }

        Map<String, Warranty__c> bySerial = new Map<String, Warranty__c>();
        if (!serials.isEmpty()) {
            for (Warranty__c w : [
                SELECT Serial_Number__c, Product_Name__c, Status__c, Coverage_Type__c,
                       Expiry_Date__c, Customer_Email__c
                FROM Warranty__c
                WHERE Serial_Number__c IN :serials
                WITH USER_MODE
            ]) {
                bySerial.put(w.Serial_Number__c.toUpperCase(), w);
            }
        }

        List<Result> results = new List<Result>();
        for (Request req : requests) {
            results.add(evaluate(req, bySerial));
        }
        return results;
    }

    private static Result evaluate(Request req, Map<String, Warranty__c> bySerial) {
        Result res = new Result();
        res.isEligible = false;

        if (req == null || String.isBlank(req.serialNumber)) {
            res.reason = 'A serial number is required. It is printed on the label inside the appliance door or on the back panel.';
            return res;
        }

        String serial = req.serialNumber.trim().toUpperCase();
        Warranty__c w = bySerial.get(serial);
        if (w == null) {
            res.reason = 'No NovaHome warranty is registered for serial number ' + serial + '. Please double-check the serial number on the appliance label.';
            return res;
        }

        if (String.isNotBlank(req.customerEmail)
                && (w.Customer_Email__c == null || !w.Customer_Email__c.equalsIgnoreCase(req.customerEmail.trim()))) {
            // Do not reveal any warranty details to someone who is not the registered owner.
            res.reason = 'The email address does not match the registered owner of this warranty, so details cannot be shared.';
            return res;
        }

        res.productName = w.Product_Name__c;
        res.warrantyStatus = w.Status__c;
        res.coverageType = w.Coverage_Type__c;
        res.expiryDate = w.Expiry_Date__c;
        res.daysRemaining = w.Expiry_Date__c == null ? null : Date.today().daysBetween(w.Expiry_Date__c);

        if (w.Status__c == 'Void') {
            res.reason = 'This warranty has been voided and is no longer valid.';
        } else if (w.Status__c == 'Claimed') {
            res.reason = 'A claim has already been used on this warranty, so it is not eligible for another free repair.';
        } else if (w.Expiry_Date__c == null || w.Expiry_Date__c < Date.today() || w.Status__c == 'Expired') {
            res.reason = 'The ' + w.Coverage_Type__c + ' warranty for the ' + w.Product_Name__c + ' expired on '
                + (w.Expiry_Date__c == null ? 'an unknown date' : w.Expiry_Date__c.format())
                + '. Paid repair options are available.';
        } else {
            res.isEligible = true;
            res.reason = 'The ' + w.Product_Name__c + ' is covered by a ' + w.Coverage_Type__c + ' warranty until '
                + w.Expiry_Date__c.format() + ' (' + res.daysRemaining + ' days remaining). A free repair claim can be opened.';
        }
        return res;
    }
}
