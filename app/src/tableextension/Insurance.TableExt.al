tableextension 50092 "HISInsurance" extends Insurance
{
    fields
    {
        modify("Insurance Vendor No.")
        {
            trigger OnAfterValidate()
            begin
                Rec.calcfields("HISInsurance Vendor Name");
            end;
        }
        field(50000; "HISScope of Coverage Code"; Code[20])
        {
            Caption = 'Scope of Coverage Code';
            DataClassification = CustomerContent;
            TableRelation = "HISInsurance Scope of Coverage".Code;
        }
        field(50001; "HISPeriod of Notice"; DateFormula)
        {
            Caption = 'Period of Notice';
            DataClassification = CustomerContent;
        }
        field(50002; HISScopeofCoverageDescription; Text[250])
        {
            Caption = 'Scope of Coverage Description';
            DataClassification = CustomerContent;
        }
        field(50003; HISInsuranceBrokerContactNo; Code[20])
        {
            Caption = 'Insurance Broker Contact No.';
            DataClassification = CustomerContent;
            TableRelation = Contact."No.";

            trigger OnValidate()
            begin
                Rec.Calcfields("HISInsurance Broker Name");
            end;
        }
        field(50004; "HISInsurance Broker Name"; Text[100])
        {
            CalcFormula = lookup(Contact.Name where("No." = field(HISInsuranceBrokerContactNo)));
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

            trigger OnValidate()
            begin
                Rec.Calcfields("HISResponsible Resource Name");
            end;
        }
        field(50008; "HISInsurance Vendor Name"; Text[100])
        {
            CalcFormula = lookup(Vendor.Name where("No." = field("Insurance Vendor No.")));
            Caption = 'Insurance Vendor Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50009; "HISResponsible Resource Name"; Text[100])
        {
            CalcFormula = lookup(Resource.Name where("No." = field("HISResponsible Resource No.")));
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

            trigger OnValidate()
            begin
                Rec.Calcfields("HISPolicyholder Name");
            end;
        }
        field(50013; "HISPolicyholder Name"; Text[100])
        {
            CalcFormula = lookup(Contact.Name where("No." = field(HISPolicyholder)));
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
