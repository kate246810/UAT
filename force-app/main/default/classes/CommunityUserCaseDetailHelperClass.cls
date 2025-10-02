/**
* @description       : This class is to enmable communities users to see limited case details across the application.  This is implemented as described in page 70 of the Secure Coding Guidelines https://resources.docs.salesforce.com/latest/latest/en-us/sfdc/pdf/secure_coding.pdf.  This class impleents one and one only priviliged operation and is only called where the user is a community user.  This allows us to use the without sharing keyword to retrieve limited information about a case.
* @author            : Hugh Wheeler
* @group             : 
* @last modified on  : 02-20-2023
* @last modified by  : hugh Wheeler
* Modifications Log 
* Ver   Date         Author         Modification
* 1.0   12-03-2020   Hugh Wheeler   Initial Version
**/

public without sharing class CommunityUserCaseDetailHelperClass {
    /** Queries for a single case that the user may not have access to.  This is then displayed in a custom component that displays only Category, Date Loged and Location of the request 
*
* @param     {String} recordId the Id of the case to retrieve
* @return    {List<Case>} The case record found stored in a list. This will only ever be one record as it is queried by ID
*/
    public static List<Case> getCaseDetail(String recordId)
    {
        List<Case> cases = new List<Case>();
        try{
            cases = [SELECT Id,cfsuite1__Due_Date__c,cfsuite1__On_Behalf_Of__c,cfsuite1__SLA__c,AccountId,CaseNumber,CreatedDate,Status,Description, RecordType.Name,cfsuite1__cfReq_Category__c,cfsuite1__cfReq_Request_Reason__c,cfsuite1__cfReq_Request_Sub_Reason__c,cfsuite1__cfReq_Additional_Reason__c,
            cfsuite1__CategoryFormula__c,cfsuite1__Close_Reason__c,cfsuite1__Amount__c, cfsuite1__Transfer_From__c,cfsuite1__Transfer_From__r.Name,cfsuite1__Transfer_To__c,cfsuite1__Transfer_To__r.Name, cfsuite1__Change_From__c, 
            cfsuite1__Change_To__c, cfsuite1__Request_Reason__c, cfsuite1__Advise_Your_Preferred_Contact__c,cfsuite1__On_Hold_Reason__c,cfsuite1__Revised_Due_Date__c,Send_Response__c,
                     cfsuite1__Frequency__c, cfsuite1__Payment_Date__c, cfsuite1__Payment_Method__c, Reason, cfsuite1__Request_Location__c, cfsuite1__Question__c,cfsuite1__Response__c, Account.Name, 
                     cfsuite1__CFSuite_Request_Flow__r.cfsuite1__Is_Hidden_From_Map_and_Case_Details__c, cfsuite1__CFSuite_Request_Flow__r.cfsuite1__Is_Hidden_From_Community__c, cfsuite1__CFSuite_Request_Flow__r.cfsuite1__is_Hidden_From_Internal_Staff__c, cfsuite1__Team__c, Unit_Manager__c
                     FROM Case WHERE Id = :recordId  LIMIT 1]; //WITH SECURITY_ENFORCED
        } catch(exception e){
            system.debug('Error message: ' + e.getMessage() + ', ' + e.getStackTraceString());
        }
        return cases;
    }
    
    
}