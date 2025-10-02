import { LightningElement, api } from 'lwc';
export default class cFSuiteFlowDisplayReadOnlyText extends LightningElement {
@api labelField = 'Default Label Field';
@api isError;
@api isInformation;
@api isInformationWithInfo;
@api isInformationWithMargin;
@api isDescription;
@api isTip;
@api isTitle;
@api labelType;

}