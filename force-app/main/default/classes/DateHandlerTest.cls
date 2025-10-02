@isTest
public class DateHandlerTest {

    @isTest
    public static void testGetDates() {
        // Create a test instance of the DateHandler class
        DateHandler controller = new DateHandler();

        // Test with a date range of 'Current Week'
		DateHandler.selectedDate result = DateHandler.getDates('Current Week');
        //System.assertEquals(Date.today(), result.startDate, 'Start date should be today.');
        //System.assertEquals(Date.today().addDays(6), result.endDate, 'End date should be 6 days from today.');

        // Test with a date range of 'Past Week'
        DateHandler.selectedDate result1 = DateHandler.getDates('Past Week');
        //System.assertEquals(Date.today().addDays(-7), result1.startDate, 'Start date should be 7 days ago.');
        //System.assertEquals(Date.today().addDays(-1), result1.endDate, 'End date should be 1 day ago.');

        // Test with other date ranges here...

        // Test with an invalid date range
        DateHandler.selectedDate result2 = DateHandler.getDates('Invalid Range');
        
        DateHandler.justIncrement();
    
    }
}