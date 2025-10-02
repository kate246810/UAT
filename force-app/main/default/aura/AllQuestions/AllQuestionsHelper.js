({
    setColumnDefinations : function(component, event) {
        var columns = [
            {label: 'Case #', fieldName: 'link', type: 'url', sortable:true, initialWidth: 120, typeAttributes: {label: { fieldName: 'caseNumber', type: 'text' }, target: '_self'}},
            {label: 'Request Type', fieldName: 'category', type: 'text', initialWidth: 180, sortable: true},
            {label: 'Question', fieldName: 'question', type: 'text', sortable: false},
            {label: 'Date Lodged', fieldName: 'lodgedDate', type: 'text', initialWidth: 130, sortable: true},
            {label: 'Status', fieldName: 'status', type: 'text', initialWidth: 150, sortable: true},
        ];
        component.set('v.columns', columns)
    },
      getCurrentUserAcc : function(component, event) {

        var action = component.get('c.getCurrentUserAccountID');
            action.setCallback(this, function(response){
            
            var state = response.getState();
            //console.log('state:'+state);
            if(state=='SUCCESS'){
                var result = response.getReturnValue();
                component.set('v.CurrentUserAccount', result)
                
            }else{
                var errors = response.getError();
                console.log("Error message in getCurrentUserAcc(): " +errors[0].message);       
            }
        })
        $A.enqueueAction(action); 
       },
    getPickListValues : function(component, event) {
          
        var action = component.get('c.getPickListValues')
        
        action.setCallback(this, function(response){
            
            var state = response.getState();
            //console.log('state:'+state);
            if(state=='SUCCESS'){
                var result = response.getReturnValue();
                console.log('Department values: '+JSON.stringify(result));
                component.set('v.department', result.departmentValue);
            
                component.set('v.filterStatus', result.CouncillorStatusValue);
                component.set("v.dateRange", [
                    "Current Week",
                    "Past Week",
                    "Current Month",
                    "Past Month"
                ]);
                
            }else{
                var errors = response.getError();
                console.log("Error message in getPickListValues(): " +errors[0].message);       
            }
        })
        $A.enqueueAction(action);  
    },
    fetchData: function(component, event){
        var customSettings = component.get("c.getCFSuiteSettings");  
        customSettings.setCallback(this, function(response) {
            var state = response.getState();
            if (state === "SUCCESS") {
                var data1 = response.getReturnValue();
                component.set('v.closedStatus',data1.cfsuite1__Closed_Case_Status__c);
            
                var action = component.get('c.getMyQuestions')
        
                action.setCallback(this, function(response){
                    
                    var state = response.getState();
                    //console.log('state:'+state);
                    if(state=='SUCCESS'){
                        var receivedData = response.getReturnValue();
                        var pageSize = component.get("v.pageSize");
                        component.set("v.totalSize", receivedData.length);
                        component.set("v.start", 0);
                        component.set("v.end", pageSize - 1);
                        var requests = [];
                        var closedRequests = [];
                        var closedStatusValues = component.get('v.closedStatus');
                
                        receivedData.forEach(function(data){
                            var finalRes = '';
                            if(data.cfsuite1__Response__c != null && data.cfsuite1__Response__c != ''){
                                if(data.cfsuite1__Response__c.length > 50){
                                    var subRes = data.cfsuite1__Response__c.substring(0,50);
                                    finalRes = subRes + '...';
                                }else{
                                    finalRes = data.cfsuite1__Response__c;
                                }
                            }
                            var finalQues = '';
                            if(data.cfsuite1__Question__c != null && data.cfsuite1__Question__c != ''){
                                if(data.cfsuite1__Question__c.length > 180){
                                    var subQues = data.cfsuite1__Question__c.substring(0,180);
                                    finalQues = '"' + subQues + '..."';
                                }else{
                                    finalQues =  '"' + data.cfsuite1__Question__c + '"';
                                }
                                
                            }
                            var request = {
                                id: data.Id,
                                caseNumber: data.CaseNumber,
                                category: data.cfsuite1__cfReq_Category__c,
                                // status: data.Status.toLowerCase() === "assess and assign" ? "Assessing" : data.Status,
                                status: data.Status.toLowerCase() === "assess and assign" ? "Assessing" : (data.Status === "Closed" ? "Answered" : (data.Status === "Response in Progress" ? "Pending" : data.Status)),
                                address: data.cfsuite1__Request_location__c,
                                lodgedDate: data.cfsuite1__Lodged_Date__c,
                                question: finalQues,
                                response: finalRes, 
                                link: '/'+data.Id,
                                sla:data.cfsuite1__Due_Date__c,
                                department: data.cfsuite1__cfReq_Request_Reason__c
                            }
                            var currentUser = $A.get("$SObjectType.CurrentUser.Id");
                            requests.push(request);
                            //console.log('Current Logged-In User: '+ currentUser);
                            // if(closedStatusValues.toLowerCase().replaceAll(/[\u00A0\n\r]/g, " ").includes(data.Status.toLowerCase().replace(/[\u00A0\n\r]/g, " ")))
                            // {
                            //     console.log('in closed');
                            //     closedRequests.push(request);
                            // }
                            // else
                            // {
                            //     requests.push(request);
                            // }
                            
                        })
                        closedRequests.sort(function(a, b){return new Date(b.caseNumber) - new Date(a.caseNumber)});
                        requests.sort(function(a, b){return new Date(b.caseNumber) - new Date(a.caseNumber)});
                        
                        component.set('v.requests', requests);
                        
                        component.set('v.caseList', requests);
                        var paginationList = [];
                        for (var i = 0; i < pageSize; i++) {
                            paginationList.push(requests[i]);
                        }
                        console.log('paginationList: '+paginationList.length);
                        component.set('v.paginationList', paginationList);

                        component.set('v.Lstrequests', requests);
                        //component.set('v.requestsClosed', closedRequests);
                        
                    }else{
                        
                    }
                })
                $A.enqueueAction(action);  
            
            
            
            
            }
                    
        });
        $A.enqueueAction(customSettings);   

        
    },
        
    fetchAllQuestions: function(component, event){
        
        var action = component.get('c.getAllQuestions')
        
        action.setCallback(this, function(response){
            
            var state = response.getState();
            //console.log('state:'+state);
            if(state=='SUCCESS'){
                
                var receivedData = response.getReturnValue();
                var pageSize = component.get("v.pageSize");
                component.set("v.totalSize", receivedData.length);
                component.set("v.start", 0);
                component.set("v.end", pageSize - 1);
                var requests = [];
        
                receivedData.forEach(function(data){
                    var finalRes = '';
                    if(data.cfsuite1__Response__c != null && data.cfsuite1__Response__c != ''){
                        if(data.cfsuite1__Response__c.length > 50){
                            var subRes = data.cfsuite1__Response__c.substring(0,50);
                            finalRes = subRes + '...';
                        }else{
                            finalRes = data.cfsuite1__Response__c;
                        }
                    }
                    var finalQues = '';
                    if (data.cfsuite1__Question__c != null && data.cfsuite1__Question__c != '') {
                        // Remove newline characters and replace with spaces
                        var cleanedQuestion = data.cfsuite1__Question__c.replace(/\r?\n/g, ' ');
                        var lenCheck = '"' + cleanedQuestion + '..."';
                        if (lenCheck.length > 97) {
                            var subQues = cleanedQuestion.substring(0,87);
                            finalQues = '"' + subQues + '..."';
                        } else {
                            finalQues = '"' + cleanedQuestion + '"';
                        }
                    }

                    var custName = "";
                    try{ 
                        if(data.Account.Name != undefined){
                            custName = data.Account.Name;
                        } 
                    } catch (e){ 
                    }
                    var request = {
                        id: data.Id,
                        caseNumber: data.CaseNumber,
                        category: custName,
                        status: data.Status.toLowerCase() === "assess and assign" ? "Assessing" : (data.Status === "Closed" ? "Answered" : (data.Status === "Response in Progress" ? "Pending" : data.Status)),
                        address: data.cfsuite1__Request_location__c,
                        lodgedDate: data.cfsuite1__Lodged_Date__c,
                        question: finalQues,
                        response: finalRes, 
                        sla:data.cfsuite1__Due_Date__c,
                        department: data.cfsuite1__cfReq_Request_Reason__c,
                        accountId: data.AccountId,
                        link: '/'+data.Id
                    }
                    
                    requests.push(request);
                    component.set("v.selectedUserName", "View All");
                })
                
                requests.sort(function(a, b){return new Date(b.caseNumber) - new Date(a.caseNumber)});
                component.set('v.allRequests', requests);
                component.set('v.caseListShared', requests);
                var paginationList = [];
                for (var i = 0; i < pageSize; i++) {
                    paginationList.push(requests[i]);
                }
                console.log('paginationList: '+paginationList.length);
                component.set('v.paginationListShared', paginationList);

            }else{
                
            }
        })
        $A.enqueueAction(action);  
    },    
    sortData: function (cmp, fieldName, sortDirection) {
        var requests = cmp.get("v.allRequests");
        var reverse = sortDirection !== 'asc';

        requests = Object.assign([],
                                 requests.sort(this.sortBy(fieldName, reverse ? -1 : 1))
                                );
        requests = Object.assign([],
                                 requests.sort(this.sortBy(fieldName, reverse ? -1 : 1))
                                );
        cmp.set("v.allRequests", requests);
    },
    sortBy: function (field, reverse, primer) {
        var key = primer
            ? function(x) { return primer(x[field]) }
            : function(x) { return x[field] };

        return function (a, b) {
            var A = key(a);
            var B = key(b);
            return reverse * ((A > B) - (B > A));
        };
    },
        
    // Dropdown Filter Users, according to the Profile
    fetchgetUsers: function(component, event){
        var action = component.get('c.getUsers')
        
        action.setCallback(this, function(response){
            
            var state = response.getState();
            //console.log('state:'+state);
            if(state=='SUCCESS'){
                
                var receivedData = response.getReturnValue();
                var requests = [];
        
                receivedData.forEach(function(data){
                    var cusName = "";
                    var cusId = ""; 
                    try{ 
                        //console.log('Users Name: ' + data.Contact.Name);
                        if(data.Contact.Name != null){
                            //console.log("2");
                            cusName = data.Contact.Name;
                        }
                        if(data.Id != null){
                            //console.log("3");
                            cusId = data.Id;
                        }
                    } catch (e){ 
                    }
                    var request = {
                        Name: cusName,
                        Id: cusId,
                    }
                    
                    requests.push(request);
                })
                component.set('v.username', requests);
            }else{
                
            }
        })
        $A.enqueueAction(action);  
    },
    
    // Fetch Filtered record according to the selection
    /*fetchUserQuestions: function(component, event){
        var action = component.get('c.getUserQuestions')
        
        action.setCallback(this, function(response){
            
            var state = response.getState();
            console.log('state:'+state);
            if(state=='SUCCESS'){
                
                var receivedData = response.getReturnValue();
                var requests = [];
        
                receivedData.forEach(function(data){
                    var finalRes = '';
                    if(data.Response__c != null && data.Response__c != ''){
                        if(data.Response__c.length > 50){
                            var subRes = data.Response__c.substring(0,50);
                            finalRes = subRes + '...';
                        }else{
                            finalRes = data.Response__c;
                        }
                    }
                    var finalQues = '';
                    if(data.Question__c != null && data.Question__c != ''){
                        if(data.Question__c.length > 50){
                            var subQues = data.Question__c.substring(0,50);
                            finalQues = subQues + '...';
                        }else{
                            finalQues = data.Question__c;
                        }
                        
                    }
                    var custName = "";
                    var custId = ""; 
                    try{
                        if(data.Account.Name != undefined){
                            custName = data.Account.Name;
                        }
                        if(data.Id != null){
                            //console.log("3");
                            custId = data.Id;   
                        }
                        
                    } catch (e){ 
                    }
                    //if(cmp.find("usrname").get("v.value") = data.OwnerId){
                    var request = {
                        id: custId,
                        caseNumber: data.CaseNumber,
                        category: custName,
                        status: data.Status.toLowerCase() === "assess and assign" ? "Assessing" : data.Status,
                        address: data.Request_location__c,
                        lodgedDate: data.Lodged_Date__c,
                        question: finalQues,
                        response: finalRes, 
                        link: '/'+data.Id
                    }
                    
                    //Nathan's ID = 0054Y000000ea5hQAA
                    requests.push(request);
                    
                })
                
                requests.sort(function(a, b){return new Date(b.caseNumber) - new Date(a.caseNumber)});
                component.set('v.userrequests', requests);
            }else{
                
            }
        })
        $A.enqueueAction(action);  
    },*/
        
        // Fetch data according to the selected value
        fetchSelectedUserQuestions : function(component, event){
        //console.log('Param Value: ' + event.getParam('value'));
         var val = event.getParam('value');
            if(val="allview"){
                this.fetchAllQuestions(component, event);
            }
         var action = component.get('c.getUserQuestions')
         //action.setParams({"userId" : event.getParam('value')});
         action.setParams({"userId" :event.getParam('value')});	
         //console.log(userId);
         
        action.setCallback(this, function(response){
            
            var state = response.getState();
            //console.log('state:'+state);
            if(state=='SUCCESS'){
                
                var receivedData = response.getReturnValue();
                var requests = [];
        
                receivedData.forEach(function(data){
                    var finalRes = '';
                    if(data.cfsuite1__Response__c != null && data.cfsuite1__Response__c != ''){
                        if(data.cfsuite1__Response__c.length > 50){
                            var subRes = data.cfsuite1__Response__c.substring(0,50);
                            finalRes = subRes + '...';
                        }else{
                            finalRes = data.cfsuite1__Response__c;
                        }
                    }
                    var finalQues = '';
                    if(data.cfsuite1__Question__c != null && data.cfsuite1__Question__c != ''){
                        if(data.cfsuite1__Question__c.length > 50){
                            var subQues = data.cfsuite1__Question__c.substring(0,50);
                            finalQues = subQues + '...';
                        }else{
                            finalQues = data.cfsuite1__Question__c;
                        }
                        
                    }
                    var custName = "";
                    var custId = "";
                    //var cuserId = $A.get("$SObjectType.CurrentUser.Id");
                    //Console.log('CurrentUser: ' + cuserId);
                    try{
                        if(data.Account.Name != undefined){
                            custName = data.Account.Name;
                            component.set("v.selectedUserName", custName);
                            //console.log('Selected UserName: '+ custName);
                        }
                        if(data.userId == null){
                            custId = data.userId;
                        }
                        
                    } catch (e){ 
                    }
                    
                    var request = {
                        id: custId,
                        caseNumber: data.CaseNumber,
                        category: custName,
                        status: data.Status.toLowerCase() === "assess and assign" ? "Assessing" : data.Status,
                        address: data.cfsuite1__Request_location__c,
                        lodgedDate: data.cfsuite1__Lodged_Date__c,
                        question: finalQues,
                        response: finalRes,
                        link: '/'+data.userId,
                        sla:data.cfsuite1__Due_Date__c,
                        department: data.cfsuite1__cfReq_Request_Reason__c
                        //link: '/'+data.Id   
                    }
                    requests.push(request);
                    
                })
                
                requests.sort(function(a, b){return new Date(b.caseNumber) - new Date(a.caseNumber)});
                component.set('v.allRequests', requests);
            }else{
                
            }
        })
        $A.enqueueAction(action);  
    },
    fetchQuestionsByStatus : function(component, event){
        //console.log('Param Value: ' + event.getParam('value'));
        var User = component.get("v.status");
        //var User = component.get("v.status");
        var Status = component.get("v.status1");
        //component.set("v.status", val);
       
        //var stat = component.get("v.status"); 
        var action = component.get('c.getAllQuestionsByStatus')
        
        //action.setParams({"userId" : event.getParam('value')});
        action.setParams({ "UserId" :User, "Status":Status });	
        //console.log(userId);
        // action.setParams({ "Status" : stat });
        action.setCallback(this, function(response){
            
            var state = response.getState();
            //console.log('state:'+state);
            if(state=='SUCCESS'){
                
                var receivedData = response.getReturnValue();
                var requests = [];
                
                receivedData.forEach(function(data){
                    var finalRes = '';
                    if(data.cfsuite1__Response__c != null && data.cfsuite1__Response__c != ''){
                        if(data.cfsuite1__Response__c.length > 50){
                            var subRes = data.cfsuite1__Response__c.substring(0,50);
                            finalRes = subRes + '...';
                        }else{
                            finalRes = data.cfsuite1__Response__c;
                        }
                    }
                    var finalQues = '';
                    if(data.cfsuite1__Question__c != null && data.cfsuite1__Question__c != ''){
                        if(data.cfsuite1__Question__c.length > 50){
                            var subQues = data.cfsuite1__Question__c.substring(0,50);
                            finalQues = subQues + '...';
                        }else{
                            finalQues = data.cfsuite1__Question__c;
                        }
                        
                    }
                    var custName = "";
                    var custId = "";
                    //var cuserId = $A.get("$SObjectType.CurrentUser.Id");
                    //Console.log('CurrentUser: ' + cuserId);
                    try{
                        if(data.Account.Name != undefined){
                            custName = data.Account.Name;
                            component.set("v.selectedUserName", "View All", custName);
                            //console.log('Selected UserName: '+ custName);
                        }
                        if(data.userId == null){
                            custId = data.userId;
                        }
                        
                    } catch (e){ 
                    }
                    
                    var request = {
                        id: custId,
                        caseNumber: data.CaseNumber,
                        category: custName,
                        status: data.Status.toLowerCase() === "assess and assign" ? "Assessing" : data.Status,
                        address: data.cfsuite1__Request_location__c,
                        lodgedDate: data.cfsuite1__Lodged_Date__c,
                        question: finalQues,
                        response: finalRes,
                        link: '/'+data.userId,
                        sla:data.cfsuite1__Due_Date__c,
                        department: data.cfsuite1__cfReq_Request_Reason__c,
                        //link: '/'+data.Id   
                    }
                    requests.push(request);
                    
                })
                
                requests.sort(function(a, b){return new Date(b.caseNumber) - new Date(a.caseNumber)});
                component.set('v.allRequests', requests);
            }else{
                
            }
        })
        $A.enqueueAction(action);  
    },
    filterCases: function (component, event, helper) {

        // Get the selected values from the Lightning Select components
        var isOtherCouncillor = false;
        var selectedDepartments = component.get("v.selectedDepartment");
        if(selectedDepartments == 'My questions'){
            selectedDepartments = component.get("v.CurrentUserAccount");
        }
        else if(selectedDepartments == 'All questions')
        {
            selectedDepartments = '';
        }    
        else if(selectedDepartments == 'Other councillor questions')
        {
            isOtherCouncillor = true;
            selectedDepartments = component.get("v.CurrentUserAccount");
        }

        var selectedDateRanges = component.get("v.selectedDateRange");
        var startDueDate = component.get("v.startDueDate");
        var endDueDate = component.get("v.endDueDate");
        var selectedStatusValues = component.get("v.selectedStatusValue");

        // Get the full list of requests
        var page = component.get("v.page");
        //var requests = (page === 'shared-questions') ? component.get("v.allRequests") : component.get("v.requests");
        var requests = component.get("v.allRequests");
        // Create a filtered list based on the selected values
        var filteredRequests;

        try
        {
            var previousDateStr;
            var previousDate;

            var startDate = startDueDate ? new Date(startDueDate) : null;
            var endDate = endDueDate ? new Date(endDueDate) : null;

            filteredRequests = requests.filter(function (request) {

                //var matchDepartment = !selectedDepartments.length || selectedDepartments.includes(request.accountId);
                var matchDepartment = isOtherCouncillor ? 
                    !selectedDepartments.length || !selectedDepartments.includes(request.accountId):
                    !selectedDepartments.length || selectedDepartments.includes(request.accountId);
                            
                var matchStatusValue = !selectedStatusValues.length || selectedStatusValues.includes(request.status);
        
                // Parse request's lodgedDate into JavaScript Date objects
                var isDateInRange = false;
                if(request.lodgedDate)
                {
                    if(previousDateStr !== request.lodgedDate)
                    {
                        //var lodgedDate = helper.formatDate(request.lodgedDate)
                        var requestDate = helper.formatDate(request.lodgedDate); //new Date(lodgedDate);
                        previousDateStr = request.lodgedDate;
                        previousDate = requestDate;
                    }
                    else
                    {
                        requestDate = previousDate;
                    }
                    // Check if the request's lodgedDate is within the specified date range
                    isDateInRange = (!startDate || requestDate >= startDate) && (!endDate || requestDate <= endDate);
                }

                // To match all selected values, use '&&' (AND) between conditions
                return matchDepartment && matchStatusValue && isDateInRange;
            });
        }
        catch(error)
        {
            console.log(error.message);
        }
        
        // Update the attribute to store the filtered list
        if (filteredRequests.length === 0 && (selectedDepartments || selectedStatusValues || selectedDateRanges)) {
            // Set filteredRequests to [1] if it's empty and any filter is selected
            component.set("v.filteredRequests", [1]);
            component.set("v.showErrorMessage", true);
        } else {
            component.set("v.showErrorMessage", false);
            component.set("v.filteredRequests", filteredRequests);
        }
    },
    

    formatDate: function (inputDate) {
        // Split the input date by space
        const parts = inputDate.split(' ');
    
        // Map the month abbreviation to its numeric value
        const monthAbbreviations = {
            'Jan': '01',
            'Feb': '02',
            'Mar': '03',
            'Apr': '04',
            'May': '05',
            'Jun': '06',
            'Jul': '07',
            'Aug': '08',
            'Sep': '09', // a few dates have sep instead of sept
            'Sept': '09',
            'Oct': '10',
            'Nov': '11',
            'Dec': '12'
        };
    
        // Get the day, month, and year from the split parts
        const day = parts[0];
        const monthAbbreviation = parts[1];
        const year = parts[2];
    
        // Convert the month abbreviation to the numeric value
        const month = monthAbbreviations[monthAbbreviation];
    
        // Format the date as YYYY-MM-DD
        const formattedDate = `${year}-${month}-${day}`;
        //console.log('date: '+formattedDate);

        // Parse strings to integers and remove spaces
        var yearInt = parseInt(year.trim(), 10);
        var monthInt = parseInt(month.trim(), 10);
        var dayInt = parseInt(day.trim(), 10);

        // Create a Date object
        var d = new Date(yearInt, monthInt - 1, dayInt); // Month is zero-based, so subtract 1 from the month
        return d;
    },
    isMobile: function () {
        var response = false;
        var width = Math.max(window.screen.width, window.innerWidth);
        if (width <= 768) {
            response = true;
        }
        return response;
    },
    hideNavBars: function () {
        
        var divsToDisplay = [];
        let div1 = document.querySelector('.header-container');
        let div2 = document.querySelector('.cHeaderMobile');
        let div3 = document.querySelector('.headerContent');
        let div4 = document.querySelector('.phone-toolBar');

        divsToDisplay.push(div1);
        divsToDisplay.push(div2);
        divsToDisplay.push(div3);
        divsToDisplay.push(div4);

        if (divsToDisplay.length) {
            divsToDisplay.forEach((div) => {
                div.style.display = 'none';
            });
        }
    },

     // Toolbar
     openModal: function (component, id) {
        component.set("v.showModal", true);
        var cmpTarget = component.find(id);
        var cmpBack = component.find("Modalbackdrop");
        if (cmpTarget) {
            $A.util.addClass(cmpTarget, "slds-fade-in-open");
            if (cmpBack) {
                $A.util.addClass(cmpBack, "slds-backdrop--open");
            }

            let filterModal = document.querySelector('.resource-modal');
            filterModal.style.zIndex = 100;
            filterModal.style.display = "block";
        }
    },
    closeModal: function (component, id) {
        component.set("v.showModal", false);
        var cmpTarget = component.find(id);
        var cmpBack = component.find("Modalbackdrop");
        if (cmpTarget) {
            $A.util.removeClass(cmpTarget, "slds-fade-in-open");
            if (cmpBack) {
                $A.util.removeClass(cmpBack, "slds-backdrop--open");
            }
        }
        let filterModal = document.querySelector('.resource-modal');
        filterModal.style.zIndex = -1;
        filterModal.style.display = "none";
    },
    
       
})