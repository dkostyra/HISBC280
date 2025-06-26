table 50055 HISMigrationTags
{
    Caption = 'MigrationTags';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(2; "Tag Name"; Text[250])
        {
            Caption = 'Tag Name';
        }
        field(3; Company; Text[100])
        {
            Caption = 'Company';
        }
        field(4; Processed; Boolean)
        {
            Caption = 'Processed';
        }
        field(5; "Output Message"; Text[250])
        {
            Caption = 'Output Message';
        }
        field(6; Execute; Boolean)
        {
            Caption = 'Execute';
            InitValue = true;
        }
        field(7; FunctionCall; Text[100])
        {
            Caption = 'FunctionCall';
        }

    }
    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
    }
    internal procedure InsertTag(TagName: Text[100]; FuncCall: Text[100]; IsGlobal: Boolean)
    var
        MigTag: Record HISMigrationTags;
        NextEntryNo: Integer;
    begin
        MigTag.SetRange("FunctionCall", FuncCall);
        if not MigTag.IsEmpty then
            exit;
        MigTag.Reset();
        if MigTag.FindLast() then
            NextEntryNo := MigTag."Entry No." + 1
        else
            NextEntryNo := 1;

        MigTag.Init();
        MigTag."Entry No." := NextEntryNo;
        MigTag."Tag Name" := TagName;
        MigTag.FunctionCall := FuncCall;
        if not IsGlobal then
            MigTag.Company := CopyStr(CompanyName, 1, MaxStrLen(MigTag.Company));
        MigTag.Insert(true);
    end;

    internal procedure UpdateTag(FuncCall: Text; OutputMsg: Text[250])
    MigTag: Record HISMigrationTags;
    begin
        MigTag.SetRange(FunctionCall, FuncCall);
        if MigTag.FindFirst() then begin
            MigTag.Processed := true;
            MigTag."Output Message" := OutputMsg;
            MigTag.Execute := false;
            MigTag.Modify();
        end;
        MigTag.SetRange(FunctionCall);
    end;
}
