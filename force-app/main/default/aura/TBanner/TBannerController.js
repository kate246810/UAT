({
    handleOnInitEvent: function (component, event, helper) {
        console.log('I am in TBanner1');
        
        // Create a new MutationObserver instance
        const observer = new MutationObserver(function(mutationsList) {
            mutationsList.forEach(function(mutation) {
                if (mutation.type === 'attributes' && mutation.attributeName === 'class') {
                    // The class attribute of the body has changed
                    // Perform your desired actions here
                    console.log('Body class has changed!');
                    helper.handleURLChange(component, event, helper);
                }
            });
        });
        
        // Select the target element you want to observe (in this case, the entire body)
        const targetElement = document.body;
        
        // Configure the MutationObserver to observe changes to the class attribute of the target element
        const observerConfig = {
            attributes: true,         // Observe attribute changes
            attributeFilter: ['class'], // Only observe changes to the 'class' attribute
        };
        
        // Start observing the target element with the specified configuration
        observer.observe(targetElement, observerConfig);
        
        // Call handleURLChange for any initial changes in the body class
        helper.handleURLChange(component, event, helper);
    }
})