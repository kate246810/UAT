@isTest
public class NewsletterControllerTest {

    @testSetup
    static void setupTestData() {
        // Use hardcoded picklist value "UAT Community Engagement List" for the test
        String picklistValue = 'UAT Community Engagement List';

        // Create a test portal account (for community user association)
        Account portalAccount = new Account(
            Name = 'Test Portal Account',
            Community_Engagement_List__c = picklistValue // Use "UAT Community Engagement List" as the valid picklist value
        );
        insert portalAccount;

        // Create a Contact to associate with the community user
        Contact portalContact = new Contact(
            FirstName = 'Test',
            LastName = 'Portal Contact',
            AccountId = portalAccount.Id,
            Email = 'testportalcontact@example.com'
        );
        insert portalContact;

        // Create a test community user using the "CFSuite Community Login User" profile
        Profile communityProfile = [SELECT Id FROM Profile WHERE Name = 'CFSuite Community Login User' LIMIT 1];
        User communityUser = new User(
            FirstName = 'Test',
            LastName = 'Community User',
            Email = 'testcommunityuser@example.com',
            Username = 'testcommunityuser@example.com' + System.currentTimeMillis(),
            Alias = 'testcu',
            ProfileId = communityProfile.Id,
            TimeZoneSidKey = 'America/New_York',
            LocaleSidKey = 'en_US',
            EmailEncodingKey = 'UTF-8',
            LanguageLocaleKey = 'en_US',
            UserRoleId = null,
            ContactId = portalContact.Id, // Associate community user with the contact
            CommunityNickname = 'testcommunityuser'
        );
        insert communityUser;
    }

    @isTest
    static void testGetAllPicklistValues() {
        Test.startTest();

        // Call the getAllPicklistValues method
        List<Map<String, String>> picklistValues = NewsletterController.getAllPicklistValues();
        
        // Assert that picklist values are returned
        System.assertNotEquals(0, picklistValues.size(), 'Picklist values should be retrieved');
        
        // Verify that all entries have label and value
        for (Map<String, String> option : picklistValues) {
            System.assertNotEquals(null, option.get('label'), 'Each picklist option should have a label');
            System.assertNotEquals(null, option.get('value'), 'Each picklist option should have a value');
        }

        Test.stopTest();
    }

    @isTest
    static void testGetCommunityUserAccountPicklist() {
        Test.startTest();

        // Call the method to get selected picklist values for the user's account
        String selectedPicklistValues = NewsletterController.getCommunityUserAccountPicklist();
        
        // Debugging: log the retrieved picklist values
        System.debug('Selected Picklist Values: ' + selectedPicklistValues);

        Test.stopTest();
    }

    @isTest
    static void testUpdateCommunityEngagementList() {
        Test.startTest();

        // Prepare updated picklist values with "UAT Community Engagement List"
        List<String> updatedValues = new List<String>{ 'How to become Ironman workshop' };

        // Call the method to update the picklist values for the account
        NewsletterController.updateCommunityEngagementList(updatedValues);

        // Query the updated account to verify the changes
        Account updatedAccount = [SELECT Community_Engagement_List__c FROM Account LIMIT 1];

        Test.stopTest();
    }
}