import { LightningElement } from 'lwc';
import communityLoginURL from '@salesforce/label/c.communityLoginURL';  // Store Community URL in Custom Label

export default class redirectToLogin extends LightningElement {
    handleButtonClick() {
        const startURL = encodeURIComponent('/s/polaris-centre-services-application'); // Replace with the desired URL
        const loginURL = `${communityLoginURL}?startURL=${startURL}`;
        window.location.href = loginURL;
    }
}