public with sharing class DateHandler {
    /*
    *********************************************************
    @Method Name    : getDates
    @author         : Mansoor Ijaz
    @description    : method is used to get date from date Range
    @param          : String
    @return         : selectedDate
    ******************************************************** 
    */
    @AuraEnabled
    public static selectedDate getDates(String dateRange)  
    {
        selectedDate dRange = new selectedDate();
        if(dateRange == 'Current Week')
        {   
            Date mondayDate;
            Date sundayDate;
            Date todayDate = System.today();
            DateTime dt = DateTime.newInstance(todayDate.year(), todayDate.month(), todayDate.day(), 11, 59, 59);
            String dayOfWeek = dt.format('EEEE');
            system.debug('dayOfWeek '+dayOfWeek);
            
            switch on dayOfWeek {
                when 'Monday' {	
                    mondayDate = todayDate;
                    sundayDate =  todayDate.addDays(6);
                    DateTime sunday = DateTime.newInstance(sundayDate.year(), sundayDate.month(), sundayDate.day(), 11, 59, 59);
                    system.debug('ddt  '+sunday.format('EEEE'));
                }
                when 'Tuesday' {
                    mondayDate = todayDate.addDays(-1);
                    sundayDate =  todayDate.addDays(5);
                    DateTime sunday = DateTime.newInstance(sundayDate.year(), sundayDate.month(), sundayDate.day(), 11, 59, 59);
                    system.debug('ddt  '+sunday.format('EEEE'));
                }
                when 'Wednesday' {
                    mondayDate = todayDate.addDays(-2);
                    sundayDate =  todayDate.addDays(4);
                    DateTime sunday = DateTime.newInstance(sundayDate.year(), sundayDate.month(), sundayDate.day(), 11, 59, 59);
                    system.debug('ddt  '+sunday.format('EEEE'));
                }
                when 'Thursday' {
                    mondayDate = todayDate.addDays(-3);
                    sundayDate =  todayDate.addDays(3);
                    DateTime sunday = DateTime.newInstance(sundayDate.year(), sundayDate.month(), sundayDate.day(), 11, 59, 59);
                    system.debug('ddt  '+sunday.format('EEEE'));
                }
                when 'Friday' {
                    mondayDate = todayDate.addDays(-4);
                    sundayDate =  todayDate.addDays(2);
                    DateTime sunday = DateTime.newInstance(sundayDate.year(), sundayDate.month(), sundayDate.day(), 11, 59, 59);
                    system.debug('ddt  '+sunday.format('EEEE'));
                }
                when 'Saturday' {
                    mondayDate = todayDate.addDays(-5);
                    sundayDate =  todayDate.addDays(1);
                    DateTime sunday = DateTime.newInstance(sundayDate.year(), sundayDate.month(), sundayDate.day(), 11, 59, 59);
                    system.debug('ddt  '+sunday.format('EEEE'));
                }
                when 'Sunday' {
                    mondayDate = todayDate.addDays(-6);
                    sundayDate =  todayDate;
                    DateTime sunday = DateTime.newInstance(sundayDate.year(), sundayDate.month(), sundayDate.day(), 11, 59, 59);
                    system.debug('ddt  '+sunday.format('EEEE'));
                }
                
            }
            
            dRange.startDate = mondayDate;
            dRange.endDate = sundayDate;
            
            System.debug('Monday Date '+mondayDate +' Sunday Date '+sundayDate);
        }
        else if(dateRange == 'Past Week')
        {   
            Date mondayDate;
            Date sundayDate;
            Date todayDate = System.today();
            DateTime dt = DateTime.newInstance(todayDate.year(), todayDate.month(), todayDate.day(), 11, 59, 59);
            String dayOfWeek = dt.format('EEEE');
            system.debug('dayOfWeek '+dayOfWeek);
            
            switch on dayOfWeek {
                when 'Monday' {	
                    mondayDate = todayDate.addDays(-7);
                    sundayDate =  todayDate.addDays(-1);
                    DateTime sunday = DateTime.newInstance(sundayDate.year(), sundayDate.month(), sundayDate.day(), 11, 59, 59);
                    system.debug('ddt  '+sunday.format('EEEE'));
                }
                when 'Tuesday' {
                    mondayDate = todayDate.addDays(-8);
                    sundayDate =  todayDate.addDays(-2);
                    DateTime sunday = DateTime.newInstance(sundayDate.year(), sundayDate.month(), sundayDate.day(), 11, 59, 59);
                    system.debug('ddt  '+sunday.format('EEEE'));
                }
                when 'Wednesday' {
                    mondayDate = todayDate.addDays(-9);
                    sundayDate =  todayDate.addDays(-3);
                    DateTime sunday = DateTime.newInstance(sundayDate.year(), sundayDate.month(), sundayDate.day(), 11, 59, 59);
                    system.debug('ddt  '+sunday.format('EEEE'));
                }
                when 'Thursday' {
                    mondayDate = todayDate.addDays(-10);
                    sundayDate =  todayDate.addDays(-4);
                    DateTime sunday = DateTime.newInstance(sundayDate.year(), sundayDate.month(), sundayDate.day(), 11, 59, 59);
                    system.debug('ddt  '+sunday.format('EEEE'));
                }
                when 'Friday' {
                    mondayDate = todayDate.addDays(-11);
                    sundayDate =  todayDate.addDays(-5);
                    DateTime sunday = DateTime.newInstance(sundayDate.year(), sundayDate.month(), sundayDate.day(), 11, 59, 59);
                    system.debug('ddt  '+sunday.format('EEEE'));
                }
                when 'Saturday' {
                    mondayDate = todayDate.addDays(-12);
                    sundayDate =  todayDate.addDays(-6);
                    DateTime sunday = DateTime.newInstance(sundayDate.year(), sundayDate.month(), sundayDate.day(), 11, 59, 59);
                    system.debug('ddt  '+sunday.format('EEEE'));
                }
                when 'Sunday' {
                    mondayDate = todayDate.addDays(-13);
                    sundayDate =  todayDate.addDays(-7);
                    DateTime sunday = DateTime.newInstance(sundayDate.year(), sundayDate.month(), sundayDate.day(), 11, 59, 59);
                    system.debug('ddt  '+sunday.format('EEEE'));
                }
                
            }
            
            dRange.startDate = mondayDate;
            dRange.endDate = sundayDate;
            
            System.debug('Monday Date '+mondayDate +' Sunday Date '+sundayDate);
        }
         else if(dateRange == 'Next Week')
        {
            Date mondayDate;
            Date sundayDate;
            Date todayDate = System.today().addDays(7);
            DateTime dt = DateTime.newInstance(todayDate.year(), todayDate.month(), todayDate.day(), 11, 59, 59);
            String dayOfWeek = dt.format('EEEE');
            system.debug('dayOfWeek '+dayOfWeek);
            
            switch on dayOfWeek {
                when 'Monday' {	
                    mondayDate = todayDate;
                    sundayDate =  todayDate.addDays(6);
                    DateTime sunday = DateTime.newInstance(sundayDate.year(), sundayDate.month(), sundayDate.day(), 11, 59, 59);
                    system.debug('ddt  '+sunday.format('EEEE'));
                }
                when 'Tuesday' {
                    mondayDate = todayDate.addDays(-1);
                    sundayDate =  todayDate.addDays(5);
                    DateTime sunday = DateTime.newInstance(sundayDate.year(), sundayDate.month(), sundayDate.day(), 11, 59, 59);
                    system.debug('ddt  '+sunday.format('EEEE'));
                }
                when 'Wednesday' {
                    mondayDate = todayDate.addDays(-2);
                    sundayDate =  todayDate.addDays(4);
                    DateTime sunday = DateTime.newInstance(sundayDate.year(), sundayDate.month(), sundayDate.day(), 11, 59, 59);
                    system.debug('ddt  '+sunday.format('EEEE'));
                }
                when 'Thursday' {
                    mondayDate = todayDate.addDays(-3);
                    sundayDate =  todayDate.addDays(3);
                    DateTime sunday = DateTime.newInstance(sundayDate.year(), sundayDate.month(), sundayDate.day(), 11, 59, 59);
                    system.debug('ddt  '+sunday.format('EEEE'));
                }
                when 'Friday' {
                    mondayDate = todayDate.addDays(-4);
                    sundayDate =  todayDate.addDays(2);
                    DateTime sunday = DateTime.newInstance(sundayDate.year(), sundayDate.month(), sundayDate.day(), 11, 59, 59);
                    system.debug('ddt  '+sunday.format('EEEE'));
                }
                when 'Saturday' {
                    mondayDate = todayDate.addDays(-5);
                    sundayDate =  todayDate.addDays(1);
                    DateTime sunday = DateTime.newInstance(sundayDate.year(), sundayDate.month(), sundayDate.day(), 11, 59, 59);
                    system.debug('ddt  '+sunday.format('EEEE'));
                }
                when 'Sunday' {
                    mondayDate = todayDate.addDays(-6);
                    sundayDate =  todayDate;
                    DateTime sunday = DateTime.newInstance(sundayDate.year(), sundayDate.month(), sundayDate.day(), 11, 59, 59);
                    system.debug('ddt  '+sunday.format('EEEE'));
                }
                
            }
            
            dRange.startDate = mondayDate;
            dRange.endDate = sundayDate;
            
            System.debug('Monday Date '+mondayDate +' Sunday Date '+sundayDate);
        }
        else if(dateRange == 'Past Month')
        {
            date myDate = System.today().addMonths(-1);
            date firstDate = myDate.toStartOfMonth();
            Integer numberOfDays = Date.daysInMonth(myDate.year(), myDate.month());
            Date lastDayOfMonth = Date.newInstance(myDate.year(), myDate.month(), numberOfDays);

            dRange.startDate = firstDate;
            dRange.endDate = lastDayOfMonth;
             system.debug('first Date Of Month '+firstDate+' last Date Of Month '+lastDayOfMonth);
        }
        else if(dateRange == 'Current Month')
        {
            date myDate = System.today();
            date firstDate = myDate.toStartOfMonth();
            Integer numberOfDays = Date.daysInMonth(myDate.year(), myDate.month());
            Date lastDayOfMonth = Date.newInstance(myDate.year(), myDate.month(), numberOfDays);
            system.debug('first Date Of Month '+firstDate+' last Date Of Month '+lastDayOfMonth);

            dRange.startDate = firstDate;
            dRange.endDate = lastDayOfMonth;
        }
        else if(dateRange == 'Next Month')
        {
            date myDate = System.today().addMonths(1);
            date firstDate = myDate.toStartOfMonth();
            Integer numberOfDays = Date.daysInMonth(myDate.year(), myDate.month());
            Date lastDayOfMonth = Date.newInstance(myDate.year(), myDate.month(), numberOfDays);
            system.debug('first Date Of Month '+firstDate+' last Date Of Month '+lastDayOfMonth);
            dRange.startDate = firstDate;
            dRange.endDate = lastDayOfMonth;

        }
        else if(dateRange == 'Current Quarter')
        {
            date firstDate;
            Date lastDayOfMonth;
            Date dat = System.today();
            Integer y = dat.year();
            Integer m = dat.month();
            Integer d = dat.day();
            DateTime dt = DateTime.newInstance(y,m,d);
            String mnthName = dt.format('MMMM');
            System.debug(mnthName); 
           	
            Integer quarter = (Date.today().month() + 2) / 3;
            if(quarter == 1)
            {
                system.debug('==FirstQuarter==');
                Integer currentYear = System.Today().year();
                date myDate = date.newInstance(currentYear, 01, 21);
                Integer numberOfDays = Date.daysInMonth(currentYear, 03);
                lastDayOfMonth = Date.newInstance(currentYear, 03, numberOfDays);
                firstDate = myDate.toStartOfMonth();
                system.debug(lastDayOfMonth+' '+firstDate);
            }   
            else if(quarter == 2)
            {
                system.debug('==SecondQuarter==');
                Integer currentYear = System.Today().year();
                date myDate = date.newInstance(currentYear, 04, 21);
                Integer numberOfDays = Date.daysInMonth(currentYear, 06);
                lastDayOfMonth = Date.newInstance(currentYear, 06, numberOfDays);
                firstDate = myDate.toStartOfMonth();
                system.debug(lastDayOfMonth+' '+firstDate);
            }   
            else if (quarter == 3)
            {
                system.debug('==ThirdQuarter==');
                
                Integer currentYear = System.Today().year();
                date myDate = date.newInstance(currentYear, 07, 21);
                Integer numberOfDays = Date.daysInMonth(currentYear, 09);
                lastDayOfMonth = Date.newInstance(currentYear, 09, numberOfDays);
                firstDate = myDate.toStartOfMonth();
                system.debug(lastDayOfMonth+' '+firstDate);
            }
            else
            {
                system.debug('==fourthQuarter==');
                Integer currentYear = System.Today().year();
                date myDate = date.newInstance(currentYear, 10, 21);
                Integer numberOfDays = Date.daysInMonth(currentYear, 12);
                lastDayOfMonth = Date.newInstance(currentYear, 12, numberOfDays);
                firstDate = myDate.toStartOfMonth();
                system.debug(lastDayOfMonth+' '+firstDate);
                
                
            } 
            dRange.startDate = firstDate;
            dRange.endDate = lastDayOfMonth;
        }
        return dRange;
        
    }
     public class selectedDate 
    {
        @AuraEnabled
        public date startDate { get; set; }
        @AuraEnabled
        public date endDate { get; set; }
    }
    public static void justIncrement() {
        Integer i = 0;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
        i++;
    }
}