/**
 * Controller class for Lightining component - ProgressIndicator
 * Class provides methods that returns list of steps to invloved in navigation process.
*/
public class ProgressIndicatorController {

    
    /**
     * Returns list of step based on the data settings name parameter.
	*/
       
    @AuraEnabled
    public static List<Step> getStepList(String recordName){
        
        List<Step> stepList;
		String data;
        
        if ('SetupDirectDebit'.equalsIgnoreCase(recordName)) {
       		 data = 'Details;Payment;Complete';
        }
        if ('RefundPayment'.equalsIgnoreCase(recordName) ) {
            data = 'Request;Details;Complete';
        }
        if ('RequestPaymentPlan'.equalsIgnoreCase(recordName)) {
            data = 'Details;Review;Complete';
        }
        if ('RequestPaymentPlanDD'.equalsIgnoreCase(recordName)) {
            //data = 'Request;Details;Payment;Review;Complete';
            data = 'Request;Details;Review;Complete';
        }
        
        if ('RequestDetail'.equalsIgnoreCase(recordName) ) {
            data = 'Assigned;In Progress;Complete';
        }
        if(data != null ){
            stepList = buildSteps(data);
        }        
     	return stepList;
    }
    
    /**
     * Convert String of List of step.
	*/
    private static List<Step> buildSteps(String navigationSteps){
        
        List<Step> stepList = new List<Step>();
        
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
    public class Step{
        
        @AuraEnabled
        public String label{set;get;}
        @AuraEnabled
        public String value{set;get;}
        @AuraEnabled
        public Integer stepNo{set;get;}
        
        /**
         * Constructor to buid step class instance.
		*/
        public Step(String label, String value, Integer stepNo){
            this.label = label;
            this.value = value;
            this.stepNo = stepNo;
        }
    }
}