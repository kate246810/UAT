({
    init: function(component, event, helper) {
        helper.handleURLChange(component, event, helper);
    },
    
    handleNavigation: function(component, event, helper) {
        var pageReference = component.get("v.pageReference");
        window.location.href = pageReference;
    }
    
})