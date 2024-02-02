tableextension 50102 HIStableextension50102 extends "Pstd. Phys. Invt. Record Hdr"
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
            Description = 'HIS';
            Editable = false;
            TableRelation = Resource."No.";

            trigger OnValidate()
            begin
                CalcFields("HISResponsible Resource Name");
            end;
        }
        field(50003; "HISResponsible Resource Name"; Text[100])
        {
            CalcFormula = Lookup(Resource.Name WHERE("No." = FIELD("HISResponsible Resource No.")));
            Caption = 'Responsible Name';
            Description = 'HIS';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50004; "HISRecording Resource No."; Code[20])
        {
            Caption = 'Recording Resource No.';
            DataClassification = ToBeClassified;
            Description = 'HIS';
            Editable = false;
            TableRelation = Resource."No.";

            trigger OnValidate()
            begin
                CalcFields("HISRecording Resource Name");
            end;
        }
        field(50005; "HISRecording Resource Name"; Text[100])
        {
            CalcFormula = Lookup(Resource.Name WHERE("No." = FIELD("HISRecording Resource No.")));
            Caption = 'Recording Resource Name';
            Description = 'HIS';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}

