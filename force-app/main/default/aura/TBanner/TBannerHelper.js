({
    handleURLChange: function(component, event, helper) {
        
        var faIcon = component.get("v.faIcon");
        var patt = new RegExp("<i class=(?:'|\")(?:fa).+ (?:f.+)(?:'|\")></i>");
        var isValid = patt.test(faIcon);

        if (!isValid) {
            component.set("v.faIcon", null);
        }

        var currentURL = window.location.href;
        if (currentURL.includes("request-submit")) {
            component.set("v.title", "Report or request a service");
        
        }  else if (currentURL.includes("profile")) {
            component.set("v.title", "My Account");
        
        } else if (currentURL.endsWith("my-requests")) {
            component.set("v.title", "My Requests");
       
        } else if (currentURL.endsWith("my-questions")) {
            component.set("v.title", "My Questions");
        
        } else if (currentURL.endsWith("councillor-requests")) {
            component.set("v.title", "Ask a Question");
      
        
        } else if (currentURL.includes("case-details")) {
            component.set("v.title", "Request Details");
    
        }
        else if (currentURL.includes("newsletter-preferences")) {
            component.set("v.title", "Newsletter Preferences");
    
        }
        
        
    }
})