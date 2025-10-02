@isTest
Global class ContentVersionCreateTriggerTest {

    @testSetup static void setup() {
        
            Group testGroup = new Group(Name='Ranger_Central_East_North_West_South_Wes', Type='Queue');
            insert testGroup;
        
            QueuesObject testQueue = new QueueSObject(QueueID = testGroup.id, SObjectType = 'Case');
            QueuesObject testQueue1 = new QueueSObject(QueueID = testGroup.id, SObjectType = 'WorkOrder');
            insert testQueue;
            insert testQueue1;
        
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
        
        // Create common test accounts
        System.runAs(new User(Id=UserInfo.getUserId()))
        {            
            List<cfsuite1__CFSuite_Request_Flow__c> dlst = TestRecordsFactory.createCfRFlowRecord(true, true, '');
            List<cfsuite1__CFSuite_Request_Flow__c> jlst = TestRecordsFactory.createCfRFlowRecord(false, false, dlst[0].Id);
            TestRecordsFactory.populateCfsuiteSettings();             
            
        }       
        
    }
    
	 // test enters pathway that leads to non-processing by the trigger
     @isTest static void testTriggerwithoutCase() {
		Boolean wasAnException = false;         
        String sError = ''; 

             User theUser = [Select Id, Name from User where Id =: UserInfo.getUserId()];
             System.runAs(theUser)
             {
                 Test.startTest();

                 Account acc = new Account();
                 acc.Name = 'test account';
                 acc.Phone = '12345';
                 // required custom fields
                 acc.cfsuite1__Business_Name__c = 'Test Business Name';
                 acc.cfsuite1__GST_Registered_Picklist__c = 'No';
                 INSERT acc;
                 
                 // Call method to test.      

                 wasAnException = false;
                 
                 try {
                     //////// now create the content version to associated with a user rather than a case to invoke the trigger
                     ContentVersion contentVersion = new ContentVersion(
                         Title          = 'a picture',
                         PathOnClient   = 'Pic.jpg',
                         VersionData    = Blob.valueOf('Test Content'),
                         IsMajorVersion = true);
                     
                     insert contentVersion;
                     
                     List<ContentDocument> documents = [SELECT Id, Title, LatestPublishedVersionId FROM ContentDocument];
                     
                     ContentDocumentLink cdl = new ContentDocumentLink();
                     cdl.LinkedEntityId = acc.Id;
                     cdl.ContentDocumentId = documents[0].Id;
                     cdl.ShareType = 'V';
                     cdl.Visibility = 'AllUsers';
                     insert cdl;   
                 }
                 catch (AuraHandledException e)
                 {
                     wasAnException = true;
                     sError = e.getMessage();
                 }   
                 
                 // if no exception then we got the result we wanted
                 System.assertEquals(wasAnException, false,sError);

            
            
			} // end run as

			       
       


	}// end method
    
     @isTest static void testTriggerwithValidCase() {
		Boolean wasAnException = false;
         String sError = '';
         // create a valid case to associate with content version of type field service

             User theUser = [Select Id, Name from User where Id =: UserInfo.getUserId()];
             System.runAs(theUser)
             {
                 Test.startTest();
                 
                 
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
                 Case c1 = new Case();
                 Id fieldServiceRecondTypeId = [SELECT Id FROM RecordType where sObjectType='Case' AND DeveloperName = 'Field_Services' AND IsActive = TRUE LIMIT 1].Id;
                 
                 c1.AccountId = acc.Id;
                 c1.RecordTypeId = fieldServiceRecondTypeId;
                 //RecordType.DeveloperName = 'Field_Services';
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
                 
                 //////// Now create the content version and related objects to invoke the trigger
                 

                 // Call method to test.      
                 try {
                     wasAnException = false;
                     
                     try {
                         ContentVersion contentVersion = new ContentVersion(
                             Title          = 'a picture',
                             PathOnClient   = 'Pic.jpg',
                             VersionData    = Blob.valueOf('Test Content'),
                             IsMajorVersion = true);
                         
                         contentVersion.FirstPublishLocationId = c1.Id;
                         
                         insert contentVersion;
                         
                         List<ContentDocument> documents = [SELECT Id, Title, LatestPublishedVersionId FROM ContentDocument];
                         
                         /*ContentDocumentLink cdl = new ContentDocumentLink();
                         cdl.LinkedEntityId = c1.Id;
                         cdl.ContentDocumentId = documents[0].Id;
                         cdl.ShareType = 'V';
                         cdl.Visibility = 'AllUsers';
                         insert cdl;*/
                     }
                     catch (AuraHandledException e)
                     {
                         
                     }
                     
                 }
                 catch (Exception e)
                 {
                     wasAnException = true;
                     sError = e.getMessage();
                 }
                 
                 // if no exception then we got the result we wanted
                 System.assertEquals(wasAnException, false,sError);
            
            
			} // end run as

			       
       


	}// end method
    

    
} // end class