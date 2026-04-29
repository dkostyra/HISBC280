table 50103 "HISAudit Cue"
{
    Caption = 'Audit Cue';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
        }
        field(2; "Open Audits"; Integer)
        {
            CalcFormula = count("HISAudit Header" where(Status = const(Open),
                                                         "Responsible Resource No." = field("User Resource No.")));
            Caption = 'Open Audits';
            FieldClass = FlowField;
        }
        field(3; "Released Audits"; Integer)
        {
            CalcFormula = count("HISAudit Header" where(Status = const(Released),
                                                         "Responsible Resource No." = field("User Resource No.")));
            Caption = 'Released Audits';
            FieldClass = FlowField;
        }
        field(4; "User Resource No."; Code[20])
        {
            Caption = 'User Resource No.';
            FieldClass = FlowFilter;
        }
    }

    keys
    {
        key(Key1; "Primary Key")
        {
            Clustered = true;
        }
    }

    trigger OnInsert()
    begin
        SetUserResourceNo();
    end;


    local procedure SetUserResourceNo()
    var
        UserSetup: Record "User Setup";
    begin
        if UserSetup.Get(UserId) then
            Rec.SetRange("User Resource No.", UserSetup."KVSPSAResource No.");
    end;
}
