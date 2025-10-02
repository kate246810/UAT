/**
 * Controller class for Lightining component - Eservice_
 * Class provides methods that returns list of steps to invloved in navigation process.
*/

public without sharing class CFSuiteStaticPathController {
    
    /**
     * Returns list of step based on the data settings name parameter.
	*/
       
    @AuraEnabled
    public static List<Step> getStepList(String stepsInfo){
        system.debug('***stepsInfo***'+stepsInfo);
        List<Step> stepList;
      //  String stepsString = 'Request;Details;Payment;Complete';
        
        stepList = buildSteps(stepsInfo);        
     	return stepList;
    }
        
         /**
     * Returns list of step based on the data settings name parameter.
	*/
       
    @AuraEnabled
    public static List<Step> getLocationStepList(){
        
        List<Step> stepList;
        String stepsString = 'Request;Location;Details;Complete';
        
        stepList = buildSteps(stepsString);        
     	return stepList;
    }
        
         /**
     * Returns list of step based on the data settings name parameter.
	*/
       
    @AuraEnabled
    public static string getReqFlowName(string flowId){
        
        String flowName = [SELECT cfsuite1__CFSuite_Request_Flow__c, Id, Name,cfsuite1__Parent_Question__r.name FROM cfsuite1__Data_Settings__c where cfsuite1__CFSuite_Request_Flow__c=:flowId].cfsuite1__Parent_Question__r.name;
              
     	return flowName;
    }
    
    /**
     * Convert String of List of step.
	*/
    private static List<Step> buildSteps(String navigationSteps){
        
        List<Step> stepList = new List<Step>();
        system.debug('navigationSteps****'+navigationSteps);
        List<String> extractedNavigationSteps = navigationSteps.split(';');
        
        integer stepNo = 1;
        
        for(String step: extractedNavigationSteps){
            stepList.add(new Step(step, step, stepNo));
            stepno++;
        }
        return stepList;
    }
    
    /**
     * Wrapper class to hold information about steps 
     * As it wraps step with label, name and its sort order number.
	*/
    public class Step {
        
        @AuraEnabled
        public String label{set;get;}
        @AuraEnabled
        public String value{set;get;}
        @AuraEnabled
        public Integer stepNo{set;get;}
      /*  @AuraEnabled
        public Integer totalStep{set;get;}*/
       
        /**
         * Constructor to buid step class instance.
		*/
        public Step(String label, String value, Integer stepNo){
            this.label = label;
            this.value = value;
            this.stepNo = stepNo;
            //this.totalStep = totalStep;
        }
    }
}