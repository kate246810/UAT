({
    initHiddenCategoryFields: function(component, event) {

        var action = component.get('c.getHiddenCaseCategories')

        action.setCallback(this, function(res) {

            var state = res.getState()

            if (state === 'SUCCESS') {
                var categoryList = res.getReturnValue();

                var currentCaseCategory = component.get('v.caseRecord').cfsuite1__cfReq_Category__c;
                var isHidden = false

                categoryList.forEach(function(cat) {

                    if (currentCaseCategory === cat) {
                        isHidden = true
                        return;
                    }
                })
                component.set('v.isAddressAndLocationFieldHidden', isHidden)


            } else if (state === "ERROR") {
                var errors = res.getError();
                if (errors) {
                    if (errors[0] && errors[0].message) {
                        console.log("Error message: " +
                            errors[0].message);
                    }
                } else {
                    console.log("Unknown error");
                }
            }
        })
        $A.enqueueAction(action);
    },

    loadCaseInformation: function(component, data) {
        let helper = this;
        console.log('loadCaseInformation');
        if (data.caseRecord.cfsuite1__cfReq_Category__c.toLowerCase() === "finance - update personal details") {
            data.caseRecord.cfsuite1__cfReq_Category__c = "Update Personal Details";
        } else if (data.caseRecord.cfsuite1__cfReq_Category__c.toLowerCase() === "rates - reverse payment (source)") {
            data.caseRecord.cfsuite1__cfReq_Category__c = "Reverse Payment (Source)";
            component.set("v.caseType", "rates");
        } else if (data.caseRecord.cfsuite1__cfReq_Category__c.toLowerCase() === "rates - reverse payment (bank)") {
            data.caseRecord.cfsuite1__cfReq_Category__c = "Reverse Payment (Bank)";
            component.set("v.caseType", "rates");
        } else if (data.caseRecord.cfsuite1__cfReq_Category__c.toLowerCase() === "rates - refund credit balance") {
            data.caseRecord.cfsuite1__cfReq_Category__c = "Refund Credit Balance";
            component.set("v.caseType", "rates");
        } else if (data.caseRecord.cfsuite1__cfReq_Category__c.toLowerCase() === "rates - transfer payment") {
            data.caseRecord.cfsuite1__cfReq_Category__c = "Payment Transfer";
            component.set("v.caseType", "rates");
        } else if (data.caseRecord.cfsuite1__cfReq_Category__c.toLowerCase() === "rates - payment plan") {
            data.caseRecord.cfsuite1__cfReq_Category__c = "Payment Plan";
            component.set("v.caseType", "rates");
        } else if (data.caseRecord.cfsuite1__cfReq_Category__c.toLowerCase() === "rates - extension request") {
            data.caseRecord.cfsuite1__cfReq_Category__c = "Extension Request";
            component.set("v.caseType", "rates");
        } else {
            component.set("v.caseType", "request");
        }
        if (data.caseRecord.cfsuite1__cfReq_Category__c.toLowerCase() === "reverse payment (source)" ||
            data.caseRecord.cfsuite1__cfReq_Category__c.toLowerCase() === "reverse payment (bank)" ||
            data.caseRecord.cfsuite1__cfReq_Category__c.toLowerCase() === "refund credit balance" ||
            data.caseRecord.cfsuite1__cfReq_Category__c.toLowerCase() === "payment plan" ||
            data.caseRecord.cfsuite1__cfReq_Category__c.toLowerCase() === "extension request") {}
        helper.loadCaseStatus(component, data);
    },
    retrieveCustomSettings: function(component, event) {
        var customSettings = component.get("c.getCFSuiteSettings");
        customSettings.setCallback(this, function(response) {
            var state = response.getState();
            if (state === "SUCCESS") {
                var data1 = response.getReturnValue();
                component.set('v.customSettings', data1);
            }
        })
        $A.enqueueAction(customSettings);
    },

    loadCaseStatus: function(component, data) {
        var inProgressStatus = component.get("v.inProgressStatus");
        var completeStatus = component.get("v.completeStatus");
        var assignedStatus = component.get("v.assignedStatus");
        console.log('0000000000' + inProgressStatus);
        console.log('999999999' + completeStatus);
        console.log('888888888' + assignedStatus);
        console.log('77777777777:' + data.caseRecord.Status.toLowerCase());

        if (data.caseRecord.RecordType.Name == 'Driveway Application') {
            console.log('DR_IF_0000000: ');
            if (assignedStatus.includes(data.caseRecord.Status.toLowerCase())) {
                console.log('DR_IF_1111111: ');
                component.set("v.currentStepNumber", 1);
                component.set("v.replaceFrom", "Assigned");
                component.set("v.replaceTo", data.caseRecord.Status);
                console.log('DR11111: ');

            } else if (inProgressStatus.includes(data.caseRecord.Status.toLowerCase())) {
                console.log('DR_ElseIF_333333: ');
                component.set("v.currentStepNumber", 2);
                component.set("v.replaceFrom", "In Progress");
                component.set("v.replaceTo", data.caseRecord.Status);
                console.log('DR22222: ');

            } else if (completeStatus.includes(data.caseRecord.Status.toLowerCase())) {
                console.log('DR_ElseIF_444444: ');
                component.set("v.currentStepNumber", 3);
                component.set("v.replaceFrom", "Complete");
                component.set("v.replaceTo", data.caseRecord.Status);
                console.log('DR33333: ');
            }
        } else if (assignedStatus.includes(data.caseRecord.Status.toLowerCase())) {
            component.set("v.currentStepNumber", 1);
            console.log('1111111111');
        } else if (inProgressStatus.includes(data.caseRecord.Status.toLowerCase())) {
            component.set("v.currentStepNumber", 2);
            if (data.caseRecord.Status.toLowerCase() == "on hold") {
                component.set("v.replaceFrom", "In Progress");
                component.set("v.replaceTo", data.caseRecord.Status);
                console.log('2222222222');
            }
        } else if (completeStatus.includes(data.caseRecord.Status.toLowerCase())) {
            component.set("v.currentStepNumber", 3);
            component.set("v.replaceFrom", "Complete");
            component.set("v.replaceTo", data.caseRecord.Status);
            console.log('3333333333');
        } else {
            component.set("v.currentStepNumber", 1);
            console.log('444444444444');
        }
        component.set("v.caseRecord", data);
    },
    /* 
    loadCaseStatusforDriveway : function(component,data) {
       var inProgressStatusDR = component.get("v.inProgressStatusDR");
        var completeStatusDR = component.get("v.completeStatusDR");
        var assignedStatusDR = component.get("v.assignedStatusDR");
        console.log('AAAAAA-1: '+inProgressStatusDR);
        console.log('AAAAAA-2: '+completeStatusDR);
        console.log('AAAAAA-3: '+assignedStatusDR);
        console.log('AAAAAA-4: '+data.caseRecord.Status.toLowerCase());
        if(assignedStatusDR.includes(data.caseRecord.Status.toLowerCase())) {
            component.set("v.currentStepNumberDR", 1 );
            console.log('AAAAAA-5: ');
        } else if(inProgressStatusDR.includes(data.caseRecord.Status.toLowerCase())) { 
              component.set("v.currentStepNumberDR", 2);
            if (data.caseRecord.Status.toLowerCase() == "on hold") {
                component.set("v.replaceFromDR", "In Progress");
                component.set("v.replaceToDR", data.caseRecord.Status);
                console.log('AAAAAA-6: ');
             }
        } else if(completeStatusDR.includes(data.caseRecord.Status.toLowerCase())) { 
               component.set("v.currentStepNumberDR", 3);
               component.set("v.replaceFromDR", "Complete");
               component.set("v.replaceToDR", data.caseRecord.Status);
            console.log('AAAAAA-7: ');
        } else {
            component.set("v.currentStepNumberDR", 1 );
            console.log('AAAAAA-8: ');
        }
        component.set("v.caseRecord", data );
    },
    
    
    getCaseStatusforDriveway : function(component,label) {
       var action = component.get("c.getCustomLabelforDriveway");
        action.setParams({
            label : label
        });
        action.setCallback(this, function(response) {
            var state = response.getState();
            if(state == 'SUCCESS') {
                var status = response.getReturnValue();
            
                if (label == 'Assigned_Status'){
                   component.set("v.assignedStatusDR", status);
                } else if (label == 'In_Progress_Status'){
                   component.set("v.inProgressStatusDR", status);
                } else if (label == 'Complete_Status'){
                   component.set("v.completeStatusDR", status);
                }
                console.log("Labels: " + status);
            } else {
                var error = response.getError();
            }
        });
        $A.enqueueAction(action); 
    }, */

    getCustomLabel: function(component, label) {
        var action = component.get("c.getCustomLabel");
        action.setParams({
            label: label
        });
        action.setCallback(this, function(response) {
            var state = response.getState();
            if (state == 'SUCCESS') {
                var status = response.getReturnValue();

                if (label == 'Assigned_Status') {
                    component.set("v.assignedStatus", status);
                } else if (label == 'In_Progress_Status') {
                    component.set("v.inProgressStatus", status);
                } else if (label == 'Complete_Status') {
                    component.set("v.completeStatus", status);
                }
            } else {
                var error = response.getError();
            }
        });
        $A.enqueueAction(action);
    },
    chartHelper: function(component, event, helper) {
       
        setTimeout(() => {
            var mapStatusMap = component.get("v.caseHistory");
            console.log('setup data: '+JSON.stringify(mapStatusMap));
            $A.getCallback(function() {
            console.debug('checkthevalue');
            //alert('chart alert');
            // Set the caseStatusNames array with the keys from the mapStatusMap object
            var caseStatusNames = Object.keys(mapStatusMap);
            
            console.debug('caseStatusNames: '+caseStatusNames);
            
            // Set the xyValues array with the values from the mapStatusMap object
            var xyValues = [];
            var maxStatusDays = 0;
            for (var i = 0; i < caseStatusNames.length; i++) {
            var statusName = caseStatusNames[i];
            var statusDays = mapStatusMap[statusName];
                xyValues.push({ y: i, x: statusDays });
            if (statusDays > maxStatusDays) {
                maxStatusDays = statusDays;
            }
        }
        console.log('check the value in the list'+xyValues);
        var caseHistoryRecords = [
        // ... your case history records here ...
        ];

        new Chart("myChart", {
            type: "horizontalBar", // Use horizontal bar chart type
            data: {
                labels: caseStatusNames, // Use case status names as labels
                datasets: [{
                    backgroundColor: ["#fae869", "#78edce", "#579ee6", "#5ac1a4", "#294589", "red"],//backgroundColor: "rgb(0,0,255)",
                    data: xyValues.map(item => item.x)
                }]
            },
            options: {
                legend: { display: false },
                scales: {
                    xAxes: [{
                        ticks: {
                            min: 0,
                            max: 30,
                            stepSize: 5
                        }
                    }],
                    yAxes: [{
                        ticks: {
                            callback: function(value, index) {
                                return caseStatusNames[index];
                            }
                        }
                    }],
                }
            }
        });
    })();
	}, 1000);
}

})