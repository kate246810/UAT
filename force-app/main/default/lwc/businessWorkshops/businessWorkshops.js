import { LightningElement, api } from 'lwc';

export default class BusinessWorkshops extends LightningElement {
    @api records = [];

    get formattedRecords() {
        return this.records.map(record => {
            let startDate = '';
            let startTime = '';
            let endDate = '';
            let endTime = '';
            let eventUrl = ''; // Event URL field

            // Date formatting options for Australian format (e.g., 21 Sep 2024)
            const options = { day: 'numeric', month: 'short', year: 'numeric' };

            // Formatting start date and time
            if (record.eb4sf__Start_Local_Literal__c) {
                console.log('Original Start DateTime:', record.eb4sf__Start_Local_Literal__c);
                const [startDatePart, startTimePart] = record.eb4sf__Start_Local_Literal__c.split('T');
                 console.log('Split Start Date:', startDatePart, 'Start Time:', startTimePart);

                const dateObject = new Date(startDatePart);
                startDate = new Intl.DateTimeFormat('en-AU', options).format(dateObject);
                console.log('Formatted Start Date:', startDate);

                // Format time to 12-hour format with AM/PM
                if (startTimePart) {
                    startTime = this.formatTo12Hour(startTimePart);
                    console.log('Formatted Start Time:', startTime);
                }
            }

            // Formatting end date and time
            if (record.eb4sf__End_Local_Literal__c) {
                console.log('Original End DateTime:', record.eb4sf__End_Local_Literal__c);
                const [endDatePart, endTimePart] = record.eb4sf__End_Local_Literal__c.split('T');
                console.log('Split End Date:', endDatePart, 'End Time:', endTimePart);

                const dateObject = new Date(endDatePart);
                endDate = new Intl.DateTimeFormat('en-AU', options).format(dateObject);
                console.log('Formatted End Date:', endDate);

                // Format time to 12-hour format with AM/PM
                if (endTimePart) {
                    endTime = this.formatTo12Hour(endTimePart);
                    console.log('Formatted End Time:', endTime);
                }
            }

            // Getting the event URL
            if (record.eb4sf__Event_URL__c) {
                eventUrl = record.eb4sf__Event_URL__c;
                 console.log('Event URL:', eventUrl);
            }

            return {
                ...record,
                startDate,
                startTime,
                endDate,
                endTime,
                eventUrl // Add eventUrl to the record object
            };
        });
    }

    // Helper method to format time in 12-hour format with AM/PM
    formatTo12Hour(timeString) {
        console.log('Original Time String:', timeString);
        let [hours, minutes] = timeString.substring(0, 5).split(':');
        let period = 'AM';

        hours = parseInt(hours, 10);
        console.log('Parsed Hours:', hours, 'Minutes:', minutes);

        if (hours >= 12) {
            period = 'PM';
            if (hours > 12) {
                hours -= 12;
            }
        } else if (hours === 0) {
            hours = 12; // Midnight edge case
        }

        return `${hours}:${minutes} ${period}`;
    }
}