({
    helperMethod : function(elementId, duration) {
        
        var element = document.getElementById(elementId);
        if (!element) {
            return; // Element not found
        }
        
        var currentHeight = element.clientHeight;
        var targetHeight = element.scrollHeight;
        
        if (currentHeight === 0) {
            element.style.height = targetHeight + 'px';
        } else {
            element.style.height = '0px';
        }
        
        element.style.transition = 'height ' + duration + 'ms ease-in-out';
        
        
    }
})