({
    doInit : function(component, event, helper) {
        /*var boxList = [
            { boxOrder : component.get("v.Box1Order"), boxTitle : component.get("v.Box1Title"), boxLink: component.get("v.Box1Link"), 
             boxIcon: component.get("v.Box1Icon"), boxColor: component.get("v.Box1Color"), boxHoverText: component.get("v.Box1HoverText") },
            { boxOrder : component.get("v.Box2Order"), boxTitle : component.get("v.Box2Title"), boxLink: component.get("v.Box2Link"), 
             boxIcon: component.get("v.Box2Icon"), boxColor: component.get("v.Box2Color"), boxHoverText: component.get("v.Box2HoverText") },
            { boxOrder : component.get("v.Box3Order"), boxTitle : component.get("v.Box3Title"), boxLink: component.get("v.Box3Link"), 
             boxIcon: component.get("v.Box3Icon"), boxColor: component.get("v.Box3Color"), boxHoverText: component.get("v.Box3HoverText") },
            { boxOrder : component.get("v.Box4Order"), boxTitle : component.get("v.Box4Title"), boxLink: component.get("v.Box4Link"), 
             boxIcon: component.get("v.Box4Icon"), boxColor: component.get("v.Box4Color"), boxHoverText: component.get("v.Box4HoverText") },
            { boxOrder : component.get("v.Box5Order"), boxTitle : component.get("v.Box5Title"), boxLink: component.get("v.Box5Link"), 
             boxIcon: component.get("v.Box5Icon"), boxColor: component.get("v.Box5Color"), boxHoverText: component.get("v.Box5HoverText") },
            { boxOrder : component.get("v.Box6Order"), boxTitle : component.get("v.Box6Title"), boxLink: component.get("v.Box6Link"), 
             boxIcon: component.get("v.Box6Icon"), boxColor: component.get("v.Box6Color"), boxHoverText: component.get("v.Box6HoverText") },
            { boxOrder : component.get("v.Box7Order"), boxTitle : component.get("v.Box7Title"), boxLink: component.get("v.Box7Link"), 
             boxIcon: component.get("v.Box7Icon"), boxColor: component.get("v.Box7Color"), boxHoverText: component.get("v.Box7HoverText") },
            { boxOrder : component.get("v.Box8Order"), boxTitle : component.get("v.Box8Title"), boxLink: component.get("v.Box8Link"), 
             boxIcon: component.get("v.Box8Icon"), boxColor: component.get("v.Box8Color"), boxHoverText: component.get("v.Box8HoverText") },
            { boxOrder : component.get("v.Box9Order"), boxTitle : component.get("v.Box9Title"), boxLink: component.get("v.Box9Link"), 
             boxIcon: component.get("v.Box9Icon"), boxColor: component.get("v.Box9Color"), boxHoverText: component.get("v.Box9HoverText") },
            { boxOrder : component.get("v.Box10Order"), boxTitle : component.get("v.Box10Title"), boxLink: component.get("v.Box10Link"), 
             boxIcon: component.get("v.Box10Icon"), boxColor: component.get("v.Box10Color"), boxHoverText: component.get("v.Box10HoverText") },
            { boxOrder : component.get("v.Box11Order"), boxTitle : component.get("v.Box11Title"), boxLink: component.get("v.Box11Link"), 
             boxIcon: component.get("v.Box11Icon"), boxColor: component.get("v.Box11Color"), boxHoverText: component.get("v.Box11HoverText") },
            { boxOrder : component.get("v.Box12Order"), boxTitle : component.get("v.Box12Title"), boxLink: component.get("v.Box12Link"), 
             boxIcon: component.get("v.Box12Icon"), boxColor: component.get("v.Box12Color"), boxHoverText: component.get("v.Box12HoverText") }
            
        ];*/
        var boxList = [
            { boxOrder : component.get("v.Box1Order"), boxTitle : component.get("v.Box1Title"), boxLink: component.get("v.Box1Link"), 
             boxHoverText: component.get("v.Box1HoverText") },
            { boxOrder : component.get("v.Box2Order"), boxTitle : component.get("v.Box2Title"), boxLink: component.get("v.Box2Link"), 
             boxHoverText: component.get("v.Box2HoverText") },
            { boxOrder : component.get("v.Box3Order"), boxTitle : component.get("v.Box3Title"), boxLink: component.get("v.Box3Link"), 
             boxHoverText: component.get("v.Box3HoverText") },
            { boxOrder : component.get("v.Box4Order"), boxTitle : component.get("v.Box4Title"), boxLink: component.get("v.Box4Link"), 
             boxHoverText: component.get("v.Box4HoverText") },
            { boxOrder : component.get("v.Box5Order"), boxTitle : component.get("v.Box5Title"), boxLink: component.get("v.Box5Link"), 
             boxHoverText: component.get("v.Box5HoverText") },
            { boxOrder : component.get("v.Box6Order"), boxTitle : component.get("v.Box6Title"), boxLink: component.get("v.Box6Link"), 
             boxHoverText: component.get("v.Box6HoverText") },
            { boxOrder : component.get("v.Box7Order"), boxTitle : component.get("v.Box7Title"), boxLink: component.get("v.Box7Link"), 
             boxHoverText: component.get("v.Box7HoverText") },
            { boxOrder : component.get("v.Box8Order"), boxTitle : component.get("v.Box8Title"), boxLink: component.get("v.Box8Link"), 
             boxHoverText: component.get("v.Box8HoverText") },
            { boxOrder : component.get("v.Box9Order"), boxTitle : component.get("v.Box9Title"), boxLink: component.get("v.Box9Link"), 
             boxHoverText: component.get("v.Box9HoverText") },
            { boxOrder : component.get("v.Box10Order"), boxTitle : component.get("v.Box10Title"), boxLink: component.get("v.Box10Link"), 
             boxHoverText: component.get("v.Box10HoverText") },
            { boxOrder : component.get("v.Box11Order"), boxTitle : component.get("v.Box11Title"), boxLink: component.get("v.Box11Link"), 
             boxHoverText: component.get("v.Box11HoverText") },
            { boxOrder : component.get("v.Box12Order"), boxTitle : component.get("v.Box12Title"), boxLink: component.get("v.Box12Link"), 
             boxHoverText: component.get("v.Box12HoverText") }
            
        ];
        /*boxList = boxList.sort(function(a, b){return a.boxOrder - b.boxOrder});
        //console.log('Number of Tiles: '+ boxList.length);
        
        var visibleLines = component.get("v.displayLines");
        var boxPerLine = 4;
        var tile = component.get("v.numberoftiles");
        if(tile == '3'){
            boxPerLine = 3;
        }
        else{
            boxPerLine = 4;
        }
        var visibleBoxList = boxList.slice(0, visibleLines * boxPerLine);
        var hiddenBoxList = boxList.slice(visibleLines * boxPerLine);
        
        if(hiddenBoxList && hiddenBoxList.length > 0) {
            var haveTitles = hiddenBoxList.filter(function(b) {
                return b.boxTitle;
            });
            
            component.set("v.displayMoreButtons", haveTitles.length > 0);
        }*/
        component.set("v.visibleBoxList", boxList);
        //component.set("v.hiddenBoxList", hiddenBoxList);
        
        // Below tile variable is responsible for showing up to 3 - 4 tiles boxes
        /*if(tile == "3"){
            tile = "3";
            component.set("v.numberoftiles", tile);
        }
        else if(tile == "4"){
            tile = "4";
            component.set("v.numberoftiles", tile);
        }*/
        /*var customSettings = component.get("c.getCFSuiteSettings");  
        customSettings.setCallback(this, function(response) {
            var state = response.getState();
            if (state === "SUCCESS") {
                var data1 = response.getReturnValue();
                component.set('v.TitleText', data1.cfsuite1__Show_More_Topics_Title__c );
                
            }
                    
        });
        $A.enqueueAction(customSettings);*/
    },
    
	/*showOtherReportTopics : function(component, event, helper) {
        var more = component.find("more-topics").getElement();
        // show hidden topics
        more.classList.remove('slds-hide');
        
        // hide button
        var buttonContainer = component.find("btn-show-more").getElement();
        buttonContainer.classList.add('slds-hide');
	},
    
    hideOtherReportTopics : function(component, event, helper) {
        var more = component.find("more-topics").getElement();
        // hide hidden topics
        more.classList.add('slds-hide');
        
        // show button
        var buttonContainer = component.find("btn-show-more").getElement();
        buttonContainer.classList.remove('slds-hide');
	}*/
})