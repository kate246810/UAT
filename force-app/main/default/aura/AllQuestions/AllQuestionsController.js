({
    doInit : function(component, event, helper) {
        
        setTimeout(function() {
            component.set("v.showModal", true);
        }, 1000);
        var currentURL = window.location.href;
        if (currentURL.includes("shared-questions")) {
            component.set("v.page", "shared-questions");
          //  component.set("v.bgimageUrl", "/path/to/request-submit-image.jpg");
        } else if (currentURL.includes("my-questions")) {
            component.set("v.page", "my-questions");
          //  component.set("v.bgimageUrl", "/path/to/profile-image.jpg");
        }

       
        helper.setColumnDefinations(component, event);
        helper.getPickListValues(component, event);
        helper.fetchData(component, event);
        helper.fetchAllQuestions(component, event);
        //helper.fetchUserQuestions(component, event);
        helper.fetchgetUsers(component, event);
        helper.getCurrentUserAcc(component, event);
        var customSettings = component.get("c.getCFSuiteSettings");  
        customSettings.setCallback(this, function(response) {
            var state = response.getState();
            if (state === "SUCCESS") {
                var data1 = response.getReturnValue();
                component.set('v.customSettings', data1);
                //;
                //var TBanner = component.find("TBanner");
                //var result = TBanner.handleOnInitEvent();
                //;
            }
            else
            {
            	console.log('Case Category Init - Error Getting Custom Settings ***');
            }
                    
        });
        $A.enqueueAction(customSettings);
        
	},
    
    changeSelect: function (component, event, helper) {
        //Press button to change the selected option
        component.find("usrname").get("value");
    },
    
    handleChange: function (component, event, helper) {
        //Do something with the change handler
        //console.log(event.getParam('value'));
        if(component.get("v.status") != '' && (component.get("v.status1") == 'Open' || component.get("v.status1") == 'Closed')){
            helper.fetchQuestionsByStatus(component, event);
        }else{
            helper.fetchSelectedUserQuestions(component, event);
        }
        //helper.fetchSelectedUserQuestions(component, event);

    },
    handleChange1: function (component, event, helper) {
        //Do something with the change handler
        component.set("v.status1", event.getParam('value'));
        //console.log("Status: "+ component.get("v.status1"));
        if(component.get("v.status1") == 'Open' || component.get("v.status1") == 'Closed'){
            helper.fetchQuestionsByStatus(component, event);
        }

    },
    
    updateColumnSorting: function(component, event, helper){
        setTimeout(function() {
            
            // for custom table
            var fieldName = event.target.dataset.col;
            var sortDirection = component.get("v.sortedBy") !== fieldName ? 
                "asc" : component.get("v.sortedDirection") === "asc" ? 
                "desc" : "asc";
                      
            component.set("v.sortedBy", fieldName);
            component.set("v.sortedDirection", sortDirection);
            helper.sortData(component, fieldName, sortDirection);
            
           
        }, 0);
    },
    handleAttributeChange : function (component, event, helper) {
       // Get the selected values from the Lightning Select components
       var selectedDepartments = component.get("v.selectedDepartment");
       var selectedDateRanges = component.get("v.selectedDateRange");
       var selectedStatusValues = component.get("v.selectedStatusValue");
       var showFilter = !!selectedDepartments || !!selectedDateRanges || !!selectedStatusValues;

       // Set the showFilter attribute based on the condition
       component.set("v.showRestFilter", showFilter);
    },
    
    filterSelect: function (component, event, helper) {
        if (helper.isMobile()) {
            helper.closeModal(component, "filtersModalBox");
        }
        // Get the selected values from the Lightning Select components
        //var selectedDepartments = component.get("v.selectedDepartment");
        var selectedDateRanges = component.get("v.selectedDateRange");
        //var selectedStatusValues = component.get("v.selectedStatusValue");
        
        if(selectedDateRanges != ''){
            var action = component.get("c.getDates");
            action.setParams({
                dateRange: selectedDateRanges

            });
            action.setCallback(this, function(response) {
                var state = response.getState();
                // console.log('state****' + state);
                if (state === "SUCCESS") {
                    var result = response.getReturnValue();
                 //alert('Start Date ' + result.startDate + ' End Date ' + result.endDate);
                    component.set("v.startDueDate", result.startDate);
                    component.set("v.endDueDate", result.endDate);
                } else {

                    console.log('Date not found fot ' + selectedVal);

                }
            });
            $A.enqueueAction(action);
            setTimeout(function() {
                helper.filterCases(component, event, helper);
                }, 1000);
        }else{
            component.set("v.startDueDate", null);
            component.set("v.endDueDate", null);
            helper.filterCases(component, event, helper);
        }

        Aftab
    },

    resetFilters: function(component, event, helper) {
        // Reset the selected filter values to their default or empty values
        component.set("v.showRestFilter", false);
        component.set("v.selectedDepartment", ""); 
        component.set("v.selectedDateRange", "");
        component.set("v.selectedStatusValue", "");
        component.set("v.startDueDate", null);
        component.set("v.endDueDate", null);
        helper.filterCases(component, event, helper);
        
    },

    openFilters: function (component, event, helper) {
        
        if (helper.isMobile()) {
            // helper.hideNavBars();
            
            helper.openModal(component, "filtersModalBox");
        }
    },
    onCloseFiltersModal: function (component, event, helper) {
        if (helper.isMobile()) {
            // helper.displayNavBars();
            helper.closeModal(component, "filtersModalBox");
            
        }
    },
    toggleSection: function (component, event, helper) {
        var sectionAuraId = event.target.getAttribute("data-auraId");

        //getting Aura Ids
        var DepartmentAuraId = component.find('Department_mobile').getElement();
        var DateId = component.find('Date_mobile').getElement();
        var LocationId = component.find('Status_mobile').getElement();
        // var FacilityId = component.find('Facility_mobile').getElement();

        component.set("v.filterToApply", 0);

        if (sectionAuraId == 'Department_mobile') {
            var StatusState = DepartmentAuraId.getAttribute('class').search('slds-is-close');
            if (StatusState == -1) {
                DepartmentAuraId.setAttribute('class', 'slds-section slds-is-close');
            } else {
                DepartmentAuraId.setAttribute('class', 'slds-section slds-is-open');
            }

            // close other
            DateId.setAttribute('class', 'slds-section slds-is-close');
            LocationId.setAttribute('class', 'slds-section slds-is-close');
            // FacilityId.setAttribute('class', 'slds-section slds-is-close');
        }
        else if (sectionAuraId == 'Date_mobile') {
            component.set("v.filterToApply", 1);
            var GuestState = DateId.getAttribute('class').search('slds-is-close');
            if (GuestState == -1) {
                DateId.setAttribute('class', 'slds-section slds-is-close');
            } else {
                DateId.setAttribute('class', 'slds-section slds-is-open');
            }

            // close other
            DepartmentAuraId.setAttribute('class', 'slds-section slds-is-close');
            LocationId.setAttribute('class', 'slds-section slds-is-close');
            // FacilityId.setAttribute('class', 'slds-section slds-is-close');
        }
        else if (sectionAuraId == 'Status_mobile') {
            component.set("v.filterToApply", 2);
            var LocationState = LocationId.getAttribute('class').search('slds-is-close');
            if (LocationState == -1) {
                LocationId.setAttribute('class', 'slds-section slds-is-close');
            } else {
                LocationId.setAttribute('class', 'slds-section slds-is-open');
            }

            // close other
            DepartmentAuraId.setAttribute('class', 'slds-section slds-is-close');
            DateId.setAttribute('class', 'slds-section slds-is-close');
            // FacilityId.setAttribute('class', 'slds-section slds-is-close');
        }
    },
    next: function (component, event, helper) {
        var page = component.get("v.page");
        var currentPage = component.get("v.currentPage");
        var pageSize = component.get("v.pageSize");
        currentPage++;
        if(currentPage <= pageSize){
            component.set("v.currentPage", currentPage);
        }
        var oppList;
        if(page == 'my-questions'){
            oppList = component.get("v.caseList");
        }else{
            oppList = component.get("v.caseListShared");
        }
        var end = component.get("v.end");
        var start = component.get("v.start");
        var paginationList = [];
        var counter = 0;
        for (var i = end + 1; i < end + pageSize + 1; i++) {
            if (oppList.length > end) {
                paginationList.push(oppList[i]);
                counter++;
            }
        }
        start = start + counter;
        end = end + counter;
        component.set("v.start", start);
        component.set("v.end", end);
        var filteredArray = paginationList.filter(function(item) {
            return item != null;
        });
        if(page == 'my-questions'){
            component.set('v.paginationList', filteredArray);
        }else{
            component.set('v.paginationListShared', filteredArray);
        }
        
    },

    previous: function (component, event, helper) {
        var page = component.get("v.page");
        var currentPage = component.get("v.currentPage");
        currentPage--;
        component.set("v.currentPage", currentPage);
        var oppList;
        if(page == 'my-questions'){
            oppList = component.get("v.caseList");
        }else{
            oppList = component.get("v.caseListShared");
        }
        var end = component.get("v.end");
        var start = component.get("v.start");
        var pageSize = component.get("v.pageSize");
        var paginationList = [];
        var counter = 0;
        for (var i = start - pageSize; i < start; i++) {
            if (i > -1) {
                paginationList.push(oppList[i]);
                counter++;
            } else {
                start++;
            }
        }
        start = start - counter;
        end = end - counter;
        component.set("v.start", start);
        component.set("v.end", end);
        var filteredArray = paginationList.filter(function(item) {
            return item != null;
        });
        if(page == 'my-questions'){
            component.set('v.paginationList', filteredArray);
        }else{
            component.set('v.paginationListShared', filteredArray);
        }
    }
    
    
})