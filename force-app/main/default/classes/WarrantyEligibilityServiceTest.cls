@IsTest
private class WarrantyEligibilityServiceTest {

    @TestSetup
    static void setup() {
        Account acc = new Account(Name = 'Test Household');
        insert acc;
        insert new List<Warranty__c>{
            new Warranty__c(Account__c = acc.Id, Serial_Number__c = 'T-ACTIVE', Product_Name__c = 'Test Fridge',
                Purchase_Date__c = Date.today().addMonths(-2), Warranty_Months__c = 12,
                Status__c = 'Active', Coverage_Type__c = 'Standard', Customer_Email__c = 'owner@example.com'),
            new Warranty__c(Account__c = acc.Id, Serial_Number__c = 'T-EXPIRED', Product_Name__c = 'Test Washer',
                Purchase_Date__c = Date.today().addMonths(-30), Warranty_Months__c = 24,
                Status__c = 'Active', Coverage_Type__c = 'Standard', Customer_Email__c = 'owner@example.com'),
            new Warranty__c(Account__c = acc.Id, Serial_Number__c = 'T-CLAIMED', Product_Name__c = 'Test Oven',
                Purchase_Date__c = Date.today().addMonths(-1), Warranty_Months__c = 12,
                Status__c = 'Claimed', Coverage_Type__c = 'Standard', Customer_Email__c = 'owner@example.com'),
            new Warranty__c(Account__c = acc.Id, Serial_Number__c = 'T-VOID', Product_Name__c = 'Test Dryer',
                Purchase_Date__c = Date.today().addMonths(-1), Warranty_Months__c = 12,
                Status__c = 'Void', Coverage_Type__c = 'Extended', Customer_Email__c = 'owner@example.com')
        };
    }

    private static WarrantyEligibilityService.Result run(String serial, String email) {
        WarrantyEligibilityService.Request req = new WarrantyEligibilityService.Request();
        req.serialNumber = serial;
        req.customerEmail = email;
        return WarrantyEligibilityService.checkEligibility(new List<WarrantyEligibilityService.Request>{ req })[0];
    }

    @IsTest
    static void activeWarrantyIsEligible() {
        Test.startTest();
        WarrantyEligibilityService.Result res = run(' t-active ', 'OWNER@example.com');
        Test.stopTest();
        Assert.isTrue(res.isEligible, res.reason);
        Assert.areEqual('Test Fridge', res.productName);
        Assert.isTrue(res.daysRemaining > 0);
        Assert.isTrue(res.reason.contains('free repair'));
    }

    @IsTest
    static void expiredWarrantyIsNotEligible() {
        WarrantyEligibilityService.Result res = run('T-EXPIRED', null);
        Assert.isFalse(res.isEligible);
        Assert.isTrue(res.reason.contains('expired'), res.reason);
        Assert.isTrue(res.daysRemaining < 0);
    }

    @IsTest
    static void claimedWarrantyIsNotEligible() {
        WarrantyEligibilityService.Result res = run('T-CLAIMED', 'owner@example.com');
        Assert.isFalse(res.isEligible);
        Assert.isTrue(res.reason.contains('already been used'), res.reason);
    }

    @IsTest
    static void voidWarrantyIsNotEligible() {
        WarrantyEligibilityService.Result res = run('T-VOID', null);
        Assert.isFalse(res.isEligible);
        Assert.isTrue(res.reason.contains('voided'), res.reason);
    }

    @IsTest
    static void unknownSerialIsNotEligible() {
        WarrantyEligibilityService.Result res = run('NOPE-123', null);
        Assert.isFalse(res.isEligible);
        Assert.isTrue(res.reason.contains('No NovaHome warranty'), res.reason);
        Assert.isNull(res.productName);
    }

    @IsTest
    static void emailMismatchHidesDetails() {
        WarrantyEligibilityService.Result res = run('T-ACTIVE', 'someone.else@example.com');
        Assert.isFalse(res.isEligible);
        Assert.isNull(res.productName, 'Details must not leak to a non-owner');
        Assert.isTrue(res.reason.contains('does not match'), res.reason);
    }

    @IsTest
    static void blankSerialAndNullRequestHandled() {
        List<WarrantyEligibilityService.Result> results = WarrantyEligibilityService.checkEligibility(
            new List<WarrantyEligibilityService.Request>{ new WarrantyEligibilityService.Request(), null });
        Assert.areEqual(2, results.size());
        for (WarrantyEligibilityService.Result res : results) {
            Assert.isFalse(res.isEligible);
            Assert.isTrue(res.reason.contains('serial number is required'), res.reason);
        }
    }

    @IsTest
    static void bulkRequestsAreProcessedInOrder() {
        List<WarrantyEligibilityService.Request> reqs = new List<WarrantyEligibilityService.Request>();
        for (String s : new List<String>{ 'T-ACTIVE', 'T-EXPIRED', 'T-ACTIVE' }) {
            WarrantyEligibilityService.Request r = new WarrantyEligibilityService.Request();
            r.serialNumber = s;
            reqs.add(r);
        }
        List<WarrantyEligibilityService.Result> results = WarrantyEligibilityService.checkEligibility(reqs);
        Assert.areEqual(3, results.size());
        Assert.isTrue(results[0].isEligible);
        Assert.isFalse(results[1].isEligible);
        Assert.isTrue(results[2].isEligible);
    }
}
