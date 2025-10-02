({
	doInit : function(component, event, helper) {
        var currentUrl = window.location.href;
        if (currentUrl.includes("polaris-centre-services-application")) {
            component.set("v.pageTitle", "Polaris Centre Services Application");
        }  else if(currentUrl.includes("polaris-interest")){
            component.set("v.pageTitle", "Polaris business consultation");

        }

		var isPhone = $A.get("$Browser.isPhone");
        var isTablet = $A.get("$Browser.isTablet");
        var isAndroid = $A.get("$Browser.isAndroid");
        component.set("v.isMobile", isPhone || isTablet || isAndroid);
	}
})