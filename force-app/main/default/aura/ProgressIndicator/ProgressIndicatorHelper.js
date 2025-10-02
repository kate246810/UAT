({
    getStepsForRecordName : function(component, event) {
        
        var action = component.get('c.getStepList');
        action.setParams({'recordName': component.get('v.recordName')});
        
        action.setCallback(this, function(response) {
            var state = response.getState();
            
            if(state === 'SUCCESS'){
                component.set('v.stepList', response.getReturnValue());
                if(response.getReturnValue()){
                component.set('v.totalSteps', response.getReturnValue().length)
                }
                var steps = response.getReturnValue();
            }else{
                var errors = response.getError();
                errors.forEach(function(error) {
                    console.log('Error : '+error.message);
                })
            }
        });
        $A.enqueueAction(action);		                         
    },
    setRecordName: function(component, event){
        var decUrl = decodeURIComponent(window.location.search.substring(1));
        
        var urlParameters = decUrl.split('&');
                
        for(var i=0;i<urlParameters.length;i++){
        
            
            var parameters = urlParameters[i].split('=')
            
            var parameterName = parameters[0];
            var paramaeterValue  = parameters[1];
            
            if(parameterName === 'id'){	
                component.set('v.recordName', paramaeterValue);
            } 
        }
    }
})