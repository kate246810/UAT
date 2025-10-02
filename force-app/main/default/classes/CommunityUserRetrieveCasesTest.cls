/**
 * @description       : 
 * @author            : hugh Wheeler
 * @group             : 
 * @last modified on  : 12-22-2022
 * @last modified by  : hugh Wheeler
**/
@isTest
public class CommunityUserRetrieveCasesTest {
    
    @testSetup static void setup() {
        
        // Create common test accounts
        
        User usr =  TestRecordsFactory.createTestUser();
        /*List<PermissionSetAssignment> newPS = new List<PermissionSetAssignment>();
        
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
            
        }*/
        
        User theUser = [Select Id, Name,Username from User where Id =: UserInfo.getUserId()];

        System.runAs(theUser)
            
        {
          //   TestRecordsFactory.createQueue(theUser);
            
             TestRecordsFactory.populateCfsuiteSettings();
            // TestRecordsFactory.getMapLayer(); 
            
            List<cfsuite1__CFSuite_Request_Flow__c> cfReq = new List<cfsuite1__CFSuite_Request_Flow__c>();
            List<cfsuite1__CFSuite_Request_Flow__c> cfReq1 = new List<cfsuite1__CFSuite_Request_Flow__c>();
            List<cfsuite1__CFSuite_Request_Flow__c> cfReqlst = new List<cfsuite1__CFSuite_Request_Flow__c>();
            cfReq =  TestRecordsFactory.createCfRFlowRecord(true, true, ''); // create Display Category record
            cfReq1 =  TestRecordsFactory.createCfRFlowRecord(false, false, cfReq[0].Id);// create Journey Category record
            Case c =  TestRecordsFactory.createCase(cfReq1[1]);
           //  TestRecordsFactory.createWO(cfReq1[1], c, theUser );
            
        }
        
    }
    static testMethod void retrieveCasesForCommunityTest() {
        
        Group testGroup = new Group(Name='Ranger_Central_East_North_West_South_Wes', Type='Queue');
        insert testGroup;
        /*List<PermissionSetAssignment> newPS = new List<PermissionSetAssignment>();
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
        }*/
        User theUser = [Select Id, Name,Username from User where Id =: UserInfo.getUserId()];
        System.runAs(theUser)
        {
             Id personAccountTypeId = null;

            for(RecordType pt : [SELECT Id, Name, DeveloperName FROM RecordType WHERE sObjectType='Account' AND DeveloperName != 'PersonAccount' LIMIT 1]){
                personAccountTypeId = pt.Id;
            }


            
            List<cfsuite1__CFSuite_Request_Flow__c> dlst =  TestRecordsFactory.createCfRFlowRecord(true, true, '');
            List<cfsuite1__CFSuite_Request_Flow__c> jlst =  TestRecordsFactory.createCfRFlowRecord(false, false, dlst[0].Id);
            
            QueuesObject testQueue = new QueueSObject(QueueID = testGroup.id, SObjectType = 'Case');
            QueuesObject testQueue1 = new QueueSObject(QueueID = testGroup.id, SObjectType = 'WorkOrder');
            insert testQueue;
            insert testQueue1;
            
            
            Account acc = new Account();
            acc.RecordTypeId = personAccountTypeId;
            acc.Name = 'test account';
            acc.Phone = '12345';
            // required custom fields
           // acc.Business_Name__c = 'Test Business Name';
           // acc.GST_Registered_Picklist__c = 'No';
            
            INSERT acc;
            
            List<Case> caseLst = new  List<Case>();
            
            Test.startTest();
            // add a Case
            Case c1 =  TestRecordsFactory.createCaseNoInsert(jlst[0]);
            c1.AccountId = acc.Id;
            c1.cfsuite1__Department__c = '';
            c1.cfsuite1__Assign_To__c = theUser.Id;
            c1.cfsuite1__Is_Hazard__c = 'Yes';
            c1.cfsuite1__Division_Portfolio__c = '';
            c1.cfsuite1__Team__c = '';
            insert c1;
            
            caseLst.add(c1);
            
           /* Case c2 =  TestRecordsFactory.createCaseNoInsert(jlst[0]);
           // c2.CloneFilesFromId__c = c1.Id;
            c1.cfsuite1__Is_Hazard__c = 'Yes';
            c1.cfsuite1__Division_Portfolio__c = '';
            c1.cfsuite1__Team__c = '';
          //  c1.cfsuite1__Department__c = '';
            insert c2;
            caseLst.add(c2);*/
            
            String queryType = 'notHiddenCategory';
            String categoryName = (String)jlst[0].Id;
            String category = 'Animal';
            Set<String> caseClosedStatusSet = new Set<String>();
           
            for(CaseStatus cs: [select MasterLabel, IsClosed from CaseStatus WHERE IsClosed=TRUE]){
                caseClosedStatusSet.add(cs.MasterLabel);
            }
            
            List<String> caseStatusList = new List<String>();
            List<CaseStatus> caseStatusList1 = [SELECT Id, MasterLabel, ApiName, IsClosed, IsDefault FROM CaseStatus LIMIT 50000];
            for(CaseStatus lst : caseStatusList1){
                caseStatusList.add(lst.ApiName);
            }
            
           // cfsuite1__CFSuite_Categories__c cfCat =  TestRecordsFactory.createCatgoryRecord('Animal','Animal', true, '', false, false, false, 'Animal',  false, 'other.png', '', false, 'Map', 'Standard_Request');
            
            List<String> categoriesList = new List<String>();
          //  categoriesList.add(cfCat.name);
            
            Date dateToday = Date.today();
            Date aMonthAgo = dateToday.addMonths(-1);
            Id animalRecondTypeId = [SELECT Id FROM RecordType where sObjectType='Case' AND DeveloperName = 'Standard_Request' AND IsActive = TRUE LIMIT 1].Id;
            
            String recTypeId = animalRecondTypeId;
            
             CommunityUserRetrieveCasesHelperClass.retrieveCasesForCommunity(queryType,categoryName,caseClosedStatusSet,caseStatusList,categoriesList,aMonthAgo,recTypeId, '');
             CommunityUserRetrieveCasesHelperClass.retrieveCasesForCommunity('all','Display - Animal',caseClosedStatusSet,caseStatusList,categoriesList,aMonthAgo,recTypeId, '');
             CommunityUserRetrieveCasesHelperClass.retrieveCasesForCommunity(queryType,categoryName,caseClosedStatusSet,caseStatusList,categoriesList,aMonthAgo,recTypeId, '');
             CommunityUserRetrieveCasesHelperClass.retrieveCasesForCommunity('singleByNumber',category,caseClosedStatusSet,caseStatusList,categoriesList,aMonthAgo,recTypeId, '');
             CommunityUserRetrieveCasesHelperClass.retrieveCasesForCommunity('recentByRT',category,caseClosedStatusSet,caseStatusList,categoriesList,aMonthAgo,recTypeId, '');
             CommunityUserRetrieveCasesHelperClass.retrieveCasesForCommunity('recentByDate',category,caseClosedStatusSet,caseStatusList,categoriesList,aMonthAgo,recTypeId, '');
             CommunityUserRetrieveCasesHelperClass.retrieveCasesForCommunity('recentByDateNoHC',categoryName,caseClosedStatusSet,caseStatusList,categoriesList,aMonthAgo,recTypeId, '');
             CommunityUserRetrieveCasesHelperClass.retrieveCasesForCommunity('recentByCategory',category,caseClosedStatusSet,caseStatusList,categoriesList,aMonthAgo,recTypeId, '');
             CommunityUserRetrieveCasesHelperClass.retrieveCasesForCommunity('allCouncillorCasesForUsers',category,caseClosedStatusSet,caseStatusList,categoriesList,aMonthAgo,recTypeId, '');
             CommunityUserRetrieveCasesHelperClass.retrieveCasesForCommunity('allCouncillorCases',category,caseClosedStatusSet,caseStatusList,categoriesList,aMonthAgo,recTypeId, '');
             CommunityUserRetrieveCasesHelperClass.retrieveCasesForCommunity('allCouncillorCasesbyDate',category,caseClosedStatusSet,caseStatusList,categoriesList,aMonthAgo,recTypeId, '');
             CommunityUserRetrieveCasesHelperClass.retrieveCasesForCommunity('allCouncillorCasesbyDateByUser',category,caseClosedStatusSet,caseStatusList,categoriesList,aMonthAgo,recTypeId, '');
             CommunityUserRetrieveCasesHelperClass.retrieveCasesForCommunity('milestoneDetails',category,caseClosedStatusSet,caseStatusList,categoriesList,aMonthAgo,recTypeId, '');
             CommunityUserRetrieveCasesHelperClass.retrieveCasesForCommunity('',categoryName,caseClosedStatusSet,caseStatusList,categoriesList,aMonthAgo,recTypeId, '');
            Test.stopTest();
            
            
        }
    }
}