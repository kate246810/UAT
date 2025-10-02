import { LightningElement, api } from 'lwc';
import { FlowNavigationFinishEvent, FlowNavigationNextEvent } from 'lightning/flowSupport';
export default class CFSuiteFlowButtonBar extends LightningElement {
 @api nextActionButton;
 @api nextActionButtonLabel;
 @api homeButton;
 @api homeButtonLabel;
 @api disableButton;
 @api disableButtonLabel;

    handleNext() {

        this.dispatchEvent(new FlowNavigationNextEvent());
    
}
    handleHome(event) {
       window.location.href = '/cfsuite/s/requests';
}
}