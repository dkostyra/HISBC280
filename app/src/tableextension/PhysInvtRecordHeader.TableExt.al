tableextension 50100 "HISPhys.Invt.Record Header" extends "Phys. Invt. Record Header"
{
    fields
    {
        field(50002; "HISResponsible Resource No."; Code[20])
        {
            Caption = 'Responsible Resource No.';
            DataClassification = CustomerContent;
            TableRelation = Resource."No.";

            trigger OnValidate()
            begin
                CalcFields("HISResponsible Resource Name");
            end;
        }
        field(50003; "HISResponsible Resource Name"; Text[100])
        {
            CalcFormula = lookup(Resource.Name where("No." = field("HISResponsible Resource No.")));
            Caption = 'Responsible Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50004; "HISRecording Resource No."; Code[20])
        {
            Caption = 'Recording Resource No.';
            DataClassification = CustomerContent;
            TableRelation = Resource."No.";

            trigger OnValidate()
            begin
                CalcFields("HISRecording Resource Name");
            end;
        }
        field(50005; "HISRecording Resource Name"; Text[100])
        {
            CalcFormula = lookup(Resource.Name where("No." = field("HISRecording Resource No.")));
            Caption = 'Recording Resource Name';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}