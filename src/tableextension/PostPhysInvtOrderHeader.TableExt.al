tableextension 50122 "HISPost.Phys.Invt.Order Header" extends "Post. Phys. Invt. Order Header"
{
    fields
    {

        field(50002; "HISResponsible Resource No."; Code[20])
        {
            Caption = 'Responsible Resource No.';
            DataClassification = CustomerContent;
            TableRelation = Resource."No.";
        }
        field(50003; "HISResponsible Resource Name"; Text[100])
        {
            CalcFormula = lookup(Resource.Name where("No." = field("HISResponsible Resource No.")));
            Caption = 'Responsible Name';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}
