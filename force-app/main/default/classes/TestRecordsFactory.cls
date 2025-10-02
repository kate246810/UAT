@IsTest
public class TestRecordsFactory {
	// Create CFSuite Request Flow records
    public static List<cfsuite1__CFSuite_Request_Flow__c> createCfRFlowRecord(Boolean displayRec, Boolean singleRec, String displayCatId)
    {
        Id displayRecTId = Schema.SObjectType.cfsuite1__CFSuite_Request_Flow__c.getRecordTypeInfosByDeveloperName().get('Display_Category').getRecordTypeId();
        Id journeyRecTId = Schema.SObjectType.cfsuite1__CFSuite_Request_Flow__c.getRecordTypeInfosByDeveloperName().get('Category_Journey').getRecordTypeId();
        
        List<cfsuite1__CFSuite_Request_Flow__c> cfReqList = new List<cfsuite1__CFSuite_Request_Flow__c>();
        
        if(displayRec){ // Create Display Category RT record
            cfsuite1__CFSuite_Request_Flow__c displayObj = new cfsuite1__CFSuite_Request_Flow__c();
            displayObj.RecordTypeId = displayRecTId;
            displayObj.Name = 'Display - Animal';
            displayObj.cfsuite1__Category_Type__c = 'Request';
            displayObj.cfsuite1__Case_Category__c = 'Animal';
            displayObj.cfsuite1__Search_Tag__c = 'dog, cat, lost, found, attack';
            displayObj.cfsuite1__Help_Text__c = 'Display this text - Animal';
            displayObj.cfsuite1__Pin_Image__c = 'animals.png';
            displayObj.cfsuite1__Is_Hidden_From_Map_and_Case_Details__c = True ;
            displayObj.cfsuite1__is_Hidden_From_Internal_Staff__c = True ;
            insert displayObj;
            cfReqList.add(displayObj);
        } else { // Create Category Journey RT record
            cfsuite1__CFSuite_Request_Flow__c journeyObj = new cfsuite1__CFSuite_Request_Flow__c();
            journeyObj.RecordTypeId = journeyRecTId;
            journeyObj.Name = 'Animal-Dog-Attack';
            journeyObj.cfsuite1__Display_Category__c = displayCatId;
            journeyObj.cfsuite1__Case_Category__c = 'Animal';
            journeyObj.cfsuite1__Request_Reason__c = 'Dog';
            journeyObj.cfsuite1__Request_Sub_Reason__c = 'Attack';
            journeyObj.cfsuite1__Zone_Layer_Id__c = 'CSI';
            journeyObj.cfsuite1__Case_Zone__c = '2';
            journeyObj.cfsuite1__Form_Type__c = 'Map';
            journeyObj.cfsuite1__cfReq_Work_Category__c = 'Animals - Dog - Attack : Investigate & Resolve';
            journeyObj.cfsuite1__Case_Record_Type_Developer_Name__c = 'Standard_Request_Initial';
            journeyObj.cfsuite1__New_Status__c = 'Assess and Assign';
            journeyObj.cfsuite1__Case_Owner__c = 'Customer_Service_Dog';
            journeyObj.cfsuite1__New_Record_Type_Developer_Name__c = 'Standard_Request';
            journeyObj.cfsuite1__Division_Portfolio__c = 'Corporate Services';
            journeyObj.cfsuite1__Department__c = 'Finance';
            journeyObj.cfsuite1__Team__c = 'Property and Rating';
            journeyObj.cfsuite1__Entitlement_Process_Name__c = 'Customer Service Dog';
            journeyObj.cfsuite1__SLA__c = '2';
            journeyObj.cfsuite1__Council__c = 'Test Council';
            journeyObj.cfsuite1__Emergency__c = 'No';
            journeyObj.cfsuite1__Is_Primary__c = true;
            journeyObj.cfsuite1__Create_Work_Order__c = false;
            journeyObj.cfsuite1__WO_Src_Record_Type_Developer_Name__c = 'Investigation';
            journeyObj.cfsuite1__Equipment__c = 'Approval';
            journeyObj.cfsuite1__WO_Src_Category__c = 'Test Investigation';
            journeyObj.cfsuite1__Next_Steps__c = 'Close this WO';
            journeyObj.cfsuite1__Record_Type_Developer_Name__c = 'Investigation';
            journeyObj.cfsuite1__Is_Hidden_From_Map_and_Case_Details__c = true;
            journeyObj.cfsuite1__is_Hidden_From_Internal_Staff__c = True ;
            try
            {
                insert journeyObj;
            }
            Catch(DMLException e)
            {
                system.debug('DML Exception error at TestRecordsFactory.createCfRFlowRecord() ' + e.getMessage());
            }
            cfReqList.add(journeyObj);
            if(!singleRec){
                cfsuite1__CFSuite_Request_Flow__c journeyObj2 = new cfsuite1__CFSuite_Request_Flow__c();
                journeyObj2.RecordTypeId = journeyRecTId;
                journeyObj2.Name = 'Animal-Dog-Barking';
                journeyObj2.cfsuite1__Display_Category__c = displayCatId;
                journeyObj2.cfsuite1__Case_Category__c = 'Animal';
                journeyObj2.cfsuite1__Request_Reason__c = 'Dog';
                journeyObj2.cfsuite1__Request_Sub_Reason__c = 'Barking';
                journeyObj2.cfsuite1__Zone_Layer_Id__c = 'CSI';
                journeyObj2.cfsuite1__Case_Zone__c = '2';
                journeyObj2.cfsuite1__Form_Type__c = 'Map';
                journeyObj2.cfsuite1__cfReq_Work_Category__c = 'Animals - Dog - Attack : Investigate & Resolve';
                journeyObj2.cfsuite1__Case_Record_Type_Developer_Name__c = 'Standard_Request_Initial';
                journeyObj2.cfsuite1__New_Status__c = 'Assess and Assign';
                journeyObj2.cfsuite1__Case_Owner__c = 'Customer_Service_Dog';
                journeyObj2.cfsuite1__New_Record_Type_Developer_Name__c = 'Standard_Request';
                journeyObj2.cfsuite1__Division_Portfolio__c = 'Corporate Services';
                journeyObj2.cfsuite1__Department__c = 'Finance';
                journeyObj2.cfsuite1__Team__c = 'Property and Rating';
                journeyObj2.cfsuite1__SLA__c = '2';
                journeyObj2.cfsuite1__Emergency__c = 'No';
                journeyObj.cfsuite1__Council__c = 'Test Council';
                journeyObj2.cfsuite1__Is_Primary__c = true;
                //journeyObj2.cfsuite1__cfReq_Work_Category__c = 'Animal - barking dog';
                journeyObj2.cfsuite1__Entitlement_Process_Name__c = 'Community Service WO';
                journeyObj2.cfsuite1__Create_Work_Order__c = true;
                journeyObj2.cfsuite1__Record_Type_Developer_Name__c = 'Investigation';
                journeyObj2.cfsuite1__Work_Order_Category__c = 'Animals - Dog - Attack : Investigate & Resolve';
                journeyObj2.cfsuite1__Work_Order_Queue__c = 'Customer_Service_Dog';
                journeyObj2.cfsuite1__WO_Src_Record_Type_Developer_Name__c = 'Investigation';
                journeyObj2.cfsuite1__Equipment__c = 'Approval';
                journeyObj2.cfsuite1__WO_Src_Category__c = 'Test Investigation';
                journeyObj2.cfsuite1__Next_Steps__c = 'Close this WO';
                try
                {
                    insert journeyObj2;
                }
                Catch(DMLException e)
                {
                    system.debug('DML Exception error at TestRecordsFactory.createCfRFlowRecord() ' + e.getMessage());
                }
                cfReqList.add(journeyObj2);
            }
        }
        /*try
        {
            upsert cfReqList;
        }
        Catch(DMLException e)
        {
            system.debug('DML Exception error at TestRecordsFactory.createCfRFlowRecord() ' + e.getMessage());
        }*/
        
        return cfReqList;
    }
    
    
    public static cfsuite1__CFSuiteSettings__c populateCfsuiteSettings()
    {
        cfsuite1__CFSuiteSettings__c newRecord = cfsuite1__CFSuiteSettings__c.getOrgDefaults();
        
        //The commented lines are for records that are defaulted in the setting.  
        
        //newRecord.Additional_Location_Information__c = "Additional Location Information";
        newRecord.cfsuite1__AreaLayerURL__c = 'http://google.com';
        newRecord.cfsuite1__Allowed_File_Extensions__c = 'doc,dot,docx,docm,dotx,dotm,docb,xls,xlt,xlm,xlsx,xlsm,xltx,xltm,xlsb,xlw,csv,pdf,gif,png,jpg,jpeg,heif,heic,msg,tr5,snote';
        //newRecord.AzureStorageContainerName__c = 'Container1';
        //newRecord.AzureStorageName__c = 'Storage1';
        //newRecord.AzureStorageSas__c = 'saas';
        newRecord.cfsuite1__BuildingsLayerUrl__c = 'http://google.com';
        newRecord.Chart_Values__c = 'on hold,test';
        newRecord.cfsuite1__BusLayerUrl__c = 'http://google.com';
        //newRecord.Closed_Case_Status__c = currentRecord.Closed_Case_Status__c;
        newRecord.cfsuite1__Com_Guest_Usr_URL__c = 'http://google.com';
        //newRecord.Com_My_Flwd_Req_Unflw__c = currentRecord.Com_My_Flwd_Req_Unflw__c;
        //newRecord.Com_My_Flwed_Req_Title__c = currentRecord.Com_My_Flwed_Req_Title__c;
        //newRecord.Com_My_Req_Page_Title__c = currentRecord.Com_My_Req_Page_Title__c;
        //newRecord.Community_max_file_size_MB__c = currentRecord.Community_max_file_size_MB__c;
        //newRecord.Community_Profile__c = currentRecord.Community_Profile__c;
        newRecord.cfsuite1__CommunityAccountOwnerId__c = createPortalAccountOwner().Id;
        newRecord.cfsuite1__Councillor_Profile__c = 'CFSuite Community Login Plus User';//28-09
        //newRecord.Create_Child_Work_Orders__c = 'Yes';
        //Account shareAccount = createPersonalAccount('Community', 'Account', 'email@email.com', '0424000000', 'SMS' );
        //insert shareAccount;
        //newRecord.CommunityShareAccountId__c = shareAccount.Id;
        newRecord.cfsuite1__CommunityUserProfileName__c = 'CFSuite Community Login Plus User';//28-09
        newRecord.cfsuite1__Council_Title__c = 'My Test Council';
        //newRecord.Description__c = currentRecord.Description__c;
        newRecord.cfsuite1__Down_For_Maintenance_Site_URL__c = 'http://google.com';
        //newRecord.Duplicate_Active_Agent_Message__c = currentRecord.Duplicate_Active_Agent_Message__c;
        newRecord.cfsuite1__Email_Address_to_Contact__c = 'email@email.com';
        //newRecord.FileUploadApiUrl__c = 'http://google.com';
        newRecord.cfsuite1__GoogleAPIkey__c = 'xxxxxxxxxxxxxx';
        newRecord.cfsuite1__Bypass_Recaptcha__c = 'Yes';
        newRecord.cfsuite1__Matched_User_Error__c = 'Our system shows you already have an account, please Login';
        newRecord.cfsuite1__Max_File_Size_MB__c = 100;
        newRecord.cfsuite1__NewLine__c = '-';
        newRecord.cfsuite1__Open_Status__c = 'Assess and Assign,New,Escalated,On Hold';
        newRecord.cfsuite1__ParcelsCenLayerURL__c = 'http://google.com';
        newRecord.cfsuite1__ParcelsLayerURL__c = 'http://google.com';
        newRecord.cfsuite1__Property_NAR_Delimeter__c = '~';
        newRecord.cfsuite1__Radius__c = '1';
        newRecord.cfsuite1__RecaptchaSiteKey__c = 'xxxxxxxxxxxxx';
        //newRecord.Registered__c = currentRecord.Registered__c;
        //newRecord.Request_Location__c = currentRecord.Request_Location__c;
        newRecord.cfsuite1__RequestWizardThankYouDocId__c = 'xx';
        newRecord.cfsuite1__ReservesLayerURL__c = 'http://google.com';
        //newRecord.Revised_SLA_Label__c = currentRecord.Revised_SLA_Label__c;
        //newRecord.Site_Down_Msg_Content__c = currentRecord.Site_Down_Msg_Content__c;
        newRecord.cfsuite1__Site_URL__c = 'https://google.com';
        //newRecord.SLA_Label__c = currentRecord.SLA_Label__c;
        //newRecord.Space__c = currentRecord.Space__c;  
        //newRecord.System_Administrator__c = currentRecord.System_Administrator__c;
        newRecord.cfsuite1__Thankyou_Page_Image_URL__c = 'https://google.com';
        newRecord.cfsuite1__ImageryLayerURL__c = 'https://google.com';
        newRecord.cfsuite1__TransportLayerURL__c = 'https://google.com';
        //newRecord.User_Type_CspLitePortal__c = currentRecord.User_Type_CspLitePortal__c;
        newRecord.cfsuite1__Update_Details_Case_Category__c = 'Finance - Update Personal Details';
        newRecord.cfsuite1__Update_Details_Case_Queue_Name__c = 'Finance_Rates';
        newRecord.cfsuite1__Update_Details_Case_Reason__c = 'Business Name';
        newRecord.cfsuite1__Update_Details_Case_RT__c = 'Review';
        newRecord.cfsuite1__WO_ClosedStatus__c = 'Completed,Closed';
        newRecord.cfsuite1__Use_Custom_Salutations__c = 'No';
        newRecord.cfsuite1__WorkOrderPrefix__c = '0WO';
        //newRecord.WO_NextStep__c = currentRecord.WO_NextStep__c;
        newRecord.cfsuite1__Suppressed_Customer_Queue_Name__c = 'Ranger_Central_East_North_West_South_Wes';
        newRecord.cfsuite1__Visual_Force_Domain__c = 'visualforce';
        newRecord.Councillor_Status_Value__c = 'Assigned,In Progress,Job Complete';
        
        
        upsert newRecord;
        system.debug('newRecord ---> '+newRecord);
        return newRecord;
    }
    
