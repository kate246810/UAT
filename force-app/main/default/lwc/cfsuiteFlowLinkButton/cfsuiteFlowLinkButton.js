import { LightningElement, api } from 'lwc';
import { NavigationMixin } from 'lightning/navigation';

export default class FlowLinkButton extends NavigationMixin(LightningElement) {
    @api buttonLabel = 'Open';
    @api destinationUrl;              // required in flow config
    @api openInNewTab = false;
    @api variant = 'brand';           // brand, neutral, brand-outline, destructive, success, base
    @api disabled = false;
    @api iconName;                    // e.g. 'utility:forward'
    @api iconPosition = 'left';       // left | right
    @api renderAs = 'button';         // button | link

    get isLink() {
        return (this.renderAs || 'button').toLowerCase() === 'link';
    }

    get computedTarget() {
        return this.openInNewTab ? '_blank' : '_self';
    }

    handleClick() {
        if (!this.destinationUrl || this.disabled) return;
        const url = this.destinationUrl.trim();

        if (this.openInNewTab) {
            // Always allowed from a click handler
            window.open(url, '_blank');
            return;
        }

        // In-tab navigation
        this[NavigationMixin.Navigate]({
            type: 'standard__webPage',
            attributes: { url }
        });
    }
}