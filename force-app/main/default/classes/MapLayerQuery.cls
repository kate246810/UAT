global class MapLayerQuery {
    
    @InvocableMethod
    public static List<Case> fetchRecordTypeValues(List<InvocableRequest> requestInputs) {
        List<String> caseIds = new List<String>();
        String esriURL = '';
        String esriFieldname = '';
        String caseFieldname = '';
        String defaultValue = '';
        if(requestInputs != null && !requestInputs.isEmpty()){
            for(InvocableRequest invR : requestInputs){
                if(invR.caseIds != null){
                    caseIds = invR.caseIds;
                }
                if(invR.esriURL != null && invR.esriURL != ''){
                    esriURL = invR.esriURL;
                }
                if(invR.defaultValue != null && invR.defaultValue != ''){
                    defaultValue = invR.defaultValue;
                }
                if(invR.esriFieldname != null && invR.esriFieldname != ''){
                    esriFieldname = invR.esriFieldname;
                }
                if(invR.caseFieldname != null && invR.caseFieldname != ''){
                    caseFieldname = invR.caseFieldname;
                }
            }
        }
        system.debug('defaultValue ' + defaultvalue);
        List<Case> casList = [Select Id, CaseNumber, Site_Code__c, cfsuite1__Location__c, cfsuite1__Location__longitude__s,
                              cfsuite1__Location__latitude__s from Case where Id IN :caseIds ];  
        
        List<Case> newcases = new List<Case>();
        for (Case cs : casList) {
            /*String token = null;
            String returnUrl = String.valueOf(Url.getOrgDomainUrl());
            String expirationMinutes = '3600';
            
            HttpRequest req = new HttpRequest();
            req.setEndpoint('callout:ArcGis_Token'); // https://www.arcgis.com/sharing/rest/generateToken
            req.setMethod('POST');
            
            // Set the request body as a URL-encoded string
            req.setHeader('Content-Type', 'application/x-www-form-urlencoded');
            String requestBody = 'f=json&username=' + EncodingUtil.urlEncode('{!$Credential.Username}', 'UTF-8') +
            '&password=' + EncodingUtil.urlEncode('{!$Credential.Password}', 'UTF-8') +
            '&referer=' + EncodingUtil.urlEncode(returnUrl, 'UTF-8') +
            '&expiration=' + expirationMinutes +
            '&request=getToken';
            req.setBody(requestBody);
            
            Http http = new Http();
            HttpResponse response = http.send(req);
            
            if (response.getStatusCode() == 200) {
            // Deserialize the JSON response
            Map<String, Object> results = (Map<String, Object>) JSON.deserializeUntyped(response.getBody());
            System.debug('Token results: ' + results);
            token = (String) results.get('token');
            }*/
            
            // Specify the URL of the Esri layer
            String layerUrl = esriURL; //'https://services6.arcgis.com/3pQZXAF7rgGfQcnK/ArcGIS/rest/services/CRM_Integration_Confirm_Sites/FeatureServer/0';
            
            // Specify the field name you want to retrieve data from
            String fieldName = esriFieldname; //'site_code';
            
            // Specify the latitude and longitude of the location to query
            Decimal latitude = cs.cfsuite1__Location__Latitude__s; //-34.760376;
            Decimal longitude = cs.cfsuite1__Location__Longitude__s; //138.646042;

            // Construct the query URL
            //String query = '/query?where=1=1&text=&objectIds=&time=&geometry=' + longitude + ',' + latitude + '&geometryType=esriGeometryPoint&inSR=4326&spatialRel=esriSpatialRelIntersects&relationParam=&outFields=' + fieldName + '&returnGeometry=true&maxAllowableOffset=&geometryPrecision=&outSR=&returnIdsOnly=false&returnCountOnly=false&orderByFields=&groupByFieldsForStatistics=&outStatistics=&returnZ=false&returnM=false&gdbVersion=&returnDistinctValues=false&resultOffset=&resultRecordCount=&queryByDistance=&returnExtentsOnly=false&datumTransformation=&parameterValues=&rangeValues=&f=json';
            String query = layerUrl  + '/query?where=1=1&objectIds=&time=&geometry='+longitude +','+latitude +'&geometryType=esriGeometryPoint&inSR=4326&spatialRel=esriSpatialRelIntersects&resultType=none&distance=0.0&units=esriSRUnit_Meter&relationParam=&returnGeodetic=false&outFields=*&returnGeometry=true&returnCentroid=false&featureEncoding=esriDefault&multipatchOption=xyFootprint&maxAllowableOffset=&geometryPrecision=&outSR=&defaultSR=&datumTransformation=&applyVCSProjection=false&returnIdsOnly=false&returnUniqueIdsOnly=false&returnCountOnly=false&returnExtentOnly=false&returnQueryGeometry=false&returnDistinctValues=false&cacheHint=false&orderByFields=&groupByFieldsForStatistics=&outStatistics=&having=&resultOffset=&resultRecordCount=&returnZ=false&returnM=false&returnExceededLimitFeatures=true&quantizationParameters=&sqlFormat=none&f=json&token=';
            
            // Use the obtained token to make another HTTP callout to retrieve data from the provided URL
            
            HttpRequest dataRequest = new HttpRequest();
            dataRequest.setEndpoint(query);
            dataRequest.setMethod('GET');
            dataRequest.setHeader('Content-Type', 'application/json');
            /*if (token != null) { 
            dataRequest.setHeader('Authorization', 'Bearer ' + token); //  
            } else {
            System.debug('Token not obtained');
            
            }*/
            
            
            //http hp = new http();
            HttpResponse dataResponse = new http().send(dataRequest);
            system.debug('HttpResponse dataResponse: ' +dataResponse.getStatusCode());
            if (dataResponse.getStatusCode() == 200) { 
                Map<String, Object> jsonResponse = (Map<String, Object>) JSON.deserializeUntyped(dataResponse.getBody());
                List<Object> features = (List<Object>) jsonResponse.get('features');
                if(features != null && features.size() > 0){
                    for (Object obj : features) {
                        Map<String, Object> feature = (Map<String, Object>) obj;
                        Map<String, Object> attributes = (Map<String, Object>) feature.get('attributes');
                        String esriField = (String) attributes.get(fieldName); // 'site_code'
                        System.debug('attributes data: ' + attributes);
                        System.debug('esriField data: ' + esriField);
                        //cs.Site_Code__c = siteCode;
                        if (esriField != '' && esriField != null){
                            cs.put(caseFieldname, esriField); 
                        }
                        else {
                            cs.put(caseFieldname, defaultValue);
                        }
                        
                        newcases.add(cs);
                        
                        //Sometimes it returns 2 same objects, and it would allow you to update the case
                        break;
                    }   
                } else {
                    cs.put(caseFieldname, defaultValue);
                    newcases.add(cs);
                }
                
            } else {
                System.debug('Data request failed with status code: ' + dataResponse.getStatusCode());
            }
            
            
        }  
        
        if(newcases != null){
            update newcases;
        }
        
        
        return newcases;
        
    }
    global class InvocableRequest {
        
        @InvocableVariable
        public String esriURL;
        
        @InvocableVariable
        public String esriFieldname;
        
        @InvocableVariable
        public String caseFieldname;
        
        @InvocableVariable
        public String defaultValue;
        
        @InvocableVariable
        public List<String> caseIds;
    }
    
    
}