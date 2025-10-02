import { LightningElement, track} from 'lwc';
import customWhiteLogo from '@salesforce/resourceUrl/CustomWhiteLogo';  // Import static resource

export default class MobileWelcomeScreen extends LightningElement {
    @track isBrowser = false;
    isModalOpen = true; // Initial state: modal is closed
    logoUrl = customWhiteLogo;  // Set the logo URL to the imported static resource

    connectedCallback(){
        const userAgent = window.navigator.userAgent.toLowerCase();
        this.isBrowser = userAgent.includes('salesforce') ? true : false;
        if (this.isModalOpen) {
            setTimeout(() => {
                this.isModalOpen = false;
            }, 3000);
        } 
    }

}