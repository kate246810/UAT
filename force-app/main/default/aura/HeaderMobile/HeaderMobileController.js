({
    doInit: function (component, event, helper) {
        const userAgent = window.navigator.userAgent.toLowerCase();
        const isBrowser = userAgent.includes('salesforce');
        component.set("v.isBrowser", isBrowser);
    },
    hideshowMenu : function(cmp, evt, helper){
        var element = document.getElementById("openMenu");
         var buttonId = document.getElementById("buttonId");
        if (element) {
            if (element.style.display === "none") {
                element.style.display = "block";
                buttonId.classList.add("active");
                //helper.helperMethod("openMenu",4000);
            } else {
                element.style.display = "none";
                buttonId.classList.remove("active");
            }
        }

        /*$(".js-hamburger").toggleClass("active")
    	$(".header__menu-wrapper").slideToggle(4000);*/
	},
    
    openHomePage : function(component, event, helper) {
        //window.location += '';
        window.location = '/s/';
    },
    
    openMyAccount : function(component, event, helper) {
        //window.location += '';
        window.location = '/s/redirect-to-profile';
    },
    openAppWelcome : function(component, event, helper) {
        //window.location += '';
        window.location = '/s/app-welcome';
    }
    
})