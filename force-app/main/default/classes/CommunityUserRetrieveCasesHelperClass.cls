/**
 * @description       : This class is to enmable communities users to see cases across the application.  This is implemented as described in page 70 of the Secure Coding Guidelines https://resources.docs.salesforce.com/latest/latest/en-us/sfdc/pdf/secure_coding.pdf.  This class impleents one and one only priviliged operation and is only called where the user is a community user.  This allows us to use the without sharing keyword to retrieve cases.
 * @author            : Hugh Wheeler
 * @group             : 
 * @last modified on  : 03-23-2023
 * @last modified by  : hugh Wheeler
 * Modifications Log 
 * Ver   Date         Author         Modification
 * 1.0   12-03-2020   Hugh Wheeler   Initial Version
**/

public without sharing class CommunityUserRetrieveCasesHelperClass {
        /** This method queried for cases in one of three different ways.  Firstly all cases that are not closed.  Secondly all cases where the hidden categories and the closed cases are removed and *   thirdly a single case by case number and finally all cases that are not closed where the category is set.
        *
        * @param     {String} queryType the type of query to run in this instance.  all - all cases, notHiddenCategory - all cases less hidden categories, Other - all cases for the given category
        * @param     {String} category Optional - passed if the cases to be returned are to be restricted to one category
        * @param     {Set<String>} caseClosedStatusSet mandatory - a list of closed categories to exclude freom each query
        * @param     {List<String>} savedHiddenCategories Optional - list of hidden categories to be excluded in the query
    
        * @return    {List<Case>} the list off cases tro be displayed to the community user.
        */
        public static List<Case> retrieveCasesForCommunity(String queryType, String category, Set<String> caseClosedStatusSet, List<String> statusList, List<String> savedHiddenCategories, Date aMonthAgo, String recordTypeId, String councilName )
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
    
        @AuraEnabled
        public static List<Case> councilFilter(List<Case> caseList, String councilName) // see ESS ticket 00008314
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
    }