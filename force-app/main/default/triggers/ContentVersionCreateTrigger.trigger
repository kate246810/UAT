trigger ContentVersionCreateTrigger on ContentVersion (before insert, after insert) {
    switch on Trigger.operationType {
        when BEFORE_INSERT {
            System.debug('Content Version Before Insert');
            for (ContentVersion cv: Trigger.new) {
                if(!String.isBlank(cv.FirstPublishLocationId))
                {
                    List<Case> caseObj = [SELECT Id, RecordType.DeveloperName FROM Case WHERE Id = :cv.FirstPublishLocationId AND RecordType.DeveloperName = 'Field_Services' LIMIT 1];
                    if(caseObj.size() > 0) {
                        cv.SalesforceConfirmSyncStatus__c = 'Pending Sync';
                    }
                }
            }
        }
        when AFTER_INSERT {
            System.debug('Content Version After Insert');
            Map<String, String> params = new Map<String, String>();
            
            for (ContentVersion cv: Trigger.new) {
                if(!String.isBlank(cv.FirstPublishLocationId))
                {
                   List<Case> caseObj = [SELECT Id, RecordType.DeveloperName
                                    FROM Case
                                    WHERE Id = :cv.FirstPublishLocationId
                                    AND RecordType.DeveloperName = 'Field_Services'
                                    LIMIT 1];
                    if(caseObj.size() > 0) {
                        System.debug('Adding contentVersionId: '+cv.Id);
                        params.put('Input_Content_version_IDs', cv.Id);                      
                    }
                }
            }
            System.debug('params: ' + params);
            //Flow.Interview.RequestSalesforce2ConfirmFileSync fileUploadFlow = new Flow.Interview.RequestSalesforce2ConfirmFileSync(params);
            //fileUploadFlow.start();
            if(!TEST.isRunningTest()){
                Flow.Interview curInterview =  Flow.Interview.createInterview('', 'RequestSalesforce2ConfirmFileSync', params);
                curInterview.start();
            }
            
            
            
        }
        when BEFORE_UPDATE {
            System.debug('Content Version Before Update');
        }
        when AFTER_UPDATE {
            System.debug('Content Version After Update');
        }
        when else {
            System.debug('Content Version Something went wrong');
        }
    }
    
    
}