public with sharing class NewsletterController {

/**
 ** Get all active picklist values from the Community_Engagement_List__c field 
 ** on the Account object to display both selected and unselected options.
 **/
 

@AuraEnabled(cacheable=true)
public static List<Map<String, String>> getAllPicklistValues() {
    List<Map<String, String>> options = new List<Map<String, String>>();
    
    try {
        // Fetch the describe result for the Account object
        Schema.DescribeSObjectResult objSchema = Account.sObjectType.getDescribe();
        System.debug('DescribeSObjectResult: ' + objSchema);
        
        // Get the map of fields for the Account object
        Map<String, Schema.SObjectField> fieldMap = objSchema.fields.getMap();
        System.debug('Field Map: ' + fieldMap);
        
        // Get the describe result for the Community_Engagement_List__c field
        Schema.SObjectField field = fieldMap.get('Community_Engagement_List__c');
        System.debug('Field: ' + field);
        
        if (field != null) {
            List<Schema.PicklistEntry> picklistEntries = field.getDescribe().getPicklistValues();
            System.debug('Picklist Entries: ' + picklistEntries);
            
            // Add only active picklist values to the list
            for (Schema.PicklistEntry entry : picklistEntries) {
                if (entry.isActive()) {
                    Map<String, String> option = new Map<String, String>();
                    option.put('label', entry.getLabel());
                    option.put('value', entry.getValue());
                    options.add(option);
                }
            }
            System.debug('Retrieved all picklist values: ' + options);
        } else {
            System.debug('Field Community_Engagement_List__c is null');
        }
    } catch (Exception e) {
        System.debug('Error retrieving picklist values: ' + e.getMessage());
    }
    
    return options;
}
    /**
     ** Get the community engagement picklist values
     ** for the logged-in user's associated account.
     **/
    @AuraEnabled(cacheable=true)
    public static String getCommunityUserAccountPicklist() {
        // Retrieve the account ID associated with the logged-in user
        Id accountId = getUserAccountId();
        if (accountId == null) {
            System.debug('No account associated with the user or user not found.');
            return null;
        }

        // Query the account based on the account ID
        Account acc = [SELECT Id, Community_Engagement_List__c FROM Account WHERE Id = :accountId LIMIT 1];
        System.debug('Retrieved Community_Engagement_List__c: ' + acc.Community_Engagement_List__c);
        return acc.Community_Engagement_List__c;
    }

    /**
     ** Update the community engagement list
     ** for the logged-in user's associated account.
     **/
    @AuraEnabled
    public static void updateCommunityEngagementList(List<String> selectedValues) {
        // Retrieve the account ID associated with the logged-in user
        Id accountId = getUserAccountId();
        if (accountId == null) {
            System.debug('No account associated with the user or user not found.');
            return;
        }

        // Query the account based on the account ID
        Account acc = [SELECT Id, Community_Engagement_List__c FROM Account WHERE Id = :accountId LIMIT 1];
        System.debug('Current Community_Engagement_List__c before update: ' + acc.Community_Engagement_List__c);
        
        // Update the Community_Engagement_List__c field
        acc.Community_Engagement_List__c = String.join(selectedValues, ';');
        update acc;
        System.debug('Updated Community_Engagement_List__c: ' + acc.Community_Engagement_List__c);
    }

    /**
     ** Helper method to retrieve the AccountId associated with the logged-in user.
     ** Query to find the logged-in user and their associated account
     **/
    private static Id getUserAccountId() {
        // Query to find the logged-in user and their associated account
        List<User> users = [SELECT AccountId FROM User WHERE Id = :UserInfo.getUserId() LIMIT 1];
        
        // Check if the user has an associated account
        if (!users.isEmpty() && users[0].AccountId != null) {
            System.debug('AccountId found for the user: ' + users[0].AccountId);
            return users[0].AccountId;
        }

        System.debug('No AccountId found for the user.');
        return null;
    }
}