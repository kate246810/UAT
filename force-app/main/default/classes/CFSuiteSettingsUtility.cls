/**
 * @description       : 
 * @author            : Hugh Wheeler
 * @group             : 
 * @last modified on  : 10-18-2022
 * @last modified by  : hugh Wheeler
 * Modifications Log 
 * Ver   Date         Author         Modification
 * 1.0   10-27-2020   Hugh Wheeler   Initial Version
**/
public with sharing class CFSuiteSettingsUtility {

    @AuraEnabled
    public static cfsuite1__CFSuiteSettings__c getCFSuiteSettings(){
        //return cfsuite1__CFSuiteSettings__c.getOrgDefaults();
        return cfsuite1__CFSuiteSettings__c.getInstance(userinfo.getProfileId());
    }
}