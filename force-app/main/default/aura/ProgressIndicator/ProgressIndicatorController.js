({
    doInit: function(component, event, helper) {
        console.log('hi iam progress indicator');
        helper.setRecordName(component, event);
        helper.getStepsForRecordName(component, event);
    },
    navigateToStep: function(component, event, helper) {

        var navigateTo = event.target.getAttribute('data-id');
        component.set('v.currentStep', navigateTo);

    },
    /**
     * Method gets invoked as 
     */
    currentStepChanged: function(component, event, helper) {
        var currentStep = event.getParam('value');
        var stepList = component.get('v.stepList');
        var currentStepLabel = stepList[component.get('v.currentStepNumber') - 1];
        if (currentStepLabel) {
            currentStepLabel = currentStepLabel.label;
        }
        if (currentStep == 'Complete') {
            component.set('v.isDestination', true);
        }

        stepList.forEach(function(step) {

            if (step.value == currentStep) {
                if (currentStepLabel != 'Complete') {
                    var currentStepNumber = step.stepNo;
                    component.set('v.currentStepNumber', currentStepNumber);

                    var updateEvent = component.getEvent('ProgressIndicatorStepClicked');
                    updateEvent.setParams({ 'selectedStep': currentStepNumber });
                    updateEvent.fire();
                }

                return;
            }
        });
    }
})