({
    doInit : function(component, event, helper) {
		component.set('v.isQuestionsPage', window.location.href.includes('my-questions'));
        component.set('v.isSharedQuestionsPage', window.location.href.includes('shared-questions'));
	},
    goHome : function(component, event, helper) {
		console.log("You clicked: " + event.getSource().get("v.label"));
        window.location.href = '/';
        //https://mycouncil.maitland.nsw.gov.au/s/
	},
    gotoMyQuestions : function (component, event, helper) {
        console.log("You clicked: " + event.getSource().get("v.label"));
        window.location.href='/s/my-questions';
        //https://mycouncil.maitland.nsw.gov.au/s/my-questions
    },
    goAskQuestions : function(component, event, helper) {
		console.log("You clicked: " + event.getSource().get("v.label"));
        window.location.href = '/s/councillor-requests';
        //https://mycouncil.maitland.nsw.gov.au/s/councillor-requests
	},
    goSharedQuestions : function (component, event, helper) {
        console.log("You clicked: " + event.getSource().get("v.label"));
        window.location.href='/s/shared-questions';
        //https://mycouncil.maitland.nsw.gov.au/s/shared-questions
    }
})