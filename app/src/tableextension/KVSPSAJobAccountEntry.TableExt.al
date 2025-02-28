tableextension 50208 "HISKVSPSA Job Account Entry" extends "KVSPSA Job Account Entry"
{
    [InherentPermissions(PermissionObjectType::TableData, Database::HISJobAccountEntryAdd, 'IM')]
    procedure GetAdditionEntry(var JobAccountEntryAdd: Record HISJobAccountEntryAdd);
    var
        OldJobAccountEntryAdd: Record HISJobAccountEntryAdd;
    begin
        if not JobAccountEntryAdd.Get(Rec."Entry No.") then begin
            JobAccountEntryAdd.Init();
            JobAccountEntryAdd.EntryNo := Rec."Entry No.";
            JobAccountEntryAdd.Insert(false);
        end else
            OldJobAccountEntryAdd := JobAccountEntryAdd;
        JobAccountEntryAdd.JobNo := Rec."Job No.";
        JobAccountEntryAdd.Date := Rec.Date;
        JobAccountEntryAdd.JobBudgetName := Rec."Job Budget Name";
        JobAccountEntryAdd.Active := Rec.Active;
        JobAccountEntryAdd.JobAccountNo := Rec."Job Account No.";
        JobAccountEntryAdd.SalesJobAccountNo := Rec."Sales Job Account No.";
        JobAccountEntryAdd.GlobalDimension1Code := Rec."Global Dimension 1 Code";
        JobAccountEntryAdd.GlobalDimension2Code := Rec."Global Dimension 2 Code";

        if Format(OldJobAccountEntryAdd) <> Format(JobAccountEntryAdd) then
            JobAccountEntryAdd.Modify(false);
    end;

    [InherentPermissions(PermissionObjectType::TableData, Database::HISJobAccountEntryAdd, 'D')]
    internal procedure DeleteAdditionEntry()
    var
        JobAccountEntryAdd: Record HISJobAccountEntryAdd;
    begin
        JobAccountEntryAdd.Reset();
        JobAccountEntryAdd.SetRange(EntryNo, Rec."Entry No.");
        JobAccountEntryAdd.DeleteAll(true);
    end;

    internal procedure GetGeneralProductPostingGroup(): Code[20]
    var
        GLAccount: Record "G/L Account";
        Item: Record Item;
        KVSPSAWorkPackage: Record "KVSPSAWork Package";
        Resource: Record Resource;
        ResourceGroup: Record "Resource Group";
    begin
        if Rec."No." = '' then
            exit;
        case Rec.Type of
            Enum::KVSPSAJobAccountEntryType::"G/L Account":
                begin
                    GLAccount.Get(Rec."No.");
                    GLAccount.TestField("Gen. Prod. Posting Group");
                    exit(GLAccount."Gen. Prod. Posting Group");
                end;
            Enum::KVSPSAJobAccountEntryType::"Group (Resource)":
                begin
                    ResourceGroup.Get(Rec."No.");
                    ResourceGroup.TestField(KVSPSAGenProductPostingGroup);
                    exit(ResourceGroup.KVSPSAGenProductPostingGroup);
                end;
            Enum::KVSPSAJobAccountEntryType::Resource:
                begin
                    Resource.Get(Rec."No.");
                    Resource.TestField("Gen. Prod. Posting Group");
                    exit(Resource."Gen. Prod. Posting Group");
                end;
            Enum::KVSPSAJobAccountEntryType::Item:
                begin
                    Item.Get(Rec."No.");
                    Item.TestField("Gen. Prod. Posting Group");
                    exit(Item."Gen. Prod. Posting Group");
                end;
            Enum::KVSPSAJobAccountEntryType::"Work Package":
                begin
                    KVSPSAWorkPackage.Get(Rec."No.");
                    exit(KVSPSAWorkPackage.GetGeneralProductPostingGroup());
                end;
            else
                Rec.FieldError(Type);
        end;
    end;
}