     public static User createPortalAccountOwner() { 
        
        UserRole portalRole = new UserRole(DeveloperName = 'MyCustomRole', Name = 'My Role', PortalType='None' );  
        insert portalRole;  
        System.debug('portalRole is ' + portalRole);  
        Profile sysAdminProfile = [Select Id from Profile where name = 'System Administrator'];  
        
        User portalAccountOwner = new User(  
            UserRoleId = portalRole.Id,  
            ProfileId = sysAdminProfile.Id,  
            Username = 'portalOwner@cfsuite.portal.owner',  
            Alias = 'Alias',  
            Email='portal.owner@test.com',  
            EmailEncodingKey='UTF-8',  
            Firstname='Portal',  
            Lastname='Owner',  
            LanguageLocaleKey='en_US',  
            LocaleSidKey='en_US',  
            TimeZoneSidKey = 'America/Los_Angeles'  
        );  
        Database.insert(portalAccountOwner);  
        
        /*List<PermissionSetAssignment> newPS = new List<PermissionSetAssignment>();
        Set<Id> psIds = new Set<Id>();
        for(PermissionSetAssignment psa : [SELECT Id, PermissionSetId FROM PermissionSetAssignment where AssigneeId =: portalAccountOwner.Id ])
        {
            psIds.add(psa.PermissionSetId);
        }
        
        
        for(PermissionSet ps : [SELECT Id FROM PermissionSet WHERE Name Like 'CFSuite%'])
        {
            if(!psIds.contains(ps.Id))
            {
                newPS.add(new PermissionSetAssignment(AssigneeId = portalAccountOwner.Id , PermissionSetId = ps.Id));
            }
        }
        if(newPS.size() > 0)
        {
            insert newPS;
        }*/
        return portalAccountOwner;  
    } 
    // Create Case
    public static Case createCase(cfsuite1__CFSuite_Request_Flow__c cfReqObj){
        
        Case cs = new Case();
        cs.RecordTypeId = Schema.SObjectType.Case.getRecordTypeInfosByDeveloperName().get(cfReqObj.cfsuite1__New_Record_Type_Developer_Name__c).getRecordTypeId();
        cs.cfsuite1__cfReq_Category__c = cfReqObj.cfsuite1__Case_Category__c;
        cs.cfsuite1__cfReq_Request_Reason__c = cfReqObj.cfsuite1__Request_Reason__c;
        cs.cfsuite1__cfReq_Request_Sub_Reason__c = cfReqObj.cfsuite1__Request_Sub_Reason__c;
        cs.cfsuite1__cfReq_Additional_Reason__c = cfReqObj.cfsuite1__Additional_Reason__c;
        cs.Description = cfReqObj.cfsuite1__Case_Note_Text_Template__c;
        cs.cfsuite1__Work_Category__c = cfReqObj.cfsuite1__cfReq_Work_Category__c;
        cs.Status = cfReqObj.cfsuite1__New_Status__c;
        cs.cfsuite1__Emergency_Notification__c = cfReqObj.cfsuite1__Emergency__c;
        cs.cfsuite1__SLA__c = cfReqObj.cfsuite1__SLA__c;
        cs.cfsuite1__Department__c = cfReqObj.cfsuite1__Department__c;
        cs.cfsuite1__Division_Portfolio__c = cfReqObj.cfsuite1__Division_Portfolio__c;
        cs.cfsuite1__Team__c = cfReqObj.cfsuite1__Team__c;
        cs.cfsuite1__CFSuite_Request_Flow__c = cfReqObj.Id;
        cs.cfsuite1__Location__Longitude__s = 138.7065;
        cs.cfsuite1__Location__Latitude__s = -34.8269;
        cs.cfsuite1__Request_location__c = 'my test address 123';
        cs.cfsuite1__Category__c = 'Not Used';
        cs.cfsuite1__CFSuite_Misc__c = createMisc();
        cs.cfsuite1__Advise_Your_Preferred_Contact__c = 'Phone';
        cs.cfsuite1__Is_Corrected_Category__c = true;
        cs.cfsuite1__Allow_Incorrect__c = true;
        cs.cfsuite1__Zone_GIS__c = cfReqObj.cfsuite1__Case_Zone__c;
        try
        {
            insert cs;
        }
        Catch(DMLException e)
        {
            system.debug('DML Exception error at TestRecordsFactory.createCase() ' + e.getMessage());
        }
        return cs;
    }
    public static Case createCaseNoInsert(cfsuite1__CFSuite_Request_Flow__c cfReqObj){
        system.debug('check in test data');
        Case cs = new Case();
        cs.RecordTypeId = Schema.SObjectType.Case.getRecordTypeInfosByDeveloperName().get(cfReqObj.cfsuite1__New_Record_Type_Developer_Name__c).getRecordTypeId();
        cs.cfsuite1__cfReq_Category__c = cfReqObj.cfsuite1__Case_Category__c;
        cs.cfsuite1__cfReq_Request_Reason__c = cfReqObj.cfsuite1__Request_Reason__c;
        cs.cfsuite1__cfReq_Request_Sub_Reason__c = cfReqObj.cfsuite1__Request_Sub_Reason__c;
        cs.cfsuite1__cfReq_Additional_Reason__c = cfReqObj.cfsuite1__Additional_Reason__c;
        cs.Description = cfReqObj.cfsuite1__Case_Note_Text_Template__c;
        cs.cfsuite1__Work_Category__c = cfReqObj.cfsuite1__cfReq_Work_Category__c;
        cs.Status = cfReqObj.cfsuite1__New_Status__c;
        cs.cfsuite1__Emergency_Notification__c = cfReqObj.cfsuite1__Emergency__c;
        cs.cfsuite1__SLA__c = cfReqObj.cfsuite1__SLA__c;
        cs.cfsuite1__Department__c = cfReqObj.cfsuite1__Department__c;
        cs.cfsuite1__Division_Portfolio__c = cfReqObj.cfsuite1__Division_Portfolio__c;
        cs.cfsuite1__Team__c = cfReqObj.cfsuite1__Team__c;
        cs.cfsuite1__CFSuite_Request_Flow__c = cfReqObj.Id;
        cs.cfsuite1__Location__Longitude__s = 138.7065;
        cs.cfsuite1__Location__Latitude__s = -34.8269;
        cs.cfsuite1__Request_location__c = 'my test address 123';
        cs.cfsuite1__Category__c = 'Not Used';
        cs.cfsuite1__CFSuite_Misc__c = createMisc();
        //Parcel_Number__c = parcelNumber;
        //cs.ParentId = parentCase;
        //cs.AccountId = customer;
        //cs.Origin = parentOrigin;
        //cs.Advise_Your_Preferred_Contact__c = 'Phone';
        //cs.Additional_location_info__c = parentAdditionalLocationInfo;
        cs.cfsuite1__Is_Corrected_Category__c = true;
        //cs.Attachment_Ids__c = selectedAttachements;
        //cs.CloneFilesFromId__c  recordId;
        cs.cfsuite1__Allow_Incorrect__c = true;
        cs.cfsuite1__Zone_GIS__c = cfReqObj.cfsuite1__Case_Zone__c;

        return cs;
    }
    
