/**
* @description       : 
* @author            : Hugh Wheeler
* @group             : 
* @last modified on  : 04-06-2023
* @last modified by  : hugh Wheeler
* Modifications Log 
* Ver   Date         Author         Modification
* 1.0   08-07-2020   Hugh Wheeler   Initial Version
**/
@isTest
public class CaseSearchControllerTest {
    @testSetup static void setup() {
        // Create common test accounts
        System.runAs(new User(Id=UserInfo.getUserId()))
        {
            List<cfsuite1__CFSuite_Request_Flow__c> dlst = TestRecordsFactory.createCfRFlowRecord(true, true, '');
            List<cfsuite1__CFSuite_Request_Flow__c> jlst = TestRecordsFactory.createCfRFlowRecord(false, false, dlst[0].Id);
            TestRecordsFactory.populateCfsuiteSettings();  
        }
        
    }
    @isTest
    static void testGetCaseDetails() {
        
        Group testGroup = new Group(Name='Ranger_Central_East_North_West_South_Wes', Type='Queue');
        insert testGroup;
        List<PermissionSetAssignment> newPS = new List<PermissionSetAssignment>();
        Set<Id> psIds = new Set<Id>();
        for(PermissionSetAssignment psa : [SELECT Id, PermissionSetId FROM PermissionSetAssignment where AssigneeId =: UserInfo.getUserId() ])
        {
            psIds.add(psa.PermissionSetId);
        }
        
        
        for(PermissionSet ps : [SELECT Id FROM PermissionSet WHERE Name Like 'CFSuite%'])
        {
            if(!psIds.contains(ps.Id))
            {
                newPS.add(new PermissionSetAssignment(AssigneeId = UserInfo.getUserId(), PermissionSetId = ps.Id));
            }
        }
        if(newPS.size() > 0)
        {
            insert newPS;
        }
        User theUser = [Select Id, Name from User where Id =: UserInfo.getUserId()];
        System.runAs(theUser)
        {
            Test.startTest();
            QueuesObject testQueue = new QueueSObject(QueueID = testGroup.id, SObjectType = 'Case');
            QueuesObject testQueue1 = new QueueSObject(QueueID = testGroup.id, SObjectType = 'WorkOrder');
            insert testQueue;
            insert testQueue1;
            
            Decimal lon = 138.7065318305294;
            Decimal lat = -34.826980681176274; 
            
            Account acc = new Account();
            acc.Name = 'test account';
            acc.Phone = '12345';
            // required custom fields
            acc.cfsuite1__Business_Name__c = 'Test Business Name';
            acc.cfsuite1__GST_Registered_Picklist__c = 'No';
            INSERT acc;
            
            // add a Case
            Id animalRecondTypeId = [SELECT Id FROM RecordType where sObjectType='Case' AND DeveloperName = 'Standard_Request' AND IsActive = TRUE LIMIT 1].Id;
            Case c1 = new Case();
            c1.AccountId = acc.Id;
            c1.RecordTypeId = animalRecondTypeId;
            c1.cfsuite1__Category__c = 'Not Used';
            // c1.Advise_Your_Preferred_Contact__c = 'Phone';
            c1.cfsuite1__Request_Reason__c = 'Not Used';
            c1.cfsuite1__Request_Sub_Reason__c = 'Not Used';
            c1.cfsuite1__Location__Longitude__s = lon;
            c1.cfsuite1__Location__Latitude__s = lat;
            c1.cfsuite1__Request_location__c = 'my test address 123';
            c1.cfsuite1__CFSuite_Misc__c = TestRecordsFactory.createMisc();
            INSERT c1;
            
            List<cfsuite1__CFSuite_Request_Flow__c> cfReq = new List<cfsuite1__CFSuite_Request_Flow__c>();
            List<cfsuite1__CFSuite_Request_Flow__c> cfReq1 = new List<cfsuite1__CFSuite_Request_Flow__c>();
            cfReq = TestRecordsFactory.createCfRFlowRecord(true, true, ''); // create Display Category record
            system.debug('cf reequest flow reord is '+cfReq);
            cfReq1 = TestRecordsFactory.createCfRFlowRecord(false, false, cfReq[0].Id);//create Journey Category record
            system.debug('cf reequest  1 flow reord is '+cfReq1);
            //Case c1 = TestRecordsFactory.createCase(cfReq1[0]);
            c1.AccountId = acc.Id;
            c1.cfsuite1__CFSuite_Request_Flow__c = cfReq1[0].Id;
            c1.cfsuite1__cfReq_Category__c = cfReq1[0].cfsuite1__Case_Category__c;
            c1.cfsuite1__cfReq_Request_Reason__c = cfReq1[0].cfsuite1__Request_Reason__c;
            // Below piece of code is written to handle an error while creating case due to missing accountId in TestRecordsFactory.createCase method
            // I tried to handle it at TestRecordsFactory level but with no avail, so to sort it out I wrote below if else block.
            if(c1.Id != null){
                update c1;
            } else {
                insert c1;
            }
            cfsuite1__Interested_Parties__c ip = new cfsuite1__Interested_Parties__c();
            //ip.cfsuite1__Case__c = c1.Id;
            ip.cfsuite1__Case__c = c1.Id;
            ip.cfsuite1__Customer__c = acc.id;
            insert ip;
            system.debug('masnoor'+c1.id);
            test.stopTest();
            cfsuite1__CFSuite_Misc__c miscrecord = new cfsuite1__CFSuite_Misc__c ();
            miscrecord.RecordTypeId = Schema.SObjectType.cfsuite1__CFSuite_Misc__c.getRecordTypeInfosByDeveloperName().get('On_Behalf_Of').getRecordTypeId();
            //miscrecord.Name = 'test misc reccord';
            miscrecord.cfsuite1__Object_Name__c = 'Account' ;
            miscrecord.cfsuite1__Exception_Message__c = '{"attributes":{"type":"Account"},"PersonHomePhone":"","cfsuite1__Preferred_Notification_Cases__c":"No Notifications","Description":"'+c1.Id+'","cfsuite1__Customer_Type__c":"On behalf of EM","FirstName":"rachael","cfsuite1__Full_Street_Address__c":"","PersonMobilePhone":"","cfsuite1__Preferred_Contact_General__c":"No Notifications","RecordTypeId":"012Mn0000000H7pIAE","LastName":"test","PersonEmail":""}';
            miscrecord.cfsuite1__Processing_Status__c = 'Pending' ;
            insert miscrecord;
            CaseSearchController.CaseDetail myCaseDetail = CaseSearchController.getCaseDetails((String)c1.Id);
            
            c1.cfsuite1__cfReq_Category__c = 'Councillor Question';    
            update c1;
            CaseSearchController.getCaseDetails((String)c1.Id);
            //List<CaseSearchController.PicklistOption> cc = CaseSearchController.GetCommunityCaseCategories();        
            //String hideCat1 = cc.get(0).value;
            //String hideCat2 = cc.get(1).value;
            
            
            
            
            Boolean hid = CaseSearchController.isHiddenCaseCategory('Animal',c1);
            Boolean priv = CaseSearchController.isPrivateCaseCategory('Animal',c1);
            
            User curr = CaseSearchController.getLoggedinUserDetails ();
            String lab = CaseSearchController.getCustomLabel('Complete_Status');
            
            CaseSearchController.getHiddenCaseCategories();
            CaseSearchController.getCFSuiteSettings();
            // CaseSearchController.dummy();
            //CaseSearchController.unfollowRecord(c1.Id);
            //CaseSearchController.getFollowedRecords();
            //CaseSearchController.RecentCases rc = CaseSearchController.getFilterCasesByCategory ('Animal',System.today());
            
            //System.assert(rc != null);
        }
    }
    
   
}