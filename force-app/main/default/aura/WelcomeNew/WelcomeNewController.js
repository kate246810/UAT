({
    onInit : function(component, event, helper) {
        var boxList = [
            { boxOrder : component.get("v.Box1Order"), boxTitle : component.get("v.Box1Title"), boxLink: component.get("v.Box1Link"), 
             boxIcon: component.get("v.Box1Icon"), boxColor: component.get("v.Box1Color") },
            { boxOrder : component.get("v.Box2Order"), boxTitle : component.get("v.Box2Title"), boxLink: component.get("v.Box2Link"), 
             boxIcon: component.get("v.Box2Icon"), boxColor: component.get("v.Box2Color") },
            { boxOrder : component.get("v.Box3Order"), boxTitle : component.get("v.Box3Title"), boxLink: component.get("v.Box3Link"), 
             boxIcon: component.get("v.Box3Icon"), boxColor: component.get("v.Box3Color") },
            { boxOrder : component.get("v.Box4Order"), boxTitle : component.get("v.Box4Title"), boxLink: component.get("v.Box4Link"), 
             boxIcon: component.get("v.Box4Icon"), boxColor: component.get("v.Box4Color") },
            { boxOrder : component.get("v.Box5Order"), boxTitle : component.get("v.Box5Title"), boxLink: component.get("v.Box5Link"), 
             boxIcon: component.get("v.Box5Icon"), boxColor: component.get("v.Box5Color") },
            { boxOrder : component.get("v.Box6Order"), boxTitle : component.get("v.Box6Title"), boxLink: component.get("v.Box6Link"), 
             boxIcon: component.get("v.Box6Icon"), boxColor: component.get("v.Box6Color") },
             { boxOrder : component.get("v.Box7Order"), boxTitle : component.get("v.Box7Title"), boxLink: component.get("v.Box7Link"), 
             boxIcon: component.get("v.Box7Icon"), boxColor: component.get("v.Box7Color") },
             { boxOrder : component.get("v.Box8Order"), boxTitle : component.get("v.Box8Title"), boxLink: component.get("v.Box8Link"), 
             boxIcon: component.get("v.Box8Icon"), boxColor: component.get("v.Box8Color") },
             { boxOrder : component.get("v.Box9Order"), boxTitle : component.get("v.Box9Title"), boxLink: component.get("v.Box9Link"), 
             boxIcon: component.get("v.Box9Icon"), boxColor: component.get("v.Box9Color") }
        ];
        
        boxList = boxList.sort(function(a, b){return a.boxOrder - b.boxOrder});
        helper.getUserData(component);
        component.set("v.visibleBoxList", boxList);
    }
})