import { LightningElement, api } from 'lwc';
export default class CFSuiteFlowDisplayLabelWithSubline extends LightningElement {
@api labelField;
@api subline;
@api isRequired;
}