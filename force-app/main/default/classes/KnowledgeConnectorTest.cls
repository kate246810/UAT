/**
 * @description       : 
 * @author            : Hugh Wheeler
 * @group             : 
 * @last modified on  : 09-16-2021
 * @last modified by  : Hugh Wheeler
**/
@isTest
public class KnowledgeConnectorTest {
 
    @isTest static void KnowledgeConnectorTest_Schedule() {
        Knowledge__kav knowledgekavObj = new Knowledge__kav (
        Title = 'test value', 
        Summary = 'Test Value', 
        Article_Content__c = 'Test Value', 
        //Procedure_Audience__c = 'Test Value', 
        //Procedure_Purpose__c = 'Test Value', 
        //Procedure_Steps__c = 'Test Value', 
        //Procedure_Warnings__c = 'Test Value', 
        //Question__c = 'Test Value', 
        UrlName = 'testvalue'
        );
        insert knowledgekavObj;
        // Seconds Minutes Hours Day_of_month Month Day_of_week optional_year
        String CRON_EXP = '0 6 * * * ?';
        
        Test.startTest();
        
        String jobId = System.schedule('Update articlesFound', CRON_EXP, new KnowledgeConnector());
        CronTrigger ct = [SELECT Id, CronExpression, TimesTriggered, NextFireTime FROM CronTrigger WHERE id = :jobId];
        System.assertEquals(CRON_EXP, ct.CronExpression);
        System.assertEquals(0, ct.TimesTriggered);
        
        
        
        Test.stopTest();
 
    }

}