    public static String createMisc(){ // Create Misc 
        String miscId = '';
        User usr = createTestUser();
        System.runAs(usr){
            
            Id recordTypeMisc = Schema.SObjectType.cfsuite1__CFSuite_Misc__c.getRecordTypeInfosByName().get('File Logs').getRecordTypeId();
            
            cfsuite1__CFSuite_Misc__c rtId = new cfsuite1__CFSuite_Misc__c();
            if(recordTypeMisc != null){
                rtId.cfsuite1__Component_Name__c = UserInfo.getName();
                rtId.RecordTypeId = recordTypeMisc;
            }else{
                rtId.cfsuite1__Component_Name__c = UserInfo.getName();
            }
            
            insert rtId;
            system.debug('misc rec: '+rtId);
            miscId = rtId.Id;
        }
        createContentDocument(miscId);
        return miscId;
    }
     public static void createContentDocument(String miscId){ // Create ContentDocument
        
        ContentVersion contentVersion = new ContentVersion(
            Title          = 'a picture',
            PathOnClient   = 'Pic.jpg',
            VersionData    = Blob.valueOf('Test Content'),
            IsMajorVersion = true);
        insert contentVersion;
        
        List<ContentDocument> documents = [SELECT Id, Title, LatestPublishedVersionId FROM ContentDocument];
        
        ContentDocumentLink cdl = new ContentDocumentLink();
        cdl.LinkedEntityId = miscId;
        cdl.ContentDocumentId = documents[0].Id;
        cdl.ShareType = 'V';
        cdl.Visibility = 'AllUsers';
        insert cdl;
    }
    
