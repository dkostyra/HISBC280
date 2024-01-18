tableextension 50092 HIStableextension50092 extends Insurance
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS370  2021-12-16  DAKO    200062997    New Fields
    //                                              - 50000Scope of Coverage Code
    //                                              - 50001Period of Notice
    //                                              - 50002Scope of Coverage Description
    //                                              - 50003Insurance Broker Contact No.
    //                                              - 50004Insurance Broker Name
    //                                              - 50005Transaction No. Broker
    //                                              - 50006Necessary Messages
    //                                              - 50007Responsible Resource No.
    //                                              - 50008  Insurance Vendor Name
    // 002 HIS     2022-05-12  DAKO    Merge        New Fields 50009..50014
    fields
    {
        field(50000; "HISScope of Coverage Code"; Code[20])
        {
            Caption = 'Scope of Coverage Code';
            DataClassification = CustomerContent;
            TableRelation = "Insurance Scope of Coverage".Code;
        }
        field(50001; "HISPeriod of Notice"; DateFormula)
        {
            Caption = 'Period of Notice';
            DataClassification = CustomerContent;
        }
        field(50002; "HISScope of Coverage Description"; Text[250])
        {
            Caption = 'Scope of Coverage Description';
            DataClassification = CustomerContent;
        }
        field(50003; "HISInsurance Broker Contact No."; Code[20])
        {
            Caption = 'Insurance Broker Contact No.';
            DataClassification = CustomerContent;
            TableRelation = Contact."No.";
        }
        field(50004; "HISInsurance Broker Name"; Text[100])
        {
            CalcFormula = Lookup (Contact.Name WHERE ("No." = FIELD ("Insurance Broker Contact No.")));
            Caption = 'Insurance Broker Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50005; "HISTransaction No. Broker"; Text[100])
        {
            Caption = 'Transaction No. of the Broker';
            DataClassification = CustomerContent;
        }
        field(50006; "HISNecessary Messages"; Text[250])
        {
            Caption = 'Necessary Messages';
            DataClassification = CustomerContent;
        }
        field(50007; "HISResponsible Resource No."; Code[20])
        {
            Caption = 'Responsible Resource No.';
            DataClassification = CustomerContent;
            TableRelation = Resource."No.";
        }
        field(50008; "HISInsurance Vendor Name"; Text[100])
        {
            CalcFormula = Lookup (Vendor.Name WHERE ("No." = FIELD ("Insurance Vendor No.")));
            Caption = 'Insurance Vendor Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50009; "HISResponsible Resource Name"; Text[100])
        {
            CalcFormula = Lookup (Resource.Name WHERE ("No." = FIELD ("Responsible Resource No.")));
            Caption = 'Responsible Resource Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50010; "HISTime of Message"; Date)
        {
            Caption = 'Time of Message';
            DataClassification = CustomerContent;
        }
        field(50011; HISStatus; Option)
        {
            Caption = 'Status';
            DataClassification = CustomerContent;
            OptionCaption = 'active,inactive,canceled on expiry date';
            OptionMembers = active,inactive,"canceled on expiry date";
        }
        field(50012; HISPolicyholder; Code[20])
        {
            Caption = 'Policyholder';
            DataClassification = CustomerContent;
            TableRelation = Contact."No.";
        }
        field(50013; "HISPolicyholder Name"; Text[100])
        {
            CalcFormula = Lookup (Contact.Name WHERE ("No." = FIELD (Policyholder)));
            Caption = 'Policyholder Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50014; "HISTime of Message Text"; Text[80])
        {
            Caption = 'Time of Message Text';
            DataClassification = CustomerContent;
        }
    }
}

