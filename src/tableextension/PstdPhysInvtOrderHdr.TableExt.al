tableextension 50101 "HISPstd.Phys.Invt.Order Hdr" extends "Pstd. Phys. Invt. Order Hdr"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS098  2020-08-19  DAKO    100056876Cor New Fields "Responsible Resource No.", "Responsible Resource Name"
    fields
    {
        field(50002; "HISResponsible Resource No."; Code[20])
        {
            Caption = 'Responsible Resource No.';
            DataClassification = CustomerContent;
            Description = 'HIS';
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
            Description = 'HIS';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}
