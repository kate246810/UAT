({
	getUserData : function(component) {
        var actionUserData = component.get("c.getUserData");
        actionUserData.setCallback(this, function(response) {
            var state = response.getState();
            if (state === "SUCCESS") {
                var data = response.getReturnValue();
                
                component.set("v.name", data.firstName);
                
            }
            else {
                var errors = response.getError();
                                console.log("getUserData failed: " + errors);

            }
        });
        $A.enqueueAction(actionUserData);
    }
})