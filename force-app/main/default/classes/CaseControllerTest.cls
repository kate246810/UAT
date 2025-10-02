/*
 * @Description Test class for CaseController 
 */
@isTest
public class CaseControllerTest {
    
    @testSetup static void testSetup() {
        System.runAs(new User(Id=UserInfo.getUserId()))
        {
            TestRecordsFactory.populateCfsuiteSettings();  
        }
       
        cfsuite1__CFSuiteSettings__c defaultSettings = CFSuiteSettingsUtility.getCFSuiteSettings();
        String profileId = null;
        for(Profile p : [SELECT Id FROM profile WHERE Name = 'CFSuite Community Login Plus User' LIMIT 1]) {
            profileId = p.Id;
            system.debug('---> '+profileId);
        }
        String personAccountTypeId = null;
        for(RecordType pt : [SELECT Id, Name, DeveloperName FROM RecordType WHERE sObjectType='Account' AND DeveloperName = 'PersonAccount' LIMIT 1]){
            personAccountTypeId = pt.Id;
        }
        
        Account acc = new Account();
        acc.PersonEmail = 'example@testclass.com';
        acc.FirstName = 'MyTestFirstName';
        acc.LastName = 'MyTestLastName';
		acc.RecordTypeId = personAccountTypeId;
        acc.OwnerId = defaultSettings.cfsuite1__CommunityAccountOwnerId__c;
        
        INSERT acc;
        
        String personContactId = [SELECT PersonContactId FROM Account WHERE Id =: acc.Id].get(0).PersonContactId;
        
        User pu = new User(ProfileId = profileId, UserName = 'puser000@test.com', Email = 'puser000@test.com', 
                           emailencodingkey = 'UTF-8', localesidkey = 'en_US', 
                           languagelocalekey = 'en_US', timezonesidkey = 'America/Los_Angeles', 
                           alias='cspu', lastname='MyTestLastName', ContactId = personContactId);
        INSERT(pu);
        
        
    }
    
    static testMethod void testGetMyRequest() {
        
        Test.startTest();
        //User pu = [SELECT Id FROM User where UserName = 'puser000@test.com' LIMIT 1];
        
        //List<Case> noCases = CaseController.getMyRequests();//28-09
        //System.assert(noCases.size() == 0, 'CaseController.testGetMyRequest: there should be 0 Cases initially');//28-09
        
        
        Test.stopTest();
    }
    
