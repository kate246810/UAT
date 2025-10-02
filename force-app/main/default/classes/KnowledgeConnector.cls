/**
 * @description       : 
 * @author            : Hugh Wheeler
 * @group             : 
 * @last modified on  : 09-21-2022
 * @last modified by  : ChangeMeIn@UserSettingsUnder.SFDoc
 * Modifications Log 
 * Ver   Date         Author         Modification
 * 1.0   21-05-2021   Hugh Wheeler   Initial Version
**/
global with sharing class KnowledgeConnector implements Schedulable {    
    global void execute(SchedulableContext ctx) {                
        List<Knowledge__kav> articlesFound = new List<Knowledge__kav>();        
        Datetime currentTime = Datetime.now();
        Datetime lastRunTime = currentTime.addSeconds((5*60) * -1);
        articlesFound=  [select Id, ArticleNumber, Create_CFSuite_Article__c, Create_a_Case__c, Article_Content__c, UrlName, LastPublishedDate, OwnerId,  
                         PublishStatus,  Summary, Title,Tag__c, Priority__c, VersionNumber, Case_Category__c, Request_Reason__c, Request_Sub_Reason__c
                         from Knowledge__kav 
                         where SystemModstamp > :lastRunTime AND PublishStatus = 'Online'];
        if(articlesFound.size() > 0)
        {
            updateAndCreateArticles(articlesFound);
        }
    }
    public static void updateAndCreateArticles(List<Knowledge__kav> articles){
            List<cfsuite1__CFSuite_Article__c> upsArticles = new List<cfsuite1__CFSuite_Article__c>();
        List<String> articleNumbers = new List<String>();
        Map<String,Id> articleMap = new Map<String,Id>();
        for(Knowledge__kav kno :articles )
        {
            articleNumbers.add(kno.ArticleNumber);
        }
        for(cfsuite1__CFSuite_Article__c cfa : [Select Id, Name from cfsuite1__CFSuite_Article__c where Name in : articleNumbers])
        {
            articleMap.put(cfa.name, cfa.Id);
        }
        for(Knowledge__kav kno :articles )
        {
            if(kno.Create_CFSuite_Article__c)
            {
                cfsuite1__CFSuite_Article__c CFSuiteArticle = new cfsuite1__CFSuite_Article__c();
                if(articleMap.keyset().contains(kno.ArticleNumber))
                {
                    CFSuiteArticle.Id = articleMap.get(kno.ArticleNumber);
                }
                CFSuiteArticle.Name = kno.ArticleNumber;
                CFSuiteArticle.cfsuite1__KnowledgeArticleId__c = kno.Id;
                if(kno.LastPublishedDate != null)
                {
                    CFSuiteArticle.cfsuite1__Last_Published_Date__c = kno.LastPublishedDate.date();
                }
                CFSuiteArticle.OwnerId = kno.OwnerId;
                CFSuiteArticle.cfsuite1__PublishStatus__c = kno.PublishStatus;
                CFSuiteArticle.cfsuite1__Article_Content__c = kno.Article_Content__c;
                CFSuiteArticle.cfsuite1__Title__c = kno.Title;
                CFSuiteArticle.cfsuite1__Tag__c = kno.Tag__c;
                CFSuiteArticle.cfsuite1__Priority__c = kno.Priority__c;
                CFSuiteArticle.cfsuite1__VersionNumber__c = kno.VersionNumber;
                CFSuiteArticle.cfsuite1__Case_Category__c = kno.Case_Category__c;
                CFSuiteArticle.cfsuite1__Request_Reason__c = kno.Request_Reason__c;
                CFSuiteArticle.cfsuite1__Request_Subreason__c = kno.Request_Sub_Reason__c;
                if(kno.Summary != null && kno.Summary.length() > 255)
                {
                    CFSuiteArticle.cfsuite1__Summary__c = kno.Summary.left(255);
                }
                else 
                {
                    CFSuiteArticle.cfsuite1__Summary__c = kno.Summary;
                }
                upsArticles.add(CFSuiteArticle);
            }
        }
        if(upsArticles.size() > 0)
        {
            //upsert upsArticles cfsuite1__KnowledgeArticleId__c;
            upsert upsArticles;
        }
    }
}