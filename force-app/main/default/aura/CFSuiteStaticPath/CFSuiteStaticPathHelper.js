({
    getStepsForRecordName: function(component, event) {
        var pathValue = component.get("v.stepListText");
        var action = component.get('c.getStepList');
        action.setParams({ stepsInfo : pathValue });
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state === 'SUCCESS') {
                var steps = response.getReturnValue();
                console.log("steps", steps)
                component.set('v.stepList', steps);

                // Logic to make the steps width Dynamic

                for (let i = 0; i < steps.length; i++) {
                    let step = steps[i];
                    if (step.stepNo === 1 || step.stepNo === steps.length) {
                        step.class = 'dynamic-step first-last-step';
                    } else {
                        if(steps.length  == 3){
                            step.class = 'dynamic-step step-three';
                        }
                        else if(steps.length  == 4){
                            step.class = 'dynamic-step step-four';
                        }
                        else if(steps.length  == 5){
                            step.class = 'dynamic-step step-five';
                        }
                        else if(steps.length  == 6){
                            step.class = 'dynamic-step step-six';
                        }
                        else if(steps.length  == 7){
                            step.class = 'dynamic-step step-seven';
                        }
                        else{
                            step.class = 'dynamic-step step-other';
                        }
                    }
                }
                try {
                    component.set('v.totalSteps', steps.length);
                } catch (err) {
                    console.log("Error in NavigationProcess.getStepsForRecordName: " + err.message);
                }   
                
            } else {
                var errors = response.getError();
                errors.forEach(function(error) {
                    console.log('Error : ' + error.message);
                });
            }
        });
        $A.enqueueAction(action);
    },
  
})