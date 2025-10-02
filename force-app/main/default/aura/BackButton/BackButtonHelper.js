({    handleURLChange: function(component, event, helper){
    var flowButtonLabel = component.get("v.buttonLabel");
   
    if (flowButtonLabel && !$A.util.isUndefinedOrNull(flowButtonLabel)) {
        component.set("v.buttonLabel", flowButtonLabel);
    }
    setTimeout(function(){
        var currentURL = window.location.href;
        
        if (currentURL.includes("councillor-dashboard")) {
            component.set("v.pageTitle", "Councillor Dashboard");
            component.set("v.showPageTitle", true);
        }
        if (currentURL.includes("total-requests-by-requestor-type")){
            component.set("v.pageTitle", "Total Requests By Requestor Type"); 
            component.set("v.showPageTitle", true);   
         
            
        }
        if (currentURL.includes("all-overdue-cases")){
            component.set("v.pageTitle", "All Overdue Cases"); 
            component.set("v.showPageTitle", true);
        }
        if (currentURL.includes("all-on-hold-cases")){
            component.set("v.pageTitle", "All On Hold Cases"); 
            component.set("v.showPageTitle", true); 
        }
        if (currentURL.includes("total-requests-by-created-date")){      
            component.set("v.pageTitle", "Total Requests By Created Date"); 
            component.set("v.showPageTitle", true);
        }
        if (currentURL.includes("assess-and-assign-sla")){       
            component.set("v.pageTitle", "Assess and Assign SLA"); 
            component.set("v.showPageTitle", true);
        }
        if (currentURL.includes("work-performed-sla")){        
            component.set("v.pageTitle", "Work Performed SLA"); 
            component.set("v.showPageTitle", true); 
        }
        if (currentURL.includes("total-requests-by-category-type")){        
            component.set("v.pageTitle", "Total Requests By Category Type"); 
            component.set("v.showPageTitle", true); 
        }
        if (currentURL.includes("total-requests-by-suburb")){       
            component.set("v.pageTitle", "Total Requests By Suburb"); 
            component.set("v.showPageTitle", true); 
        }
        if (currentURL.includes("all-in-progress-cases")){       
            component.set("v.pageTitle", "All In Progress Cases"); 
            component.set("v.showPageTitle", true);
        }
    }, 2000);
}
 })