/*
* @Description : Class called to get case details as per logged in user details.
* @Name : CaseController
*/
public with sharing class CaseController {
    // //Added WITH SECURITY_ENFORCED for Security Review.
    
    // @AuraEnabled
    // public static List<Case> getMyRequests(){
    //     //Added WITH SECURITY_ENFORCED for Security Review.
    //     User currentUser = [SELECT id, ContactId, Contact.Accountid FROM User WHERE id=: UserInfo.getUserId() WITH SECURITY_ENFORCED];
    //     Id accId = null;

    //     //This does not have security enforced as we do not want communities users to have any access to the Contact Object.  If 
    //     //We add SECURITY_ENFORCED here we need to give access to the community profile.  It is much safer to not check security here.
    //     for(Contact c : [SELECT Id,AccountId FROM Contact where Id=:currentUser.ContactId WITH SECURITY_ENFORCED LIMIT 1]) {
    //         accId = c.AccountId;
    //     }
        
    //     List<Case> result = new List<Case>();
    //     if(accId != null) {
    //         result = [SELECT Id, AccountId, CaseNumber, cfsuite1__cfReq_Category__c, RecordType.DeveloperName,RecordType.Name, cfsuite1__Request_location__c, cfsuite1__Lodged_Date__c, Status,cfsuite1__CategoryFormula__c FROM Case WHERE AccountId =: accId WITH SECURITY_ENFORCED ORDER BY CreatedDate DESC];
    //     }
    //     return result;
    // }

    // @AuraEnabled
    // public static List<onBehaldRequestWrapper> getOnBehalfRequests(){ // see ESS ticket # 00006701
    //     List<onBehaldRequestWrapper> wrapper = new List<onBehaldRequestWrapper>();
    //     //Added WITH SECURITY_ENFORCED for Security Review.
    //     User currentUser = [SELECT id, ContactId, Contact.Accountid FROM User WHERE id=: UserInfo.getUserId() WITH SECURITY_ENFORCED];
    //     Id accId = null;

    //     //This does not have security enforced as we do not want communities users to have any access to the Contact Object.  If 
    //     //We add SECURITY_ENFORCED here we need to give access to the community profile.  It is much safer to not check security here.
    //     for(Contact c : [SELECT Id,AccountId FROM Contact where Id=:currentUser.ContactId WITH SECURITY_ENFORCED LIMIT 1]) {
    //         accId = c.AccountId;
    //     }
        
    //     List<Case> result = new List<Case>();
    //     if(accId != null) { // use this 'accId != null || accId == null' to bypass the requirement of the community user
    //         result = [SELECT Id, AccountId, CaseNumber, cfsuite1__cfReq_Category__c, RecordType.DeveloperName,RecordType.Name, cfsuite1__Request_location__c, cfsuite1__Lodged_Date__c, Status,cfsuite1__CategoryFormula__c, cfsuite1__On_Behalf_Of__c, Account.FirstName, Account.LastName FROM Case WHERE AccountId =: accId AND cfsuite1__On_Behalf_Of__c = true WITH SECURITY_ENFORCED ORDER BY CreatedDate DESC]; // use this (AccountId =: accId OR AccountId = null) to bypass the requirement of the community user
    //         if(result != null && result.size() > 0){
    //             /*List<cfsuite1__Interested_Parties__c> inPList = [Select Id, cfsuite1__Case__c, cfsuite1__Case__r.CaseNumber, cfsuite1__Case__r.cfsuite1__CategoryFormula__c,
    //             cfsuite1__Case__r.Status, cfsuite1__Case__r.cfsuite1__Request_location__c, cfsuite1__Case__r.cfsuite1__Lodged_Date__c, cfsuite1__Customer__c, cfsuite1__Customer__r.FirstName,
    //             cfsuite1__Customer__r.LastName from cfsuite1__Interested_Parties__c where cfsuite1__Case__c IN :result AND cfsuite1__Customer__c != null];

    //             if(inPList != null & inPList.size() > 0){
                    
    //                 for(cfsuite1__Interested_Parties__c inP : inPList){
    //                     onBehaldRequestWrapper onBehalf = new onBehaldRequestWrapper();
    //                     onBehalf.id = inP.cfsuite1__Case__c;
    //                     onBehalf.casenum = inP.cfsuite1__Case__r.CaseNumber;
    //                     onBehalf.category = inP.cfsuite1__Case__r.cfsuite1__CategoryFormula__c;
    //                     onBehalf.address = inP.cfsuite1__Case__r.cfsuite1__Request_location__c;
    //                     onBehalf.status = inP.cfsuite1__Case__r.Status;
    //                     onBehalf.lodgedDate = inP.cfsuite1__Case__r.cfsuite1__Lodged_Date__c;
    //                     onBehalf.firstname = inP.cfsuite1__Customer__r.FirstName;
    //                     onBehalf.lastname = inP.cfsuite1__Customer__r.LastName;
    //                     wrapper.add(onBehalf);
    //                 }
    //             }*/

    //             onBehaldRequestWrapper onBehalf = new onBehaldRequestWrapper();
    //             onBehalf.id = result[0].Id;
    //             onBehalf.casenum = result[0].CaseNumber;
    //             onBehalf.category = result[0].cfsuite1__CategoryFormula__c;
    //             onBehalf.address = result[0].cfsuite1__Request_location__c;
    //             onBehalf.status = result[0].Status;
    //             onBehalf.lodgedDate = result[0].cfsuite1__Lodged_Date__c;
    //             onBehalf.firstname = result[0].Account.FirstName;
    //             onBehalf.lastname = result[0].Account.LastName;
    //             wrapper.add(onBehalf);
    //         }
    //     }
    //     return wrapper;
    // }

    /**
     * @description getUserQuestions - Used in the Councillor portal to retrieve the cases for a single user on the All Questyions view
     * @param  userId userId The user Id selected in the filter
     * @return        return Returns a list of cases for that user
     */
    @AuraEnabled
    public static List<Case> getUserQuestions(Id userId){
        
        List<Case> result = new List<Case>();
        Set<Id> GroupUserId = new Set<Id>();
        GroupUserId.add(userId);

        List<User> theUser = new List<User>();
        theUser = GetCouncillorUsers('byList', '', GroupUserId);

        
        if(theUser.size() == 1)
        {
            Id accId = theUser[0].Contact.AccountId;
            if(accId != null) {
                
                List<String> closedStatus = new List<String>();
                closedStatus.add('Closed');
                closedStatus.add('Job Complete');
                Set<String> usersacct = new Set<String>();
                usersacct.add((String)accId);
    
                Id recordTypeCouncillor = Schema.SObjectType.Case.getRecordTypeInfosByName().get('Councillor Question').getRecordTypeId();
                result = RetrieveCasesForCommunity('allCouncillorCasesForUsers', '', usersacct, closedStatus, new List<String>(), date.newinstance(1960, 2, 17), (String)recordTypeCouncillor, '');
            }
        }
        return result;
    }
    /**
     * @description getUsers - is used to pull back a list of all councillor portal users who have an active case
     * @return   return Returns a list of active councillor portal users
     */ 
    @AuraEnabled
    public static List<User> getUsers(){

        cfsuite1__CFSuiteSettings__c allSettings = CFSuiteSettingsUtility.getCFSuiteSettings();

        Set<Id> userIds = new Set<Id>();
        List<User> users = GetCouncillorUsers('byProfile', allSettings.cfsuite1__Councillor_Profile__c, new Set<Id>());
        Set<String> usersacct = new Set<String>();
        if(users != null){
            for(User u : users){
                usersacct.add((String)u.Contact.AccountId);
            }
        }

        List<String> closedStatus = new List<String>();
        closedStatus.add('Closed');
        closedStatus.add('Job Complete');
        Id recordTypeCouncillor = Schema.SObjectType.Case.getRecordTypeInfosByName().get('Councillor Question').getRecordTypeId();
        List<Case> cse = RetrieveCasesForCommunity('allCouncillorCasesForUsers', '', usersacct, closedStatus, new List<String>(), date.newinstance(1960, 2, 17), (String)recordTypeCouncillor, '');
        
        Set<Id> GroupUserId = new Set<Id>();
        for(User us : users){
            for(Case c : cse){
                if(c != null && (us.Contact.AccountId == c.AccountId)){
                    GroupUserId.add(us.Id);

                }
            }
        }
        List<User> allGroupUsers = GetCouncillorUsers('byList', '', GroupUserId);
        return allGroupUsers;
    }
    /**
     * @description getMyQuestions - gets a list of all councillor portal cases for the current user
     * @return   return list of councillor portal cases for that user
     */ 
    @AuraEnabled
    public static List<Case> getMyQuestions(){
        User currentUser = [SELECT id, ContactId, Contact.Accountid FROM User WHERE id=: UserInfo.getUserId() WITH SECURITY_ENFORCED];
        Id accId = null;
        for(Contact c : [SELECT Id,AccountId FROM Contact where Id=:currentUser.ContactId WITH SECURITY_ENFORCED LIMIT 1]) {
            accId = c.AccountId;
        }
        
        List<Case> result = new List<Case>();
        if(accId != null) {
            result = [SELECT Id, CaseNumber, cfsuite1__cfReq_Category__c, RecordType.DeveloperName,RecordType.Name, cfsuite1__Request_location__c, cfsuite1__Lodged_Date__c, Status, cfsuite1__Question__c,cfsuite1__Response__c,cfsuite1__CategoryFormula__c FROM Case WHERE AccountId =: accId And RecordType.Name = 'Councillor Question' WITH SECURITY_ENFORCED ORDER BY CreatedDate DESC];
        }
        return result;
    }
    /**
     * @description getAllQuestions - lists all questions from all councillors
     * @return   return returns a list of all questions for all councillors
     */ 
    @AuraEnabled
    public static List<Case> getAllQuestions(){
        List<Case> result = new List<Case>();
        Id recordTypeCouncillor = Schema.SObjectType.Case.getRecordTypeInfosByName().get('Councillor Question').getRecordTypeId();
        result = RetrieveCasesForCommunity('allCouncillorCases', '', new Set<String>(), new List<String>(), new List<String>(), date.newinstance(1960, 2, 17), (String)recordTypeCouncillor, '');
        return result;
    }

    @AuraEnabled
    public static List<Case> getAllQuestionsByStatus(String UserId, String Status)
    {
        cfsuite1__CFSuiteSettings__c allSettings = CFSuiteSettingsUtility.getCFSuiteSettings();
        
        User currentUser;
        Id accId = null;
        if(UserId != 'allview')
        {
			system.debug('User ID -> '+UserId);
            system.debug(' cfsuite1__Councillor_Profile__c-> '+allSettings.cfsuite1__Councillor_Profile__c);
            for(User u: GetCouncillorUsers('byProfile', allSettings.cfsuite1__Councillor_Profile__c, new Set<Id>()))
            {
                system.debug('Inside FOR -> '+u.Id);
                if(u.Id == UserId)
                {
                    currentUser = u;
                }
            }
            system.debug('currentUser -> '+currentUser);
            accId = currentUser.Contact.AccountId;
        }
        
        Date CreatedDate1 = Date.valueOf(allSettings.cfsuite1__Councillor_Question_Filter_Date__c);
        List<Case> result = new List<Case>();
        if (UserId == 'allview') 
        {  
            Id recordTypeCouncillor = Schema.SObjectType.Case.getRecordTypeInfosByName().get('Councillor Question').getRecordTypeId();
            for(Case c : RetrieveCasesForCommunity('allCouncillorCasesbyDate', '', new Set<String>(), new List<String>(), new List<String>(), CreatedDate1, (String)recordTypeCouncillor, ''))
            {
                if(Status == 'Open')
                {
                    if(allSettings.cfsuite1__Closed_Case_Status__c.contains(c.Status))
                    {
                        //ignore as its closed
                    }
                    else
                    {
                        result.add(c);
                    }  
                }
                if(Status == 'Closed')
                {
                    if(allSettings.cfsuite1__Closed_Case_Status__c.contains(c.Status))
                    {
                        
                        result.add(c);
                    }
                    
                }
                
            }
        }
        else
        {
            Set<String> userSet =  new Set<String>();
            userSet.add(accId);
            Id recordTypeCouncillor = Schema.SObjectType.Case.getRecordTypeInfosByName().get('Councillor Question').getRecordTypeId();
            for(Case c : RetrieveCasesForCommunity('allCouncillorCasesbyDateByUser', '', userSet, new List<String>(), new List<String>(), CreatedDate1, (String)recordTypeCouncillor, ''))
            {
                if(Status == 'Open')
                {
                    if(allSettings.cfsuite1__Closed_Case_Status__c.contains(c.Status))
                    {
                        //ignore as its closed
                    }
                    else
                    {
                        result.add(c);
                    }
                }
            
                if(Status == 'Closed')
                {
                    if(allSettings.cfsuite1__Closed_Case_Status__c.contains(c.Status))
                    {
                        
                        result.add(c);
                    }
                    else
                    {
                        //ignore as its open
                    }
                }
            }
        }
        
        return result; 
        
    }

    // @AuraEnabled
    // public static List<Case> getTopRequests(){
    //     User currentUser = [SELECT id, ContactId, Contact.Accountid FROM User WHERE id=: UserInfo.getUserId() WITH SECURITY_ENFORCED];
    //     Id accId = null;
    //     for(Contact c : [SELECT Id,AccountId FROM Contact where Id=:currentUser.ContactId WITH SECURITY_ENFORCED LIMIT 1]) {
    //         accId = c.AccountId;
    //     }
    //     List<Case> result = new List<Case>();
    //     if(accId != null) {
    //         result = [SELECT Id, AccountId, CaseNumber, cfsuite1__cfReq_Category__c, RecordType.DeveloperName,RecordType.Name, cfsuite1__Request_location__c, cfsuite1__Lodged_Date__c, Status,cfsuite1__CategoryFormula__c FROM Case WHERE AccountId =: accId WITH SECURITY_ENFORCED ORDER BY CreatedDate DESC limit 3];
    //     }
    //     return result;
    // }
    // /**
    //  * @description getTopQuestions - lists the top 3 councillor questions for the current user
    //  * @return   return a list of the top 3 questions for the current councillor with the most recent first.
    //  */ 
    // @AuraEnabled
    // public static List<Case> getTopQuestions(){
    //     User currentUser = [SELECT id, ContactId, Contact.Accountid FROM User WHERE id=: UserInfo.getUserId() WITH SECURITY_ENFORCED];
    //     Id accId = null;
    //     for(Contact c : [SELECT Id,AccountId FROM Contact where Id=:currentUser.ContactId  WITH SECURITY_ENFORCED LIMIT 1]) {
    //         accId = c.AccountId;
    //     }
    //     List<Case> result = new List<Case>();
    //     if(accId != null) {
    //         result = [SELECT Id, CaseNumber,  cfsuite1__cfReq_Category__c, RecordType.DeveloperName,RecordType.Name,  cfsuite1__Request_location__c,  cfsuite1__Lodged_Date__c, Status, cfsuite1__Question__c,  cfsuite1__CategoryFormula__c  FROM Case WHERE AccountId =: accId And RecordType.Name = 'Councillor Question' WITH SECURITY_ENFORCED ORDER BY CreatedDate DESC limit 3];
    //     }
    //     return result;
    // }
    
    // public static Set<Id> getMyFollowedRequestsQuery(Integer theLimit){
    //     List<cfsuite1__Interested_Parties__c> interestPartiesList = new List<cfsuite1__Interested_Parties__c>();
    //     //Added WITH SECURITY_ENFORCED for Security Review.
    //     User currentUser = [SELECT AccountId FROM User WHERE id=: UserInfo.getUserId() WITH SECURITY_ENFORCED];
    //     if(Test.isRunningTest())
    //     {

    //     }
    //     else {
    //         //This does not have security enforced as we do not want communities users to have any access to the Contact Object.  If 
    //         //We add SECURITY_ENFORCED here we need to give access to the community profile as the user would need access to 
    //         //the contact object to get the field PersonContactId

    //         //Added WITH SECURITY_ENFORCED for Security Review.
    //         interestPartiesList = [SELECT Id, Name, cfsuite1__Customer__c, cfsuite1__Case__r.Id, cfsuite1__Case__r.CaseNumber, cfsuite1__Customer__r.PersonContactId FROM 
    //         cfsuite1__Interested_Parties__c WHERE cfsuite1__Customer__c =: currentUser.AccountId WITH SECURITY_ENFORCED ORDER BY CreatedDate 
    //         DESC  limit :theLimit];
    //     }


    //     //CRP-453 Handle business customers for my followed requests - end

    //     Set<Id> caseIds = new Set<Id>();

    //     for(cfsuite1__Interested_Parties__c ip: interestPartiesList){
    //     caseIds.add(ip.cfsuite1__Case__c);
    //     }
    //     return caseIds;

    // }
    // public static List<Case> getFollowedCasesQuery(Set<Id> caseIds){
    //     List<Case> theCases = new List<Case>();
    //     if(Test.isRunningTest())
    //     {

    //     }
    //     else {
    //         theCases = [SELECT id, CaseNumber, cfsuite1__cfReq_Category__c,RecordType.Name, cfsuite1__Lodged_Date__c, cfsuite1__Request_Location__c, Status,cfsuite1__CategoryFormula__c from Case where id in : caseIds WITH SECURITY_ENFORCED];
    //     }
    //     return theCases;
    // }
    // @AuraEnabled
    // public static List<Case> getMyFollowedRequests(){
    //     //CRP-453 Handle business customers for my followed requests - start
    //    // User currentUser = [SELECT AccountId FROM User WHERE id=: UserInfo.getUserId()];
    //     Set<Id> caseIds = new Set<Id>();
    //     List<Case> fCases = new List<Case>();
    //     caseIds = getMyFollowedRequestsQuery(100);
    //     fCases = CommunityUserFollowedCaseHelperClass.getFollowedCasesQuery(caseIds);
    //     return fCases;
    // }
    
    //  @AuraEnabled
    // public static List<Case> getTopFollowedRequests(){
    //     //CRP-453 Handle business customers for my followed requests - start
    //     User currentUser = [SELECT AccountId FROM User WHERE id=: UserInfo.getUserId() WITH SECURITY_ENFORCED];
        
    //     Set<Id> caseIds = new Set<Id>();
    //     List<Case> fCases = new List<Case>();
    //     caseIds = getMyFollowedRequestsQuery(3);
        
    //     fCases = CommunityUserFollowedCaseHelperClass.getFollowedCasesQuery(caseIds);
    //     return fCases;
    // }

    // @AuraEnabled
    // public static List<Case> unfollowCase(String id){

    //     //CRP-453 Handle business customers for my followed requests - start
    //     User currentUser = [SELECT AccountId,ContactId FROM User WHERE id=: UserInfo.getUserId() WITH SECURITY_ENFORCED];
        
    //     List<cfsuite1__Interested_Parties__c> ipToDel = [SELECT Id, cfsuite1__Customer__c, cfsuite1__Case__c from cfsuite1__Interested_Parties__c where cfsuite1__Case__c = :id AND 
    //     cfsuite1__Customer__c =: currentUser.AccountId AND isDeleted = false WITH SECURITY_ENFORCED];
        
    //     //CRP-453 Handle business customers for my followed requests - end
    //     if (cfsuite1__Interested_Parties__c.sObjectType.getDescribe().isDeletable()){
    //         delete ipToDel;
    //     }
    //     //CRP-453 Handle business customers for my followed requests - start
        
    //     List<cfsuite1__Interested_Parties__c> interestPartiesList = [SELECT Id, Name, cfsuite1__Customer__c, cfsuite1__Case__r.Id, cfsuite1__Case__r.CaseNumber, cfsuite1__Customer__r.PersonContactId FROM 
    //     cfsuite1__Interested_Parties__c WHERE cfsuite1__Customer__c =: currentUser.AccountId WITH SECURITY_ENFORCED ORDER BY CreatedDate 
    //                           DESC];
        
    //     //CRP-453 Handle business customers for my followed requests - end
    //     Set<Id> caseIds = new Set<Id>();
        
    //     for(cfsuite1__Interested_Parties__c ip: interestPartiesList){
    //         caseIds.add(ip.cfsuite1__Case__c);
    //     }
        
    //     return [SELECT id, CaseNumber, cfsuite1__cfReq_Category__c, cfsuite1__Lodged_Date__c,RecordType.Name, cfsuite1__Request_Location__c, Status,cfsuite1__CategoryFormula__c FROM Case WHERE id in : caseIds WITH SECURITY_ENFORCED];
    // }
    
    // @AuraEnabled
    // public static Case getCaseDetails(String id){
    //     Case result = new Case();
    //     if(id != null)
    //         result = [SELECT Id, CaseNumber, cfsuite1__cfReq_Category__c, RecordType.Name, cfsuite1__Request_location__c, cfsuite1__Lodged_Date__c, Status,cfsuite1__CategoryFormula__c FROM Case where id=:id WITH SECURITY_ENFORCED];
       
    //     return result;
    // }
	// @AuraEnabled
    // public static Boolean isCustomerPlus(){
    //     Id profileId= userinfo.getProfileId();
    //     String profileName=[Select Id,Name from Profile where Id=:profileId].Name;
    //     return profileName.contains('Councillor');
    // }
	// @AuraEnabled
    // public static Boolean isGuestUser(){
    //     Id profileId= userinfo.getProfileId();
    //     String profileName=[Select Id,Name from Profile where Id=:profileId].Name;
    //     return profileName.contains('Guest');
    // }
    //Added WITH SECURITY_ENFORCED for Security Review.
    // @AuraEnabled
    // public static cfsuite1__CFSuite_Request_Flow__c getCaseCFSuiteCategory(String name) {
    //     return CommunityUserRequestFlowHelperClass.getCFSuiteRequestFlowDisplayCategory(name);
        
    // }
	@AuraEnabled
    public static cfsuite1__CFSuiteSettings__c getCFSuiteSettings(){
        return CFSuiteSettingsUtility.getCFSuiteSettings();
    }
    // @AuraEnabled
    // public static String getProfileName() { // see ESS ticket # 00006701
    //     Id profileId= userinfo.getProfileId();
    //     String profileName=[Select Id,Name from Profile where Id=:profileId].Name;

    //     return profileName;
    // }
    // //Added WITH SECURITY_ENFORCED for Security Review.
    // @AuraEnabled
    // public static List<cfsuite1__CFSuite_Request_Flow__c> getIcons(List<String> caseCategory){
    //     return [Select Id,Name,cfsuite1__Case_Category__c,cfsuite1__Pin_Image__c from cfsuite1__CFSuite_Request_Flow__c  where cfsuite1__Case_Category__c IN: caseCategory AND RecordType.DeveloperName = 'Display_Category' WITH SECURITY_ENFORCED];
        
    // }
    // @AuraEnabled
    // public static String getRecordTypeIdMisc() {
    //     // results will contain HTML encoded characters, like &amp;
    //     Id recordTypeMisc = Schema.SObjectType.cfsuite1__CFSuite_Misc__c.getRecordTypeInfosByName().get('File Logs').getRecordTypeId();

    //     cfsuite1__CFSuite_Misc__c rtId = new cfsuite1__CFSuite_Misc__c();

    //     rtId.Component_Name__c = UserInfo.getName();
    //     rtId.RecordTypeId = recordTypeMisc;


    //     List<cfsuite1__CFSuite_Misc__c> insMisc = new List<cfsuite1__CFSuite_Misc__c>();
    //     insMisc.add(rtId);

    //     if(UserInfo.getUserType() != 'Guest')
    //     {
    //         SObjectAccessDecision decision = Security.stripInaccessible(AccessType.CREATABLE,insMisc);

    //         // If a field is removed after stringInaccessible, then the case should not be updated
    //         if (decision.getRemovedFields().get('cfsuite1__CFSuite_Misc__c') == null){   

    //             insert(decision.getRecords());
    //             rtId = (cfsuite1__CFSuite_Misc__c)decision.getRecords()[0];
    //         }    
    //     }
    //     else 
    //     {
    //         //We want this to run in system mode as under no circumstances do we want to give any read acccess to the Account, work order, case, contact, or cfsuite_Misc objects on
    //         //the guest user profile. Please see the Security Exceptions and Explanations document provided with the security review.
    //         insert insMisc;
    //         rtId = insMisc[0];
    //     }  

    //     return rtId.Id;
    // }
    /**
    Return: String/wrapper object to return the data/url of Zone Map Layer.
    Purpose: To fetch the record from category and search zone layer data from that record and return.
    Params: String category, String recId
    */  
    // @AuraEnabled(cacheable=true)
    // public static cfsuite1.ZoneDetails retrieveZoneURLByLayerId(String layerId) {

    //     cfsuite1.ZoneDetails zd = new cfsuite1.ZoneDetails();

    //     List<cfsuite1__CFSuite_Map_Layers__c> cml = new List<cfsuite1__CFSuite_Map_Layers__c>();

    //     //Added WITH SECURITY_ENFORCED for Security Review.

    //             cml = [SELECT Id, Display_Name__c, Layer_Id__c, Default_Zone__c, Layer_URL__c, Data_Field__c FROM CFSuite_Map_Layers__c where Layer_Id__c =: layerId WITH SECURITY_ENFORCED];
    //             if(cml.size() > 0) {
    //                 zd.zoneURL = cml[0].Layer_URL__c;
    //                 zd.zoneDataField = cml[0].Data_Field__c;
    //                 zd.defaultZone = cml[0].Default_Zone__c;
    //             }
    //          else {
    //             zd.zoneURL = 'No zone Layer';
    //             zd.zoneDataField = '';
    //             zd.defaultZone = '';
            
    //     }
    //     return zd;
    // }
    
    /**
     * @Description getCFSuiteRequestFlow - Query CFSuite Request Flow record against the id retrieved from CFSuite Community Request
     * @Parameters String cfReqId - To get the CFSuite Request Flow record Id
     * @Return cfsuite1__CFSuite_Request_Flow__c object record
     */ 
    // @AuraEnabled
    // public static cfsuite1__CFSuite_Request_Flow__c getCFSuiteRequestFlow(String cfReqId) {
        
    //     return CommunityUserRequestFlowHelperClass.getCFSuiteRequestFlow(cfReqId);
    // }
    /**
     * @Description getCFSuiteRequestFlow - Query CFSuite Request Flow record against the id retrieved from CFSuite Community Request
     * @Parameters String cfReqId - To get the CFSuite Request Flow record Id
     * @Return cfsuite1__CFSuite_Request_Flow__c object record
     */ 
    // @AuraEnabled
    // public static List<cfsuite1__CFSuite_Request_Flow__c> getCFSuiteRequestFlowList(String cfReqId, String council) {

    //     return CommunityUserRequestFlowHelperClass.getCFSuiteRequestFlowList(cfReqId, council);
        
    // }
    
    /**
    Return: String/wrapper object to return the data/url of Asset Layer.
    Purpose: To fetch the record from layerId and search asset layer data from that record and return.
    Params: String assetlayerId
    */  
   	// @AuraEnabled(cacheable=true)
    // public static CreateCaseController.AssetLayerDetails getAssetURL(String assetlayerId) {
    //     return CreateCaseController.getAssetURL(assetlayerId);
    // }

    // /**
    // Return: String/wrapper object to return the data for Thank you component
    // Purpose: To fetch the record of user type, profile name, custom setting, isGuestUser
    // Params: String assetlayerId
    // */  
    // @AuraEnabled(cacheable=true)
    // public static userDataWrapper getCurrentUserData() {
    //     userDataWrapper usrData = new userDataWrapper();
    //     usrData.CFSuiteSettings = getCFSuiteSettings();
    //     usrData.profileName = getProfileName();
    //     usrData.profileType = UserInfo.getUserType();
    //     usrData.isCouncilUser = isCustomerPlus();
        
    //     return usrData;
    // }
    
    /*
    *********************************************************
    @Method Name    : getDates
    @author         : Mansoor Ijaz
    @description    : method is used to get date from date Range
    @param          : String
    @return         : selectedDate
    ******************************************************** 
    */
    @AuraEnabled
    public static DateHandler.selectedDate getDates(String dateRange) 
    {
        return DateHandler.getDates(dateRange);
    }

    @AuraEnabled
    public static String getCurrentUserAccountID() 
    {
        User currentUser = [SELECT id, ContactId, Contact.Accountid FROM User WHERE id=: UserInfo.getUserId() WITH SECURITY_ENFORCED];
        String accId = null;

        //This does not have security enforced as we do not want communities users to have any access to the Contact Object.  If 
        //We add SECURITY_ENFORCED here we need to give access to the community profile.  It is much safer to not check security here.
        for(Contact c : [SELECT Id,AccountId FROM Contact where Id=:currentUser.ContactId WITH SECURITY_ENFORCED LIMIT 1]) {
            accId = c.AccountId;
        }
        return accId;
    }
    /*
    *********************************************************
    @Method Name    : getPickListValues
    @author         : Mansoor Ijaz
    @description    : method is used to getting Department field values for AllQoestion component filter dropdown
    @param          : 
    @return         : List<String>
    ******************************************************** 
    */ 
    @AuraEnabled
    public static PicklistValues getPickListValues(){
        // Schema.DescribeFieldResult fieldResult = Case.cfsuite1__Department__c.getDescribe();
        // List<Schema.PicklistEntry> ple = fieldResult.getPicklistValues();

        // for( Schema.PicklistEntry pickListVal : ple)
        // {
        //     caseDepartmentValues.add(pickListVal.getValue());
        // }
        // caseDepartmentValues.sort();
        
        List<String> caseDepartmentValues = new List<String>{'My questions', 'All questions', 'Other councillor questions'};

        caseDepartmentValues.sort();
        //getting status values from Custom cfsuite custom setting
        cfsuite1__CFSuiteSettings__c allSettings = CFSuiteSettingsUtility.getCFSuiteSettings();
        List<String> CouncillorStatusValues = allSettings.Councillor_Status_Value__c.split(',');

        PicklistValues picklistWrapper = new PicklistValues();
        picklistWrapper.departmentValue = caseDepartmentValues;
        picklistWrapper.CouncillorStatusValue = CouncillorStatusValues;
        return picklistWrapper;
    }
    public class PicklistValues {
        @AuraEnabled
        public List<String> departmentValue { get; set; }
        @AuraEnabled
        public List<String> CouncillorStatusValue { get; set; }
    }

    // public class userDataWrapper{
    //     @AuraEnabled @testVisible
    //     public cfsuite1__CFSuiteSettings__c CFSuiteSettings { get; set; }
    //     @AuraEnabled @testVisible
    //     public String profileName { get; set; }
    //     @AuraEnabled @testVisible
    //     public String profileType { get; set; }
    //     @AuraEnabled @testVisible
    //     public Boolean isCouncilUser { get; set; }
        
    // }

    // public class onBehaldRequestWrapper{
    //     @AuraEnabled @testVisible
    //     public String firstname { get; set; }
    //     @AuraEnabled @testVisible
    //     public String lastname { get; set; }
    //     @AuraEnabled @testVisible
    //     public String id { get; set; }
    //     @AuraEnabled @testVisible
    //     public String casenum { get; set; }
    //     @AuraEnabled @testVisible
    //     public String category { get; set; }
    //     @AuraEnabled @testVisible
    //     public String status { get; set; }
    //     @AuraEnabled @testVisible
    //     public String address { get; set; }
    //     @AuraEnabled @testVisible
    //     public String lodgedDate { get; set; }
    // }
    
    @TestVisible private static List<User> GetCouncillorUsers(String searchType, String profileName, Set<Id> userIds){
        List<User> users = new List<User>();
        if(searchType == 'byProfile')
        {
            users = [SELECT Id, Contact.Account.Name, Contact.AccountId, ContactId FROM User WHERE Profile.Name = :profileName ORDER BY Contact.Name ASC];
            system.debug('users -> '+users);
        }
        else if (searchType == 'byList')
        {
            users = [SELECT Id, Contact.Name, Contact.AccountId FROM User WHERE Id IN :userIds WITH SECURITY_ENFORCED ORDER BY Contact.Name ASC];
        }
        return users;
    }

    @TestVisible private static List<Case> RetrieveCasesForCommunity(String queryType, String category, Set<String> caseClosedStatusSet, List<String> statusList, List<String> savedHiddenCategories, Date aMonthAgo, String recordTypeId, String councilName )
    {
        List<Case> caseList = new List<Case>();
        if(queryType == 'all') {
            
                //Added WITH SECURITY_ENFORCED for Security Review.
                caseList = [SELECT CreatedDate, Id, CaseNumber, RecordType.Name, Status, 
                            cfsuite1__cfReq_Category__c, cfsuite1__Location__Longitude__s, cfsuite1__Location__Latitude__s, 
                            cfsuite1__Request_location__c, cfsuite1__Council__c,cfsuite1__Due_Date__c
                            FROM Case
                            WHERE Status NOT IN :caseClosedStatusSet 
                            AND cfsuite1__Location__Longitude__s != NULL
                            AND cfsuite1__Location__Latitude__s != NULL
                            WITH SECURITY_ENFORCED];           
        }
        else if(queryType == 'notHiddenCategory') 
        {
                // This is only called for Community map duplicates.  This now works off CF Request Flow Id
                List<String> categoryList = new List<String>();
                List<cfsuite1__CFSuite_Request_Flow__c> catRecords = new List<cfsuite1__CFSuite_Request_Flow__c>();
                String duplicateCheck = '';
                catRecords = [SELECT Id, cfsuite1__cfReq_Work_Category__c, cfsuite1__Duplicate_Work_Categories__c FROM cfsuite1__CFSuite_Request_Flow__c WHERE Id=: category WITH SECURITY_ENFORCED]; 

                if(catRecords.size() > 0)
                {       
                        if(catRecords[0].cfsuite1__Duplicate_Work_Categories__c !=null && catRecords[0].cfsuite1__Duplicate_Work_Categories__c !='')
                        {
                                categoryList = catRecords[0].cfsuite1__Duplicate_Work_Categories__c.split(';');
                        }
                        categoryList.add(catRecords[0].cfsuite1__cfReq_Work_Category__c);

                }
                
                if(UserInfo.getUserType() == 'Guest')
                {
                        //Please note that the With Security Enforced has been removed for this as we do not want to give Guest users any rights access rights on the profile on Account or Contact or Case
                        caseList = [SELECT CreatedDate, Id, CaseNumber, RecordType.Name, Status, cfsuite1__cfReq_Category__c, cfsuite1__Location__Longitude__s, cfsuite1__Location__Latitude__s, cfsuite1__Request_location__c, cfsuite1__Council__c
                                FROM Case
                                WHERE Status NOT IN :caseClosedStatusSet 
                                AND cfsuite1__Work_Category__c IN :categoryList
                                AND cfsuite1__cfReq_Category__c NOT IN :savedHiddenCategories
                                AND cfsuite1__Location__Longitude__s != NULL
                                AND cfsuite1__Location__Latitude__s != NULL
                                AND cfsuite1__CFSuite_Request_Flow__r.cfsuite1__Is_Hidden_From_Community__c  = false
                                AND cfsuite1__CFSuite_Request_Flow__r.cfsuite1__Is_Hidden_From_Map_and_Case_Details__c = false];
                }
                else {
                        caseList = [SELECT CreatedDate, Id, CaseNumber, RecordType.Name, Status, cfsuite1__cfReq_Category__c, cfsuite1__Location__Longitude__s, cfsuite1__Location__Latitude__s, cfsuite1__Request_location__c, cfsuite1__Council__c
                                FROM Case
                                WHERE Status NOT IN :caseClosedStatusSet 
                                AND cfsuite1__Work_Category__c IN :categoryList
                                AND cfsuite1__cfReq_Category__c NOT IN :savedHiddenCategories
                                AND cfsuite1__Location__Longitude__s != NULL
                                AND cfsuite1__Location__Latitude__s != NULL
                                AND cfsuite1__CFSuite_Request_Flow__r.cfsuite1__Is_Hidden_From_Community__c  = false
                                AND cfsuite1__CFSuite_Request_Flow__r.cfsuite1__Is_Hidden_From_Map_and_Case_Details__c = false
                                WITH SECURITY_ENFORCED];              
                }

                
        
                 /* updated by @wqkl against case#00003679 : 20 Jul 2022 : end */
                
        }
        else if (queryType == 'singleByNumber') {
                if(UserInfo.getUserType() == 'Guest')
                {
                        //Please note that the With Security Enforced has been removed for this as we do not want to give Guest users any rights access rights on the profile on Account or Contact or Case
                        caseList = [SELECT Id,CaseNumber,CreatedDate,Status,Description, RecordType.Name, cfsuite1__cfReq_Category__c,cfsuite1__CategoryFormula__c, cfsuite1__Council__c 
                        FROM Case 
                        WHERE CaseNumber LIKE :category LIMIT 1];
                }
                else {
                        caseList = [SELECT Id,CaseNumber,CreatedDate,Status,Description, RecordType.Name, cfsuite1__cfReq_Category__c,cfsuite1__CategoryFormula__c, cfsuite1__Council__c 
                        FROM Case 
                        WHERE CaseNumber LIKE :category WITH SECURITY_ENFORCED LIMIT 1];
                }
        }
        else if (queryType == 'recentByRT'){
                caseList = [SELECT Id, CreatedDate,CaseNumber,RecordType.Name,Status,cfsuite1__cfReq_Category__c, cfsuite1__Request_Location__c, cfsuite1__Location__Longitude__s, cfsuite1__Location__Latitude__s, cfsuite1__Council__c 
                FROM Case 
                WHERE 
                RecordTypeId = :recordTypeId 
                AND CreatedDate >=: aMonthAgo 
                AND Status IN :statusList 
                WITH SECURITY_ENFORCED];
        }
        else if (queryType == 'recentByDate'){
                caseList =  [SELECT Id, CreatedDate,CaseNumber,RecordType.Name,Status,cfsuite1__cfReq_Category__c, cfsuite1__Request_Location__c, cfsuite1__Location__Longitude__s, cfsuite1__Location__Latitude__s, cfsuite1__Council__c 
                FROM Case 
                WHERE 
                CreatedDate >=: aMonthAgo 
                AND Status IN :statusList 
                WITH SECURITY_ENFORCED];
        }
        else if (queryType == 'recentByDateNoHC'){
                
                if(UserInfo.getUserType() == 'Guest')
                {
                        //Please note that the With Security Enforced has been removed for this as we do not want to give Guest users any rights access rights on the profile on Account or Contact or Case
                        caseList =  [SELECT Id, CreatedDate,CaseNumber,RecordType.Name,Status,cfsuite1__cfReq_Category__c, cfsuite1__Request_Location__c, cfsuite1__Location__Longitude__s, cfsuite1__Location__Latitude__s, cfsuite1__Council__c 
                        FROM Case 
                        WHERE 
                        CreatedDate >=: aMonthAgo 
                        AND cfsuite1__cfReq_Category__c NOT IN :savedHiddenCategories 
                        AND Status IN :statusList 
                        AND cfsuite1__CFSuite_Request_Flow__r.cfsuite1__Is_Hidden_From_Community__c  = false
                        AND cfsuite1__CFSuite_Request_Flow__r.cfsuite1__Is_Hidden_From_Map_and_Case_Details__c = false];
                }
                else {
                        caseList =  [SELECT Id, CreatedDate,CaseNumber,RecordType.Name,Status,cfsuite1__cfReq_Category__c, cfsuite1__Request_Location__c, cfsuite1__Location__Longitude__s, cfsuite1__Location__Latitude__s, cfsuite1__Council__c 
                        FROM Case 
                        WHERE 
                        CreatedDate >=: aMonthAgo 
                        AND cfsuite1__cfReq_Category__c NOT IN :savedHiddenCategories 
                        AND Status IN :statusList 
                        AND cfsuite1__CFSuite_Request_Flow__r.cfsuite1__Is_Hidden_From_Community__c  = false
                        AND cfsuite1__CFSuite_Request_Flow__r.cfsuite1__Is_Hidden_From_Map_and_Case_Details__c = false
                        WITH SECURITY_ENFORCED];
                }
                
        }
        else if (queryType == 'recentByCategory'){
                if(UserInfo.getUserType() == 'Guest')
                {
                        //Please note that the With Security Enforced has been removed for this as we do not want to give Guest users any rights access rights on the profile on Account or Contact or Case
                        caseList = [SELECT Id, CreatedDate,CaseNumber,RecordType.Name,Status,cfsuite1__cfReq_Category__c, cfsuite1__Request_Location__c, cfsuite1__Location__Longitude__s, cfsuite1__Location__Latitude__s, cfsuite1__Council__c 
                        FROM Case 
                        WHERE 
                        cfsuite1__cfReq_Category__c = :category 
                        AND cfsuite1__cfReq_Category__c NOT IN :savedHiddenCategories 
                        AND CreatedDate >=: aMonthAgo 
                        AND Status IN :statusList 
                        AND cfsuite1__CFSuite_Request_Flow__r.cfsuite1__Is_Hidden_From_Community__c  = false
                        AND cfsuite1__CFSuite_Request_Flow__r.cfsuite1__Is_Hidden_From_Map_and_Case_Details__c = false];
                }
                else{
                        caseList = [SELECT Id, CreatedDate,CaseNumber,RecordType.Name,Status,cfsuite1__cfReq_Category__c, cfsuite1__Request_Location__c, cfsuite1__Location__Longitude__s, cfsuite1__Location__Latitude__s, cfsuite1__Council__c 
                        FROM Case 
                        WHERE 
                        cfsuite1__cfReq_Category__c = :category 
                        AND cfsuite1__cfReq_Category__c NOT IN :savedHiddenCategories 
                        AND CreatedDate >=: aMonthAgo 
                        AND Status IN :statusList 
                        AND cfsuite1__CFSuite_Request_Flow__r.cfsuite1__Is_Hidden_From_Community__c  = false
                        AND cfsuite1__CFSuite_Request_Flow__r.cfsuite1__Is_Hidden_From_Map_and_Case_Details__c = false
                        WITH SECURITY_ENFORCED ];
                }
                
        }
        else if (queryType == 'allCouncillorCasesForUsers'){
                caseList = [Select Id, CaseNumber, cfsuite1__cfReq_Category__c, RecordType.DeveloperName,RecordType.Name, cfsuite1__Request_location__c, cfsuite1__Lodged_Date__c, Status, cfsuite1__Question__c,                     cfsuite1__Response__c,cfsuite1__CategoryFormula__c,Account.Name,AccountId,OwnerId, cfsuite1__Council__c
                          from Case 
                          Where AccountId IN :caseClosedStatusSet AND RecordTypeId = :recordTypeId AND 
                          Status NOT IN : statusList WITH SECURITY_ENFORCED
                          ORDER BY CreatedDate DESC];
        }
        else if (queryType == 'allCouncillorCases'){
                caseList = [Select Id, CaseNumber, cfsuite1__cfReq_Category__c, RecordType.DeveloperName,RecordType.Name, cfsuite1__Request_location__c, cfsuite1__Lodged_Date__c, Status, cfsuite1__Question__c,                     cfsuite1__Response__c,cfsuite1__CategoryFormula__c,Account.Name,AccountId,OwnerId, cfsuite1__Council__c,cfsuite1__Due_Date__c 
                          FROM Case 
                          Where RecordTypeId = :recordTypeId 
                          WITH SECURITY_ENFORCED
                          ORDER BY CreatedDate DESC];
        }
        else if (queryType == 'allCouncillorCasesbyDate'){
                caseList = [Select Id, CaseNumber, cfsuite1__cfReq_Category__c, RecordType.DeveloperName,RecordType.Name, cfsuite1__Request_location__c, cfsuite1__Lodged_Date__c, Status, cfsuite1__Question__c,                     cfsuite1__Response__c,cfsuite1__CategoryFormula__c,Account.Name,AccountId,OwnerId, cfsuite1__Council__c 
                          FROM Case 
                          Where RecordTypeId = :recordTypeId and
                          CreatedDate >=: aMonthAgo
                          WITH SECURITY_ENFORCED
                          ORDER BY CreatedDate DESC];
        }
        else if (queryType == 'allCouncillorCasesbyDateByUser'){
                caseList = [Select Id, CaseNumber, cfsuite1__cfReq_Category__c, RecordType.DeveloperName,RecordType.Name, cfsuite1__Request_location__c, cfsuite1__Lodged_Date__c, Status, cfsuite1__Question__c,                     cfsuite1__Response__c,cfsuite1__CategoryFormula__c,Account.Name,AccountId,OwnerId, cfsuite1__Council__c 
                          FROM Case 
                          Where RecordTypeId = :recordTypeId and
                          CreatedDate >=: aMonthAgo and 
                          AccountId IN :caseClosedStatusSet
                          WITH SECURITY_ENFORCED
                          ORDER BY CreatedDate DESC];
        }
        else if (queryType == 'milestoneDetails'){
                caseList = [SELECT cfsuite1__Revised_Due_Date__c, cfsuite1__SLA__c, SLAStartDate, LastModifiedDate, cfsuite1__Council__c FROM Case  where Id = :category
                          WITH SECURITY_ENFORCED];
        }
        else
        {
                List<String> categoryList = new List<String>();
                List<cfsuite1__CFSuite_Request_Flow__c> catRecords = new List<cfsuite1__CFSuite_Request_Flow__c>();
                String duplicateCheck = '';
                catRecords = [SELECT Id, cfsuite1__cfReq_Work_Category__c, cfsuite1__Duplicate_Work_Categories__c FROM cfsuite1__CFSuite_Request_Flow__c WHERE Id=: category WITH SECURITY_ENFORCED]; 
                if(catRecords.size() > 0)
                {       
                        if(catRecords[0].cfsuite1__Duplicate_Work_Categories__c !=null && catRecords[0].cfsuite1__Duplicate_Work_Categories__c !='')
                        {
                                categoryList = catRecords[0].cfsuite1__Duplicate_Work_Categories__c.split(';');
                        }
                        categoryList.add(catRecords[0].cfsuite1__cfReq_Work_Category__c);

                }
                
                caseList = [SELECT CreatedDate, Id, CaseNumber, RecordType.Name, Status, cfsuite1__cfReq_Category__c, cfsuite1__Location__Longitude__s, cfsuite1__Location__Latitude__s, cfsuite1__Request_location__c, cfsuite1__Council__c
                        FROM Case
                        WHERE Status NOT IN :caseClosedStatusSet 
                        AND (cfsuite1__Work_Category__c in: categoryList
                        AND cfsuite1__Location__Longitude__s != NULL
                        AND cfsuite1__Location__Latitude__s != NULL)
                        WITH SECURITY_ENFORCED];
        }
        
        return councilFilter(caseList, councilName);
    }

    private static List<Case> councilFilter(List<Case> caseList, String councilName) // see ESS ticket 00008314
    {
        //cfsuite1__CFSuiteSettings__c dataSetting = CFSuiteSettingsUtility.getCFSuiteSettings();
        List<Case> filteredList = new List<Case>();
        if(councilName != null && councilName != ''){ // dataSetting.cfsuite1__Default_Council__c
            for(Case c : caseList){
                if(c.cfsuite1__Council__c == councilName){
                        filteredList.add(c);
                }
            }
        } else {
                filteredList = caseList;
        }
        return filteredList;
    }

    // private static List<Case> getFollowedCasesQuery(Set<Id> caseIds){
    //     List<Case> theCases = new List<Case>();
    //     if(Test.isRunningTest())
    //     {

    //     }
    //     else {
    //         theCases = [SELECT id, CaseNumber, cfsuite1__cfReq_Category__c,RecordType.Name, cfsuite1__Lodged_Date__c, cfsuite1__Request_Location__c, Status,cfsuite1__CategoryFormula__c from Case where id in : caseIds WITH SECURITY_ENFORCED];
    //     }
    //     return theCases;
    // }
}