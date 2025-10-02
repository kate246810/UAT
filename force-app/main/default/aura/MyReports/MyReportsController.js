({
       init: function(component, event, helper) {

    },
    
    handleReportClick: function(component, event, helper) {
        // Show the modal popup
        component.set("v.showModal", true);
                   let frameElement = component.find("myReportIframe").getElement();
        let doc = frameElement.contentDocument;
        
        // Add CSS to disable anchor tags
        let style = doc.createElement("style");
        style.textContent = 'a.truncation.enabledLink{ pointer-events: none !important; cursor: default; text-decoration: none; color: inherit; }';
        doc.head.appendChild(style);
    },

    closeModal: function(component, event, helper) {
        // Hide the modal popup
        component.set("v.showModal", false);
    }
})