    static testMethod void testGetAndUnfollow() {
        
        cfsuite1__CFSuiteSettings__c defaultSettings = CFSuiteSettingsUtility.getCFSuiteSettings();
        // create a community user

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
            cfsuite1__CFSuite_Categories__c cfc = new cfsuite1__CFSuite_Categories__c(Name = 'Animal');
            insert cfc;

            QueuesObject testQueue = new QueueSObject(QueueID = testGroup.id, SObjectType = 'Case');
            QueuesObject testQueue1 = new QueueSObject(QueueID = testGroup.id, SObjectType = 'WorkOrder');
            insert testQueue;
            insert testQueue1;
        

            String profileId = null;
            for(Profile p : [SELECT Id FROM profile WHERE Name = 'Action Officer' LIMIT 1]) {//28-09
                profileId = p.Id;
            }
            //High Volume Customer Portal User
            String personAccountTypeId = null;
            for(RecordType pt : [SELECT Id, Name, DeveloperName FROM RecordType WHERE sObjectType='Account' AND DeveloperName = 'PersonAccount' LIMIT 1]){
                personAccountTypeId = pt.Id;
            }
            
            Account acc = new Account();
            acc.PersonEmail = 'alice@testclass.com';
            acc.FirstName = 'Alice';
            acc.LastName = 'bolt';
            acc.OwnerId = defaultSettings.cfsuite1__CommunityAccountOwnerId__c;
            acc.RecordTypeId = personAccountTypeId;
            INSERT acc;
            
            String personContactId = [SELECT PersonContactId FROM Account WHERE Id =: acc.Id].get(0).PersonContactId;
            
            
            User pu = new User(ProfileId = profileId, UserName = 'alice@test.com', Email = 'alice@test.com', 
                            emailencodingkey = 'UTF-8', localesidkey = 'en_US', 
                            languagelocalekey = 'en_US', timezonesidkey = 'America/Los_Angeles', 
                            alias='abolt', lastname='bolt', ContactId = personContactId);
            //INSERT(pu);//28-09
            
            List<cfsuite1__CFSuite_Request_Flow__c> cfReq = new List<cfsuite1__CFSuite_Request_Flow__c>();
            List<cfsuite1__CFSuite_Request_Flow__c> cfReq1 = new List<cfsuite1__CFSuite_Request_Flow__c>();
            List<cfsuite1__CFSuite_Request_Flow__c> cfReqlst = new List<cfsuite1__CFSuite_Request_Flow__c>();
            cfReq = TestRecordsFactory.createCfRFlowRecord(true, true, ''); // create Display Category record
            cfReq1 = TestRecordsFactory.createCfRFlowRecord(false, false, cfReq[0].Id);//create Journey Category record
            Case c1 = TestRecordsFactory.createCase(cfReq1[0]);
            c1.AccountId = acc.Id;
            //update c1;//28-09
            
            Test.startTest();
                // List<Case> noFollowed = CaseController.getMyFollowedRequests();
                // System.assert(noFollowed.size() == 0, 'CaseController.testGetAndUnfollow: there should be 0 Cases initially');
                
                // follow a case
                cfsuite1__Interested_Parties__c intrestparty = new cfsuite1__Interested_Parties__c(
                    cfsuite1__Case__c = c1.Id,
                    cfsuite1__Customer__c = acc.Id
                );
                INSERT intrestparty;
                
                List<cfsuite1__Interested_Parties__c> interestPartiesList = 
                    [SELECT
                    id, Name, cfsuite1__Case__r.Id, cfsuite1__Case__r.CaseNumber, cfsuite1__Customer__r.PersonContactId
                    FROM
                    cfsuite1__Interested_Parties__c
                    WHERE
                    cfsuite1__Customer__r.PersonContactId =: pu.ContactId
                    AND
                    cfsuite1__Customer__r.PersonContactId != ''
                    AND
                    cfsuite1__Customer__r.PersonContactId != null];
                
                // List<Case> myFollowed = CaseController.getMyFollowedRequests();
                // Unfollow
                //List<Case> unfollowCase = CaseController.unfollowCase(c1.Id);//28-09
                // List<Case> myFollowedAfter = CaseController.getMyFollowedRequests();
            
            Test.stopTest();

            //CaseController.getCaseDetails(c1.id);//28-09
            //Boolean guest = CaseController.isGuestUser();//28-09
            // cfsuite1__CFSuite_Request_Flow__c cc = CaseController.getCaseCFSuiteCategory('Animal') ;
            List<String> strs = new List<String>();
            strs.add('Animal');
            //List<cfsuite1__CFSuite_Request_Flow__c > ccl = CaseController.getIcons(strs);//28-09
        }
    }
    
    static testMethod void testGetTopRequests() {
        Test.startTest();
        //User pu = [SELECT Id FROM User where UserName = 'puser000@test.com' LIMIT 1];
    
        //List<Case> topRequests = CaseController.getTopRequests();//28-09
        //System.assert(topRequests.size() != null);28-09
        
        Test.stopTest();
    }
    
    // static testMethod void testGetMyFollowedRequests() {
    //     Test.startTest();
    //     User pu = [SELECT Id FROM User where UserName = 'puser000@test.com' LIMIT 1];
        
    //     List<Case> followedRequests = CaseController.getMyFollowedRequests();
        
    //     System.assert(followedRequests != null);
    //     Test.stopTest();
    // }
    
    static testMethod void testGetTopFollowedRequests() {



        Test.startTest();
        //User pu = [SELECT Id FROM User where UserName = 'puser000@test.com' LIMIT 1];//28-09
        
        //List<Case> topFollowedRequests = CaseController.getTopFollowedRequests();//28-09
        
        //System.assert(topFollowedRequests != null);//28-09
        Test.stopTest();
    }

    // static testMethod void testCreateMiscRecord() {
    //     String res = CaseController.getRecordTypeIdMisc();
    //     System.assert(res != '');
    // }
    static testMethod void getUserQuestions() {

        cfsuite1__CFSuiteSettings__c defaultSettings = CFSuiteSettingsUtility.getCFSuiteSettings();
        // create a community user

        Group testGroup = new Group(Name='Councillor_Queue', Type='Queue');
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
            List<cfsuite1__CFSuite_Request_Flow__c> dlst = TestRecordsFactory.createCfRFlowRecord(true, true, '');
            List<cfsuite1__CFSuite_Request_Flow__c> jlst = TestRecordsFactory.createCfRFlowRecord(false, false, dlst[0].Id);

            Id CouncillorQuestions = [SELECT Id FROM RecordType where sObjectType='Case' AND DeveloperName = 'Councillor_Question' AND IsActive = TRUE LIMIT 1].Id;
            Account acc = [Select Id From Account where PersonEmail = 'example@testclass.com'];
			System.debug('ACCC -> '+acc);
            System.debug('CouncillorQuestions -> '+CouncillorQuestions);
            System.debug('jlst -> '+jlst);
            Case c1 = TestRecordsFactory.createCase(jlst[0]);
            System.debug('C1 -> '+c1);
            c1.AccountId = acc.Id;
            c1.RecordTypeId = CouncillorQuestions;
            c1.cfsuite1__cfReq_Category__c = 'Councillor Question';
            //System.debug('C2 -> '+c1);
            //update c1;//28-09

            Test.startTest();
            User pu = [SELECT Id FROM User where UserName = 'puser000@test.com' LIMIT 1];//28-09
            system.debug(' PU -> '+pu);
            List<Case> noCases = CaseController.getUserQuestions(pu.Id);//28-09
            List<User> users = CaseController.getUsers();
            List<Case> cases = CaseController.getMyQuestions();
            List<Case> allCases = CaseController.getAllQuestions();
            //List<Case> topCases = CaseController.getTopQuestions();//28-09
                
            //Boolean bGuest = CaseController.isCustomerPlus();//28-09

            List<Case> theCases = new List<Case>();
            theCases = CaseController.getAllQuestionsByStatus('allview', 'Open');
            theCases = CaseController.getAllQuestionsByStatus('allview', 'Closed');
            theCases = CaseController.getAllQuestionsByStatus((String)pu.Id, 'Open');
            theCases = CaseController.getAllQuestionsByStatus((String)pu.Id, 'Closed');
            CaseController.PicklistValues ps = CaseController.getPickListValues();
            String userAcc = CaseController.getCurrentUserAccountID();
            DateHandler.selectedDate result = CaseController.getDates('Current Week');
            cfsuite1__CFSuiteSettings__c cfs =  CaseController.getCFSuiteSettings();
            List<String> closedStatus = new List<String>();
            closedStatus.add('Closed');
            closedStatus.add('Job Complete');
            
            Set<String> usersacct = new Set<String>();
            usersacct.add((String)pu.Id);
            
            Id recordTypeCouncillor = Schema.SObjectType.Case.getRecordTypeInfosByName().get('Councillor Question').getRecordTypeId();
            
            List<Case> cse = CaseController.RetrieveCasesForCommunity('notHiddenCategory','',usersacct,closedStatus,new List<String>(),date.newinstance(1960, 2, 17),(String)recordTypeCouncillor,'');
            List<Case> cse1 = CaseController.RetrieveCasesForCommunity('all','',usersacct,closedStatus,new List<String>(),date.newinstance(1960, 2, 17),(String)recordTypeCouncillor,'');
            List<Case> cse2 = CaseController.RetrieveCasesForCommunity('singleByNumber','',usersacct,closedStatus,new List<String>(),date.newinstance(1960, 2, 17),(String)recordTypeCouncillor,'');
            List<Case> cse3 = CaseController.RetrieveCasesForCommunity('recentByRT','',usersacct,closedStatus,new List<String>(),date.newinstance(1960, 2, 17),(String)recordTypeCouncillor,'');
            List<Case> cse4 = CaseController.RetrieveCasesForCommunity('recentByDate','',usersacct,closedStatus,new List<String>(),date.newinstance(1960, 2, 17),(String)recordTypeCouncillor,'');
            List<Case> cse5 = CaseController.RetrieveCasesForCommunity('recentByDateNoHC','',usersacct,closedStatus,new List<String>(),date.newinstance(1960, 2, 17),(String)recordTypeCouncillor,'');
            List<Case> cse6 = CaseController.RetrieveCasesForCommunity('recentByCategory','',usersacct,closedStatus,new List<String>(),date.newinstance(1960, 2, 17),(String)recordTypeCouncillor,'');
            List<Case> cse7 = CaseController.RetrieveCasesForCommunity('milestoneDetails','',usersacct,closedStatus,new List<String>(),date.newinstance(1960, 2, 17),(String)recordTypeCouncillor,'');
            List<Case> cse8 = CaseController.RetrieveCasesForCommunity('Others','',usersacct,closedStatus,new List<String>(),date.newinstance(1960, 2, 17),(String)recordTypeCouncillor,'');
            //Set<Id> userIds;
            //userIds.add(pu.Id);
        	//List<User> user = CaseController.GetCouncillorUsers('byProfile','CFSuite Community Login Plus User',userIds);
            Test.stopTest();
        }
    }
    
    static testMethod void testMapAndJourneyRetrieve() {

        cfsuite1__CFSuiteSettings__c defaultSettings = CFSuiteSettingsUtility.getCFSuiteSettings();
        // create a community user

        Group testGroup = new Group(Name='Councillor_Queue', Type='Queue');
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
            List<cfsuite1__CFSuite_Request_Flow__c> dlst = TestRecordsFactory.createCfRFlowRecord(true, true, '');
            List<cfsuite1__CFSuite_Request_Flow__c> jlst = TestRecordsFactory.createCfRFlowRecord(false, false, dlst[0].Id);
            // TestRecordsFactory.getMapLayer();
            Test.startTest();
            
            // CaseController.retrieveZoneURLByLayerId('Id');
            // CaseController.getCFSuiteRequestFlow(jlst[0].Id);
            // CaseController.getCFSuiteRequestFlowList(jlst[0].Id, '');
            Test.stopTest();
        }
    }
    
}