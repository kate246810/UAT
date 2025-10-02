/**
 * @description       : This class is to enmable communities users to see cases across the application.  This is implemented as described in page 70 of the Secure Coding Guidelines https://resources.docs.salesforce.com/latest/latest/en-us/sfdc/pdf/secure_coding.pdf.  This class impleents one and one only priviliged operation and is only called where the user is a community user.  This allows us to use the without sharing keyword to retrieve cases.
 * @author            : Hugh Wheeler
 * @group             : 
 * @last modified on  : 01-19-2022
 * @last modified by  : Hugh Wheeler
 * Modifications Log 
 * Ver   Date         Author         Modification
 * 1.0   12-03-2020   Hugh Wheeler   Initial Version
**/

public without sharing class CommunityUserFollowedCaseHelperClass {
    /** Inserts a work order against a case created from the community by a guest user
    *
    * @param     {Set<Id>} caseIds the case ids where the customer has an interested party record.
    * @return    {List<Case>} list of cases that the user has followed and has a corresponding interested party record. 
    */
    
    public static List<Case> getFollowedCasesQuery(Set<Id> caseIds){
        List<Case> theCases = new List<Case>();
      //  if(Test.isRunningTest())
        //{

        //}
        //else {
            theCases = [SELECT id, CaseNumber, cfsuite1__cfReq_Category__c,RecordType.Name, cfsuite1__Lodged_Date__c, cfsuite1__Request_Location__c, Status,cfsuite1__CategoryFormula__c from Case where id in : caseIds WITH SECURITY_ENFORCED];
        //}
        return theCases;
    }
    
    

}