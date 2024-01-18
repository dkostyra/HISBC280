tableextension 50123 HIStableextension50123 extends "Posted Phys. Invt. Rec. Header"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS098  2020-08-19  DAKO    100056876    New Fields "Responsible Resource No.", "Responsible Resource Name", Recording Resource No.", "Recorded Resource Name"
    fields
    {
        field(50002; "HISResponsible Resource No."; Code[20])
        {
            Caption = 'Responsible Resource No.';
            DataClassification = ToBeClassified;
            Editable = false;
            TableRelation = Resource."No.";
        }
        field(50003; "HISResponsible Resource Name"; Text[100])
        {
            CalcFormula = Lookup (Resource.Name WHERE ("No." = FIELD ("Responsible Resource No.")));
            Caption = 'Responsible Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50004; "HISRecording Resource No."; Code[20])
        {
            Caption = 'Recording Resource No.';
            DataClassification = ToBeClassified;
            Editable = false;
            TableRelation = Resource."No.";
        }
        field(50005; "HISRecording Resource Name"; Text[100])
        {
            CalcFormula = Lookup (Resource.Name WHERE ("No." = FIELD ("Recording Resource No.")));
            Caption = 'Recording Resource Name';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}

