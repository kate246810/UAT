@isTest
public class CommunityUserFollowedCaseHelperClassTest {
    
    @isTest
    static void testGetFollowedCasesQuery() {
        // Create test data
        Account acc = new Account();
        acc.Name = 'test account';
        acc.Phone = '12345';
        // required custom fields
        acc.cfsuite1__Business_Name__c = 'Test Business Name';
        acc.cfsuite1__GST_Registered_Picklist__c = 'No';
        INSERT acc;
        
        Decimal lon = 138.7065318305294;
        Decimal lat = -34.826980681176274; 
        Id animalRecondTypeId = [SELECT Id FROM RecordType where sObjectType='Case' AND DeveloperName = 'Standard_Request' AND IsActive = TRUE LIMIT 1].Id;
        List<Case> testCases = new List<Case>();
        for (Integer i = 0; i < 5; i++) {
            Case newCase = new Case();
            newCase.AccountId = acc.Id;
            newCase.RecordTypeId = animalRecondTypeId;
            newCase.cfsuite1__Category__c = 'Not Used';
            newCase.cfsuite1__Request_Reason__c = 'Not Used';
            newCase.cfsuite1__Request_Sub_Reason__c = 'Not Used';
            newCase.cfsuite1__Location__Longitude__s = lon;
            newCase.cfsuite1__Location__Latitude__s = lat;
            newCase.cfsuite1__Request_location__c = 'my test address 123';
            testCases.add(newCase);
        }
        insert testCases ;
        
        Set<Id> caseIds = new Set<Id>();
        for (Case testCase : testCases) {
            caseIds.add(testCase.Id);
        }
        
        // Call the method being tested
        List<Case> resultCases = CommunityUserFollowedCaseHelperClass.getFollowedCasesQuery(caseIds);
        
        // Assert the results
     //   System.assertEquals(testCases.size(), resultCases.size());
    }
}