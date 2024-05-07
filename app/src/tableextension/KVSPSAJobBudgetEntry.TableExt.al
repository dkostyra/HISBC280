tableextension 50204 "HISKVSPSA Job Budget Entry" extends "KVSPSA Job Budget Entry"
{
    [InherentPermissions(PermissionObjectType::TableData, Database::HISJobBudgetEntryAdd, 'D')]
    internal procedure DeleteAdditionEntry()
    var
        JobBudgetEntryAdd: Record HISJobBudgetEntryAdd;
    begin
        JobBudgetEntryAdd.Reset();
        JobBudgetEntryAdd.SetRange(EntryNo, Rec."Entry No.");
        JobBudgetEntryAdd.Delete(true);
    end;

    [InherentPermissions(PermissionObjectType::TableData, Database::HISJobBudgetEntryAdd, 'IM')]
    internal procedure GetAdditionEntry(var JobBudgetEntryAdd: Record HISJobBudgetEntryAdd);
    begin
        if not JobBudgetEntryAdd.Get(Rec."Entry No.") then begin
            JobBudgetEntryAdd.Init();
            JobBudgetEntryAdd.EntryNo := Rec."Entry No.";
            JobBudgetEntryAdd.Insert(false);
        end;
        JobBudgetEntryAdd.JobNo := Rec."Job No.";
        JobBudgetEntryAdd.JobBudgetName := Rec."Job Budget Name";
        JobBudgetEntryAdd.VersionNo := Rec."Version No.";
        JobBudgetEntryAdd.PSPLineNo := Rec."PSP Line No.";
        JobBudgetEntryAdd.LineNo := Rec."Line No.";
        JobBudgetEntryAdd.SalesBudget := Rec."Sales Budget";
        JobBudgetEntryAdd.Modify(false);
    end;
}
