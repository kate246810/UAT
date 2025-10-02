import { LightningElement, api } from 'lwc';
export default class cFSuiteFlowContactInformation extends LightningElement {
    @api inputValue1;
    @api labelValue1 = '';
    @api inputValue2;
    @api labelValue2 = '';
    @api inputValue3;
    @api labelValue3 = '';

 connectedCallback() {
      const scrollOptions = {
        left: 0,
        top: 0,
        behavior: 'smooth'
    }
    window.scrollTo(scrollOptions);
 }
}