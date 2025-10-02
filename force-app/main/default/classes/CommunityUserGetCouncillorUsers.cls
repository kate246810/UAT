/**
 * @description       : 
 * @author            : Hugh Wheeler
 * @group             : 
 * @last modified on  : 03-18-2022
 * @last modified by  : Hugh Wheeler
**/
public without sharing class CommunityUserGetCouncillorUsers {
    
        public static List<User> getCouncillorUsers(String searchType, String profileName, Set<Id> userIds){
        List<User> users = new List<User>();
        if(searchType == 'byProfile')
        {
            users = [SELECT Id, Contact.Account.Name, Contact.AccountId, ContactId FROM User WHERE Profile.Name = :profileName ORDER BY Contact.Name ASC];
        }
        else if (searchType == 'byList')
        {
            users = [SELECT Id, Contact.Name, Contact.AccountId FROM User WHERE Id IN :userIds WITH SECURITY_ENFORCED ORDER BY Contact.Name ASC];
        }
        return users;
    }
}