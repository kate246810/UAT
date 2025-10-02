import { LightningElement, track, wire } from 'lwc';
import { NavigationMixin } from 'lightning/navigation';
import getAllPicklistValues from '@salesforce/apex/NewsletterController.getAllPicklistValues';
import getCommunityUserAccountPicklist from '@salesforce/apex/NewsletterController.getCommunityUserAccountPicklist';
import updateCommunityEngagementList from '@salesforce/apex/NewsletterController.updateCommunityEngagementList';

export default class NewsletterPreferences extends NavigationMixin(LightningElement) {
    @track isHomePage = true;
    @track newslettersData = [];
    allTopics = []; // All picklist values
    selectedTopics = []; // Topics that are selected from the account

    connectedCallback() {
        const currentUrl = window.location.href;
        this.isHomePage = !currentUrl.includes('newsletter-preferences');
        console.log('Current URL: ', currentUrl);
        console.log('Is Homepage: ', this.isHomePage);
    }

    // Fetch all picklist values
    @wire(getAllPicklistValues)
    wiredAllPicklistValues({ error, data }) {
        if (data) {
            console.log('Received all picklist values from Apex:', data);
            this.allTopics = data.map(item => item.label); // Get the label of each picklist value
            this.initializeNewslettersData();
        } else if (error) {
            console.error('Error fetching all picklist values:', error);
        }
    }

    // Fetch the selected picklist values for the user's account
    @wire(getCommunityUserAccountPicklist)
    wiredAccountData({ error, data }) {
        if (data) {
            console.log('Received selected picklist data from Apex:', data);
            this.selectedTopics = data ? data.split(';') : [];
            this.initializeNewslettersData();
        } else if (error) {
            console.error('Error fetching account picklist values:', error);
        }
    }

    // Initialize the newsletters data with all topics and set subscription status
    initializeNewslettersData() {
        if (this.allTopics.length === 0) {
            return;
        }

        // Ensure that newslettersData is created using all topics and subscription status
        this.newslettersData = this.allTopics.map((topic, index) => ({
            id: index + 1,
            title: topic,
            description: this.getDescriptionForTopic(topic),
            isSubscribed: this.selectedTopics.includes(topic) // true if selected, otherwise false
        }));
        console.log('Initialized newsletters data:', this.newslettersData);
    }

    getDescriptionForTopic(topic) {
        // Define descriptions for each topic
        const descriptions = {
            "Yoga Classes": "This is where the newsletter description should go.",
            "How to become Ironman worksho": "This is where the newsletter description should go.",
            "Tegan's CommEng List": "This is where the newsletter description should go."
        };
        return descriptions[topic] || 'This is where the newsletter description should go';
    }

    handleManagePreferences() {
        console.log('Navigating to manage preferences page');
        this[NavigationMixin.Navigate]({
            type: 'standard__webPage',
            attributes: {
                url: '/s/newsletter-preferences'  
            }
        });
    }

    get computedNewsletters() {
        return this.newslettersData.map(newsletter => ({
            ...newsletter,
            subscriptionText: newsletter.isSubscribed ? 'On' : 'Off',
            subscriptionClass: newsletter.isSubscribed ? 'subscription-on' : 'subscription-off'
        }));
    }

    handleSubscriptionToggle(event) {
        const newsletterId = event.target.dataset.id;
        const selectedNewsletter = this.newslettersData.find(newsletter => newsletter.id === parseInt(newsletterId, 10));

        if (selectedNewsletter) {
            // Toggle the subscription status
            selectedNewsletter.isSubscribed = !selectedNewsletter.isSubscribed;
            console.log('Toggling subscription for:', selectedNewsletter.title);

            // Update the list of selected topics based on the new subscription state
            this.selectedTopics = this.newslettersData
                .filter(newsletter => newsletter.isSubscribed)
                .map(newsletter => newsletter.title);

            // Update the backend to reflect the new subscription state
            updateCommunityEngagementList({ selectedValues: this.selectedTopics })
                .then(() => {
                    console.log('Successfully updated Community_Engagement_List__c in the backend');
                })
                .catch(error => {
                    console.error('Error updating account picklist:', error);
                });
        }
    }
}