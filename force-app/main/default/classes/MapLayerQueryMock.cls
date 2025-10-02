@isTest
public class MapLayerQueryMock implements HttpCalloutMock {
  protected Integer code;
  protected String status;
  protected String sitecode;
  public MapLayerQueryMock(Integer code, String status, String sitecode) {
    this.code = code;
    this.status = status;
    this.sitecode = sitecode;
  }
  public HttpResponse respond(HttpRequest req) {
        // Create a mock HTTP response object
        HttpResponse response = new HttpResponse();
        response.setHeader('Content-Type', 'application/json');
        
        // Create a JSON response with SiteCode inside attributes -> features
        Map<String, Object> jsonResponse = new Map<String, Object>();
        List<Object> features = new List<Object>();
        Map<String, Object> attributes = new Map<String, Object>();
        
        attributes.put('site_code', 'JOHN STSA');
        Map<String, Object> feature = new Map<String, Object>{'attributes' => attributes};
        features.add(feature);
        jsonResponse.put('features', features);
        
        String jsonString = JSON.serialize(jsonResponse);

        
        String responseBody = JSON.serialize(jsonResponse);
        response.setBody(responseBody);
        response.setStatusCode(this.code);
        response.setStatus(this.status);
        return response;
    }
}