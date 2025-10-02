@isTest
public class MapLayerQueryTest {
    @testSetup static void testSetup() {
    
        Id displayRecTId = Schema.SObjectType.cfsuite1__CFSuite_Request_Flow__c.getRecordTypeInfosByDeveloperName().get('Display_Category').getRecordTypeId();
        Id journeyRecTId = Schema.SObjectType.cfsuite1__CFSuite_Request_Flow__c.getRecordTypeInfosByDeveloperName().get('Category_Journey').getRecordTypeId();

        
        
        cfsuite1__CFSuite_Request_Flow__c displayObj = new cfsuite1__CFSuite_Request_Flow__c();
        displayObj.RecordTypeId = displayRecTId;
        displayObj.Name = 'Display - Animal';
        displayObj.cfsuite1__Category_Type__c = 'Request';
        displayObj.cfsuite1__Case_Category__c = 'Animal';
        displayObj.cfsuite1__Search_Tag__c = 'dog, cat, lost, found, attack';
        displayObj.cfsuite1__Help_Text__c = 'Display this text - Animal';
        displayObj.cfsuite1__Pin_Image__c = 'animals.png';
        insert displayObj;
            

        cfsuite1__CFSuite_Request_Flow__c journeyObj = new cfsuite1__CFSuite_Request_Flow__c();
        journeyObj.RecordTypeId = journeyRecTId;
        journeyObj.Name = 'Animal-Dog-Attack';
        journeyObj.cfsuite1__Display_Category__c = displayObj.Id;
        journeyObj.cfsuite1__Case_Category__c = 'Animal';
        journeyObj.cfsuite1__Request_Reason__c = 'Dog';
        journeyObj.cfsuite1__Request_Sub_Reason__c = 'Attack';
        journeyObj.cfsuite1__Zone_Layer_Id__c = 'CSI';
        journeyObj.cfsuite1__Case_Zone__c = '2';
        journeyObj.cfsuite1__Form_Type__c = 'Map';
        journeyObj.cfsuite1__cfReq_Work_Category__c = 'Animals - Dog - Attack : Investigate & Resolve';
        journeyObj.cfsuite1__Case_Record_Type_Developer_Name__c = 'Standard_Request_Initial';
        journeyObj.cfsuite1__New_Status__c = 'Assess and Assign';
        journeyObj.cfsuite1__Case_Owner__c = 'Customer_Service_Dog';
        journeyObj.cfsuite1__New_Record_Type_Developer_Name__c = 'Standard_Request';
        journeyObj.cfsuite1__Division_Portfolio__c = 'Community Experience and Relationships';
        journeyObj.cfsuite1__Department__c = 'Business Excellence';
        journeyObj.cfsuite1__Team__c = 'Building';
        journeyObj.cfsuite1__Entitlement_Process_Name__c = 'Customer Service Dog';
        journeyObj.cfsuite1__SLA__c = '2';
        journeyObj.cfsuite1__Council__c = 'Test Council';
        journeyObj.cfsuite1__Emergency__c = 'No';
        journeyObj.cfsuite1__Is_Primary__c = true;
        journeyObj.cfsuite1__Create_Work_Order__c = false;
        journeyObj.cfsuite1__WO_Src_Record_Type_Developer_Name__c = 'Investigation';
        journeyObj.cfsuite1__Equipment__c = 'Approval';
        journeyObj.cfsuite1__WO_Src_Category__c = 'Test Investigation';
        journeyObj.cfsuite1__Next_Steps__c = 'Close this WO';
        journeyObj.cfsuite1__Record_Type_Developer_Name__c = 'Investigation';
            
        insert journeyObj;
        
        Case cs = new Case();
        cs.RecordTypeId = Schema.SObjectType.Case.getRecordTypeInfosByDeveloperName().get(journeyObj.cfsuite1__New_Record_Type_Developer_Name__c).getRecordTypeId();
        cs.cfsuite1__cfReq_Category__c = journeyObj.cfsuite1__Case_Category__c;
        cs.cfsuite1__cfReq_Request_Reason__c = journeyObj.cfsuite1__Request_Reason__c;
        cs.cfsuite1__cfReq_Request_Sub_Reason__c = journeyObj.cfsuite1__Request_Sub_Reason__c;
        cs.cfsuite1__cfReq_Additional_Reason__c = journeyObj.cfsuite1__Additional_Reason__c;
        cs.Description = journeyObj.cfsuite1__Case_Note_Text_Template__c;
        cs.cfsuite1__Work_Category__c = journeyObj.cfsuite1__cfReq_Work_Category__c;
        cs.Status = journeyObj.cfsuite1__New_Status__c;
        cs.cfsuite1__Emergency_Notification__c = journeyObj.cfsuite1__Emergency__c;
        cs.cfsuite1__SLA__c = journeyObj.cfsuite1__SLA__c;
        cs.cfsuite1__Department__c = journeyObj.cfsuite1__Department__c;
        cs.cfsuite1__Division_Portfolio__c = journeyObj.cfsuite1__Division_Portfolio__c;
        cs.cfsuite1__Team__c = journeyObj.cfsuite1__Team__c;
        cs.cfsuite1__CFSuite_Request_Flow__c = journeyObj.Id;
        cs.cfsuite1__Location__Longitude__s = 138.7065;
        cs.cfsuite1__Location__Latitude__s = -34.8269;
        cs.cfsuite1__Request_location__c = 'my test address 123';
        cs.cfsuite1__Category__c = 'Not Used';
        cs.cfsuite1__Advise_Your_Preferred_Contact__c = 'None';
        cs.cfsuite1__Is_Corrected_Category__c = true;
        cs.cfsuite1__Allow_Incorrect__c = true;
        cs.cfsuite1__Zone_GIS__c = journeyObj.cfsuite1__Case_Zone__c;
        
        insert cs; 
    }
    static testMethod void testSiteCode() {
        List<Case> csl = new List<Case>();
        List<MapLayerQuery.InvocableRequest> requestInputs = new List<MapLayerQuery.InvocableRequest>();
        csl = [Select Id, Site_Code__c from case];
        System.assert(csl.size() == 1);
        
        List<String> ls = new List<String>();
        for(Case cse:csl)
        {
            ls.add((String)cse.Id);
        }
        MapLayerQuery.InvocableRequest mir = new MapLayerQuery.InvocableRequest();
        mir.esriURL = 'https://services6.arcgis.com';
        mir.esriFieldname = 'SiteCode';
        mir.caseFieldname = 'Site_Code__c';
        mir.caseIds = ls;
        requestInputs.add(mir);
        
        MapLayerQueryMock mock = new MapLayerQueryMock(200, 'OK', 'SiteCode1');
        Test.setMock(HttpCalloutMock.class, mock);
        

        Test.startTest(); 
        MapLayerQuery.fetchRecordTypeValues(requestInputs);
    }
}