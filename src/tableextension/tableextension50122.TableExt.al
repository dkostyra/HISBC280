tableextension 50122 HIStableextension50122 extends "Post. Phys. Invt. Order Header"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS098  2020-08-19  DAKO    100056876Cor New Fields "Responsible Resource No.", "Responsible Resource Name"
    fields
    {

        //Unsupported feature: Property Modification (Data type) on ""User ID"(Field 63)".

        field(50002; "HISResponsible Resource No."; Code[20])
        {
            Caption = 'Responsible Resource No.';
            DataClassification = ToBeClassified;
            TableRelation = Resource."No.";
        }
        field(50003; "HISResponsible Resource Name"; Text[100])
        {
            CalcFormula = Lookup(Resource.Name WHERE("No." = FIELD("HISResponsible Resource No.")));
            Caption = 'Responsible Name';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}

