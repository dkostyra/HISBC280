#pragma warning disable AL0432 // TODO: - Delete after Migration
tableextension 50123 "HISPostedPhysInvtRecHeader" extends "Posted Phys. Invt. Rec. Header"
#pragma warning restore AL0432 // TODO: - Delete after Migration
{
    fields
    {
        field(50002; "HISResponsible Resource No."; Code[20])
        {
            Caption = 'Responsible Resource No.';
            DataClassification = CustomerContent;
            Editable = false;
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
        field(50004; "HISRecording Resource No."; Code[20])
        {
            Caption = 'Recording Resource No.';
            DataClassification = CustomerContent;
            Editable = false;
            TableRelation = Resource."No.";
            ObsoleteReason = 'HIS PhysInvtDocumentsInW1';
            ObsoleteState = Pending;
            ObsoleteTag = '15.0';
        }
        field(50005; "HISRecording Resource Name"; Text[100])
        {
            CalcFormula = lookup(Resource.Name where("No." = field("HISRecording Resource No.")));
            Caption = 'Recording Resource Name';
            Editable = false;
            FieldClass = FlowField;
            ObsoleteReason = 'HIS PhysInvtDocumentsInW1';
            ObsoleteState = Pending;
            ObsoleteTag = '15.0';
        }
    }
}