    public static User createTestUser() { // create Admin user
        // User Role
        UserRole ur = new UserRole(Name = 'COO');
        insert ur;
        
        // System Admin Profile
        Id profID = [SELECT Id FROM Profile WHERE Name = 'System Administrator'].Id;
        String orgId = UserInfo.getOrganizationId(); // Org Id
        String dateString = String.valueof(Datetime.now()).replace(' ','').replace(':','').replace('-','');
        
        Integer randomInt = Integer.valueOf(math.rint(math.random()*1000000));
        String uniqueName = orgId + dateString + randomInt;
        User tuser = new User(  firstname = 'Test FirstName',
                              lastName = 'Test LastName',
                              email = uniqueName + '@test' + orgId + '.org',
                              Username = uniqueName + '@test' + orgId + '.org',
                              EmailEncodingKey = 'ISO-8859-1',
                              Alias = uniqueName.substring(18, 23),
                              TimeZoneSidKey = 'America/Los_Angeles',
                              LocaleSidKey = 'en_US',
                              LanguageLocaleKey = 'en_US',
                              ProfileId = profID,
                              UserRoleId = ur.Id);
        try
        {
            insert tuser;
        }
        Catch(DMLException e)
        {
            system.debug('DML Exception error at TestRecordsFactory.createTestUser() ' + e.getMessage());
        }
        return tuser;
    }
}