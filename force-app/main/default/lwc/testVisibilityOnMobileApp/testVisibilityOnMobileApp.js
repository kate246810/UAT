import { LightningElement, track } from 'lwc';

export default class TestVisibilityOnMobileApp extends LightningElement {
    @track isBrowser = false;
    @track showWelcome = false;

    connectedCallback() {
        const userAgent = window.navigator.userAgent.toLowerCase();
        this.isBrowser = userAgent.includes('salesforce') ? true : false;

        if(this.isBrowser){
            const hasSeenWelcome = localStorage.getItem('hasSeenWelcome');
            // alert(hasSeenWelcome);
            // alert(hasSeenWelcome);
            if (!hasSeenWelcome) {
                // First time opening the app; show the welcome page
                this.showWelcome = true;

                // Set the "hasSeenWelcome" flag in localStorage
                localStorage.setItem('hasSeenWelcome', 'true');
            }
        }
    } 
}