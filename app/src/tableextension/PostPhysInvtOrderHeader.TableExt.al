#pragma warning disable AL0432 // TODO: - Delete after Migration
tableextension 50122 "HISPost.Phys.Invt.Order Header" extends "Post. Phys. Invt. Order Header"
#pragma warning restore AL0432 // TODO: - Delete after Migration
{
    fields
    {

        field(50002; "HISResponsible Resource No."; Code[20])
        {
            Caption = 'Responsible Resource No.';
            DataClassification = CustomerContent;
            TableRelation = Resource."No.";
            ObsoleteReason = 'HIS PhysInvtDocumentsInW1';
            ObsoleteState = Pending;
            ObsoleteTag = '15.0';
        }
        field(50003; "HISResponsible Resource Name"; Text[100])
        {
            CalcFormula = lookup(Resource.Name where("No." = field("HISResponsible Resource No.")));
            Caption = 'Responsible Name';
            Editable = false;
            FieldClass = FlowField;
            ObsoleteReason = 'HIS PhysInvtDocumentsInW1';
            ObsoleteState = Pending;
            ObsoleteTag = '15.0';
        }
    }
}