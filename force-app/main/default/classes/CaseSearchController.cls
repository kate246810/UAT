global with sharing class CaseSearchController {
    
    
    /**
* @description Return CaseDetails
* @return CaseDetail
*/
    @AuraEnabled
    public static CaseDetail getCaseDetails(String recordId) {
        system.debug('Interested_Parties1: ');
        List<Case> cases = CommunityUserCaseDetailHelperClass.getCaseDetail(recordId);
         system.debug('cases>>>>>>>>>>: '+cases[0].cfsuite1__CFSuite_Request_Flow__r.cfsuite1__Is_Hidden_From_Map_and_Case_Details__c);
        
        if (!cases.isEmpty()) {
            Boolean onBehalfOfValue = cases[0].cfsuite1__On_Behalf_Of__c;
            system.debug('onBehalfOfValue>>>>>>>>>>: '+onBehalfOfValue);
              } 
        
        List<cfsuite1__CFSuite_Misc__c> OnBehalfRecords = [
            SELECT Id, cfsuite1__Exception_Message__c
            FROM cfsuite1__CFSuite_Misc__c
            WHERE RecordType.Name = 'On Behalf Of'
        ];
        system.debug('check the value in onBehafReccords'+OnBehalfRecords);
        String CustName;
        String fnLN;
        String emailValue;
        String mobileValue;
        for(cfsuite1__CFSuite_Misc__c cfm :OnBehalfRecords)
        {
            Account Acc = (Account) JSON.deserialize(cfm.cfsuite1__Exception_Message__c,Account.class);
            
            IF(  Acc.Description == recordId)
            {
                CustName = acc.FirstName + ' ' + acc.LastName + ', ' + acc.PersonMobilePhone + ', ' + acc.PersonEmail;
                fnLn = acc.FirstName+ ' '+acc.LastName;
                emailValue = acc.PersonEmail;
                mobileValue = acc.PersonMobilePhone;
                system.debug(CustName);   
            }
        }
        // cfsuite1__CFSuiteSettings__c defaultSettings = cfsuite1__CFSuiteSettings__c.getOrgDefaults();
        cfsuite1__CFSuiteSettings__c defaultSettings = CFSuiteSettingsUtility.getCFSuiteSettings();
        CaseDetail caseWrapper = new CaseDetail();
        caseWrapper.ipName = CustName;
        caseWrapper.ipFirstLastName = fnLN;
        caseWrapper.ipMobile = mobileValue;
        caseWrapper.ipEmail = emailValue;
        if(cases.size() > 0) {
            List<CaseStatus> csList = [Select Id, MasterLabel From CaseStatus Where IsClosed = true AND MasterLabel Like :cases[0].Status];
            caseWrapper.caseRecord = cases[0];
            caseWrapper.caseRecord.cfsuite1__On_Behalf_Of__c=cases[0].cfsuite1__On_Behalf_Of__c;
            //Added  for Security Review.
            List<WorkOrder> workOrders = [Select id,cfsuite1__Other_On_Hold_Reason_Information__c,cfsuite1__Comments__c,cfsuite1__Close_Reason__c, cfsuite1__Revised_DueDate__c from WorkOrder WHERE CaseId = :cases[0].Id  ORDER BY CreatedDate LIMIT 1];
            if(workOrders != null && workOrders.size() > 0){
                caseWrapper.workOrder = workOrders[0];
            }
            
            boolean isRestrictedDetails = isHiddenCaseCategory(cases[0].cfsuite1__cfReq_Category__c, cases[0]);
            boolean isPrivate = isPrivateCaseCategory(cases[0].cfsuite1__cfReq_Category__c, cases[0]);
            system.debug('this is the value of private '+ isPrivate );
            String userType = userInfo.getUserType();
            caseWrapper.isGuestUser = false;
            if(userType.equalsIgnoreCase('Guest')){
                caseWrapper.isGuestUser = true;
                caseWrapper.profileName = 'Guest user Profile';
                //if its a guest user and the ID is for a Councillor Question, blank the details so it doesn't show up in dev tools in the browser
                if(cases[0].cfsuite1__cfReq_Category__c.equalsIgnoreCase('Councillor Question'))
                {
                    caseWrapper.caseRecord.cfsuite1__Question__c = '';
                    caseWrapper.caseRecord.cfsuite1__Response__c = '';
                }
            }
            else{
                caseWrapper.profileId = userInfo.getProfileId();
                String userProfileName = [Select Id,Profile.Name,ProfileId from User where profileId =: caseWrapper.profileId and Id=: userinfo.getUserId()].Profile.Name;
                caseWrapper.profileName = userProfileName;
            }
            
            caseWrapper.isCaseClosed = false;
            if(csList.size() > 0){
                caseWrapper.isCaseClosed = true;
            }
            if(isPrivate){
                caseWrapper.isPublic = false;
                caseWrapper.showRestrictedDetails = false;
                caseWrapper.isPrivate = false;
                if(!userType.equalsIgnoreCase('Guest')){
                    User u = getLoggedinUserDetails();
                    if(u.Contact.AccountId == cases[0].AccountId){
                        caseWrapper.isPrivate = true;
                    }
                    if(cases != null && cases[0].cfsuite1__cfReq_Category__c.equalsIgnoreCase('Councillor Question')){
                        if(caseWrapper.profileName == defaultSettings.cfsuite1__Councillor_Profile__c )
                        {
                            caseWrapper.isPrivate = true;
                        }
                        else 
                        {
                            //if its a logged in user and the ID is for a Councillor Question, blank the details so it doesn't show up in dev tools in the browser
                            caseWrapper.caseRecord.cfsuite1__Question__c = '';
                            caseWrapper.caseRecord.cfsuite1__Response__c = '';
                        }
                        
                    }
                }
            }
            
            if(isRestrictedDetails){
                caseWrapper.isPublic = false;
                caseWrapper.showRestrictedDetails = true;
                caseWrapper.isPrivate = false;
            }
            else{
                caseWrapper.isPublic = true;
                caseWrapper.showRestrictedDetails = false;
                caseWrapper.isPrivate = false;
            }
        }
        
        // logic for Chart
        // Create a new map to store the status and days
        Map<String, Integer> statusDaysMap = new Map<String, Integer>();
        //only these status values use 
       
        List<String> predefinedStatusList = new List<String>{'Assess and Assign','Assigned','In Progress','On Hold','Job Complete'};
        List<String> finalStatusValue = new List<String>();
        if(defaultSettings.Chart_Values__c != '' && defaultSettings.Chart_Values__c != null)
        {
            finalStatusValue = defaultSettings.Chart_Values__c.split(',');
        }
        // Merge the lists
        finalStatusValue.addAll(predefinedStatusList);
        Set<String> uniqueStatuses = new Set<String>(finalStatusValue);
        List<String> finalStatusVal = new List<String>(uniqueStatuses);
        system.debug(finalStatusVal);
        
        
        // Query the Case object to get the creation date and initial status
        Case c = [SELECT CreatedDate, Status FROM Case WHERE Id = :recordId];
        
        // Initialize variables to store the previous status and date
        String prevStatus = c.Status;
        Date prevDate = c.CreatedDate.date();
        Integer totalDays = prevDate.daysBetween(Date.today());
        // Query the Case History object for a specific case
        List<CaseHistory> caseHistories = [SELECT OldValue, NewValue, CreatedDate FROM CaseHistory WHERE CaseId = :recordId AND Field = 'Status' ORDER BY CreatedDate];
        
        // Check if there are any records in the CaseHistory object
        if (caseHistories.size() > 0) {
            // Get the first status change date
            Date firstStatusChangeDate = caseHistories[0].CreatedDate.date();
            String firstStatus = (String)caseHistories[0].OldValue;
            // Calculate the number of days between the case creation date and the first status change date
            Integer daysBetween = prevDate.daysBetween(firstStatusChangeDate);
            System.debug('Case stayed in status first ' + firstStatus + ' for ' + daysBetween + ' days');
            
            // Add the first status and days to the map if it is present in finalStatusVal list
            if (finalStatusVal.contains(firstStatus)) {
                statusDaysMap.put(firstStatus, daysBetween);
            }
            
            // Loop through the case history records
            for (CaseHistory ch : caseHistories) {
                // Get the new status and date
                String newStatus = (String)ch.NewValue;
                Date newDate = ch.CreatedDate.date();
                
                // Calculate the number of days between the two dates
                daysBetween = prevDate.daysBetween(newDate);
                System.debug('Case stayed in status ' + prevStatus + ' for ' + daysBetween + ' days');
                
                // Add the status and days to the map if it is present in finalStatusVal list
                if (finalStatusVal.contains(prevStatus)) {
                    statusDaysMap.put(prevStatus, daysBetween);
                }
                
                // Set the previous status and date to the current values
                prevStatus = newStatus;
                prevDate = newDate;
            }
            
            // Calculate the number of days between the last status change and today
            daysBetween = prevDate.daysBetween(Date.today());
            System.debug('Case stayed in status ' + prevStatus + ' for ' + daysBetween + ' days');
            
            // Add the last status and days to the map if it is present in finalStatusVal list
            if (finalStatusVal.contains(prevStatus)) {
                statusDaysMap.put(prevStatus, daysBetween);
            }
        } else {
            // There are no records in the CaseHistory object, so calculate the number of days between the case creation date and today
            Integer daysBetween = prevDate.daysBetween(Date.today());
            System.debug('Case stayed in status ' + prevStatus + ' for ' + daysBetween + ' days');
            
            // Add the first status and days to the map if it is present in finalStatusVal list
            if (finalStatusVal.contains(prevStatus)) {
                statusDaysMap.put(prevStatus, daysBetween);
            }
        }
        
        // Put remaining finalStatusVal values with 0 value in caseStatusMap
        for (String val : finalStatusVal) {
            if (!statusDaysMap.containsKey(val)) {
                statusDaysMap.put(val, 0);
            }
        }
        
        // Sort caseStatusMap by key in alphabetical order
        List<String> sortedKeysList = new List<String>(statusDaysMap.keySet());
        sortedKeysList.sort();
         // Find the index of 'Job Complete' and remove it
        Integer jobCompleteIndex = sortedKeysList.indexOf('Job Complete');
        if (jobCompleteIndex >= 0) {
            sortedKeysList.remove(jobCompleteIndex);
        }
        
        // Add 'Job Complete' to the end of the list
        sortedKeysList.add('Job Complete');
        system.debug('sortedKeysList: '+sortedKeysList);
        Map<String, Integer> sortedCaseStatusMap = new Map<String, Integer>();
        for (String key : sortedKeysList) {
            sortedCaseStatusMap.put(key, statusDaysMap.get(key));
        }
        
        //Integer totalDays = prevDate.daysBetween(Date.today());
        caseWrapper.caseStatusMap = sortedCaseStatusMap;
        caseWrapper.totalDays = totalDays;
        system.debug(caseWrapper);
        return caseWrapper;
    }
    /*
    @AuraEnabled
    public static List<String> getCaseStatusValue(String caseId) {
        List<CaseHistory> caseHis = [SELECT Id, Field, OldValue, NewValue, CreatedDate
                                     FROM CaseHistory
                                     WHERE CaseId = :caseId AND Field = 'Status'];
        system.debug('the value in the list is '+caseHis);
        Case cs = [Select CreatedDate from Case Where Id = :caseId ];
        Set<String> statusVal = new Set<String>();
        List<caseHistory> Assessandassign = New List<caseHistory>();
        List<caseHistory> Inprogress = New List<caseHistory>();
        Map<string , integer > statuses = New Map<string , integer >();
        Datetime assessandassigndate = Datetime.Now();
        for (CaseHistory cst : caseHis) {
            IF(cst.OldValue == 'Assess and Assign'){
                Assessandassign.add(cst);
            }
            IF(cst.NewValue == 'In Progress'){
                Inprogress.add(cst);
                
            }
            IF(cst.NewValue == 'Assigned'){
                
            }
            IF(cst.NewValue == 'On Hold'){
                
            }
            IF(cst.NewValue == 'Job Completed'){
                
            }
            
            statusVal.add((String)cst.OldValue);
            
            statusVal.add((String)cst.NewValue);
        }
        system.debug('check the value of date assess and assign '+Assessandassign[0].CreatedDate);
        system.debug('check the value of date IN Progress '+Inprogress[0].CreatedDate);
        DateTime assess = Inprogress[0].CreatedDate;
        DateTime inprogresss = Assessandassign[0].CreatedDate;
        Integer difference = (Integer)((inprogresss.getTime() - assess.getTime()) / (1000 * 60 * 60 * 24)); // Calculate difference in days
        system.debug('date of value'+ difference);
        List<String> lstStatusVal = new List<String>(statusVal);
        system.debug(lstStatusVal);
        return lstStatusVal;
    }
    */
    @AuraEnabled
    public static boolean isPrivateCaseCategory(String Category, Case theCase) {
        List<String> savedHiddenCategories = new List<String>();
        List<cfsuite1__CFSuite_Request_Flow__c> categoriesList = new List<cfsuite1__CFSuite_Request_Flow__c>();
        categoriesList = [SELECT cfsuite1__Case_Category__c FROM cfsuite1__CFSuite_Request_Flow__c WHERE cfsuite1__Is_Hidden_From_Map_And_Case_Details__c = TRUE AND cfsuite1__Case_Category__c=: Category AND RecordType.DeveloperName = 'Display_Category' ];
        system.debug('the list of category is '+categoriesList);
        if(!categoriesList.isEmpty() || theCase.cfsuite1__CFSuite_Request_Flow__r.cfsuite1__Is_Hidden_From_Map_And_Case_Details__c)
            return true;
        else
            return false;
    }
    
    @AuraEnabled
    public static boolean isHiddenCaseCategory(String Category, Case theCase) {
        List<String> savedHiddenCategories = new List<String>();
        List<cfsuite1__CFSuite_Request_Flow__c> categoriesList = new List<cfsuite1__CFSuite_Request_Flow__c>();
        categoriesList = [SELECT cfsuite1__Case_Category__c FROM cfsuite1__CFSuite_Request_Flow__c WHERE cfsuite1__is_Hidden_From_Internal_Staff__c = TRUE AND cfsuite1__Case_Category__c=: Category AND RecordType.DeveloperName = 'Display_Category' ];
        if(!categoriesList.isEmpty() || theCase.cfsuite1__CFSuite_Request_Flow__r.cfsuite1__is_Hidden_From_Internal_Staff__c)
            return true;
        else
            return false;
    }
    
    /**
* @description Return User record
* @return user
*/
    @AuraEnabled
    public static User getLoggedinUserDetails () {
        //This query is not covered by  as we do not want to give Contact access in the 
        //Community User's profile.  This way there is no chance that a community user will ever get access to a contact record.
        User currentUser = [SELECT id, ContactId, Contact.Accountid FROM User WHERE id=: UserInfo.getUserId()];
        return currentUser;
    }
    
    
    /**
* @description Returns values based on custom labels
* @return String - values of custom label "Assigned_Status"
*/
    @AuraEnabled
    public static String getCustomLabel(String label) {
        String status;
        //CFSuiteSettings__c defaultSettings = CFSuiteSettings__c.getOrgDefaults();
        cfsuite1__CFSuiteSettings__c defaultSettings = CFSuiteSettingsUtility.getCFSuiteSettings();
        if (label.equalsIgnoreCase('Assigned_Status')) {
            status = defaultSettings.cfsuite1__Assigned_Status__c;
        } else if (label.equalsIgnoreCase('In_Progress_Status')) {
            status = defaultSettings.cfsuite1__In_Progress_Status__c;
        } else if (label.equalsIgnoreCase('Complete_Status')) {
            status = defaultSettings.cfsuite1__Complete_Status__c;
        }
        return status;
    }
    
    @AuraEnabled
    public static cfsuite1__CFSuiteSettings__c getCFSuiteSettings(){
        //return CFSuiteSettings__c.getOrgDefaults();
        return CFSuiteSettingsUtility.getCFSuiteSettings();
    }
    
    @AuraEnabled
    public static List<String> getHiddenCaseCategories() { //cfReqgetHiddenCaseCategories
        List<String> savedHiddenCategories = new List<String>();
        if (!Schema.sObjectType.cfsuite1__CFSuite_Request_Flow__c.isAccessible() || 
            !Schema.sObjectType.cfsuite1__CFSuite_Request_Flow__c.fields.Name.isAccessible() || !Schema.sObjectType.cfsuite1__CFSuite_Request_Flow__c.fields.cfsuite1__is_Hidden_From_Internal_Staff__c.isAccessible() )
        {
            Trigger.new[0].addError('Insufficient access - CFSuite_Request_Flow__c Inaccessible');
        } else {
            for(cfsuite1__CFSuite_Request_Flow__c cSetting : [SELECT Name, cfsuite1__Case_Category__c FROM cfsuite1__CFSuite_Request_Flow__c WHERE (cfsuite1__is_Hidden_From_Internal_Staff__c = TRUE OR cfsuite1__Is_Hidden_From_Map_and_Case_Details__c = TRUE) AND RecordType.DeveloperName='Display_Category'  ORDER BY Name]) {
                //savedHiddenCategories.add(cSetting.Name.trim());
                savedHiddenCategories.add(cSetting.cfsuite1__Case_Category__c.trim());
            }
            savedHiddenCategories.sort();
        }
        
        return savedHiddenCategories;
    }
    
    global class CaseDetail {
        @AuraEnabled
        public Case caseRecord { get; set; }
        @AuraEnabled
        public WorkOrder workOrder { get; set; }
        @AuraEnabled
        public boolean isPublic { get; set; }
        @AuraEnabled
        public boolean showRestrictedDetails{ get; set; }
        @AuraEnabled
        public boolean isPrivate{ get; set; }
        @AuraEnabled
        public boolean isCaseClosed{ get; set; }
        @AuraEnabled
        public boolean isGuestUser{ get; set; }
        @AuraEnabled
        public String profileId{ get; set; }
        @AuraEnabled
        public String profileName{ get; set; }
        @AuraEnabled
        public String ipName {get; set; }
         @AuraEnabled
        public String ipFirstLastName {get; set; }
         @AuraEnabled
        public String ipMobile {get; set; }
         @AuraEnabled
        public String ipEmail {get; set; }
        @AuraEnabled
        public Map<String, Integer> caseStatusMap {get; set; }
        @AuraEnabled
        public Integer totalDays { get; set; }
    }
    
    // dummy test coverage
  /*  public static void dummy(){
        Integer i = 1;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
    }*/
}