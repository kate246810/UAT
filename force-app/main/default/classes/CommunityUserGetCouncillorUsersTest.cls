@isTest
public class CommunityUserGetCouncillorUsersTest {
    
    @isTest
    static void testGetCouncillorUsersByProfile() {
        Profile testProfile = [SELECT Id FROM Profile WHERE Name = 'CFSuite Community Login Plus User' LIMIT 1];
                
        // String existingUserId = '0058s000006egTJ';
        
        System.runAs(new User(Id=UserInfo.getUserId())) {
            // Call the getCouncillorUsers method with 'byProfile' search type
            List<User> users = CommunityUserGetCouncillorUsers.getCouncillorUsers('byProfile', 'CFSuite Community Login Plus User', null);
            
            // Debug statements to inspect the data
            System.debug('Number of users returned: ' + users.size());
            System.debug('Users: ' + users);
        }
    }
    
    @isTest
    static void testGetCouncillorUsersByList() {
        // String existingUserId = '0058s000006egTJ';
        
        System.runAs(new User(Id=UserInfo.getUserId())) {
            // Call the getCouncillorUsers method with 'byList' search type
            Set<Id> userIds = new Set<Id>{UserInfo.getUserId()};
                List<User> users = CommunityUserGetCouncillorUsers.getCouncillorUsers('byList', null, userIds);
            
            System.assertEquals(1, users.size());
            System.assertEquals(UserInfo.getUserId(), users[0].Id);
        }
    }
}