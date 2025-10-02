({
    doInit: function(component, event, helper) {
        console.log('I am in it');
        helper.getCustomLabel(component, 'Assigned_Status');
        helper.getCustomLabel(component, 'In_Progress_Status');
        helper.getCustomLabel(component, 'Complete_Status');
        helper.retrieveCustomSettings(component, event);
        /*  helper.getCaseStatusforDriveway(component,'Assigned_Status');
          helper.getCaseStatusforDriveway(component,'In_Progress_Status');
          helper.getCaseStatusforDriveway(component,'Complete_Status'); */
        console.log('I am in it1');
        var action = component.get("c.getCaseDetails");
        console.log('I am in it2');
        action.setParams({ recordId: component.get("v.recordId") });
        console.log('I am in it3');
        action.setCallback(this, function(response) {
            console.log('I am in it4');
            var state = response.getState();
            console.log(state);
            if (state === "SUCCESS") {
                var data = response.getReturnValue();
                console.log('abdul changes: '+JSON.stringify(data));
                
                //set chart data
                component.set("v.caseHistory",data.caseStatusMap);
                component.set("v.totalDays",data.totalDays);
                // call helper
                 helper.chartHelper(component, event, helper);
                component.set('v.ipName', data.ipName);
                console.log('data.ipName***'+data.ipName);
                component.set('v.ipFirstLastName', data.ipFirstLastName);
                component.set('v.ipMobile', data.ipMobile);
                component.set('v.ipEmail', data.ipEmail);
                
                component.set('v.isGuestUser', data.isGuestUser);
                console.log('***********0000000');

                if (data.isPrivate === true) {
                    if (data.caseRecord.Status.toLowerCase() === "assess and assign") {
                        data.caseRecord.Status = "Assessing";
                    }
                    console.log('***********2222222');
                    helper.loadCaseInformation(component, data);

                } else if (data.isPublic === true) {
                    if (data.caseRecord.Status.toLowerCase() === "assess and assign") {
                        data.caseRecord.Status = "Assessing";
                    }
                    component.set("v.caseType", "request");
                    helper.loadCaseStatus(component, data);
                    // helper.loadCaseStatusforDriveway(component,data);
                    console.log('***********3333333333');
                } else if (data.showRestrictedDetails === true) {
                    if (data.caseRecord.Status.toLowerCase() === "assess and assign") {
                        data.caseRecord.Status = "Assessing";
                        console.log('***********444444444');
                    }
                    component.set("v.caseType", "request");
                    helper.loadCaseStatus(component, data);
                    // helper.loadCaseStatusforDriveway(component,data);
                    component.set('v.isAddressAndLocationFieldHidden', true)
                } else {
                    component.set("v.notAuthorizedView", true);
                }
            } else {
                var errors = response.getError();
                
                console.log("Error message in init: " + 
                            errors[0].message);
            }
        });

        $A.enqueueAction(action);
        console.log('***********5555555');

    },

    handleBackCouncillorClick: function(component, event, helper) {

        if (component.get("v.isGuestUser")) {
            document.location.href = "/";
        } else {
            // var reqURL = component.get("v.customSettings").cfsuite1__My_Requests_URL__c;
            document.location.href = "/s/my-questions";
        }
    },
    handleBackClick: function(component, event, helper) {
        

        if (component.get("v.isGuestUser")) {
            document.location.href = "/";
        } else {
            var reqURL = component.get("v.customSettings").cfsuite1__My_Requests_URL__c;
            document.location.href = reqURL;
        }
    },
    setup: function(component, event, helper) {
        //alert('hi');
    }
    

    /* gotoURL:function(component,event,helper){
         var evt = $A.get("e.force:navigateToComponent");      
         evt.setParams({
             componentDef:"c:PayNowButton"
         });
         
         evt.fire();
     } */

})