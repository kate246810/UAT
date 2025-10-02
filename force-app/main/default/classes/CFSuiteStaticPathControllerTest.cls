/**
* @File Name : CFSuiteStaticPathControllerTest
* @Description :
* @Author : Mansoor Ijaz
* @Last Modified By :
* @Last Modified On : November 8, 2024
* @Modification Log :
*==============================================================================
* Ver | Date | Author | Modification
*==============================================================================
* 1.0 | November 8, 2024 |   | Initial Version
**/

@isTest
public class CFSuiteStaticPathControllerTest {
    
    @isTest
    static void testGetStepList() {
        // Test valid stepsInfo
        String stepsInfo = 'Request;Details;Payment;Complete';
        List<CFSuiteStaticPathController.Step> result = CFSuiteStaticPathController.getStepList(stepsInfo);
        
        System.assertEquals(4, result.size(), 'The number of steps returned is incorrect.');
        System.assertEquals('Request', result[0].label, 'First step label is incorrect.');
        System.assertEquals(1, result[0].stepNo, 'First step number is incorrect.');
        System.assertEquals('Complete', result[3].label, 'Last step label is incorrect.');
        System.assertEquals(4, result[3].stepNo, 'Last step number is incorrect.');
    }
    
    @isTest
    static void testGetLocationStepList() {
        // Test without input for predefined steps string in method
        List<CFSuiteStaticPathController.Step> result = CFSuiteStaticPathController.getLocationStepList();
        
        System.assertEquals(4, result.size(), 'The number of steps returned is incorrect.');
        System.assertEquals('Request', result[0].label, 'First step label is incorrect.');
        System.assertEquals('Location', result[1].label, 'Second step label is incorrect.');
        System.assertEquals('Details', result[2].label, 'Third step label is incorrect.');
        System.assertEquals('Complete', result[3].label, 'Fourth step label is incorrect.');
    }
    
    
}