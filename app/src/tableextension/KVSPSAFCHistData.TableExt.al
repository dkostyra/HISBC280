#pragma warning disable AL0432 // RollingPlanning
tableextension 50166 "HISKVSPSAFC Hist. Data" extends "KVSPSAFC Hist. Data"
#pragma warning restore AL0432
{
    fields
    {
        field(50600; HISJobForecastDetailLineNo; Integer)
        {
            Caption = 'Job Forecast Detail Line No.';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50601; "HISBudget Line No."; Integer)
        {
            Caption = 'Budget Line No.';
            DataClassification = CustomerContent;
            Editable = false;
        }
    }

    [InherentPermissions(PermissionObjectType::TableData, Database::HISFCHistDataAdd, 'IM')]
    procedure GetAdditionEntry(var FCHistDataAdd: Record HISFCHistDataAdd);
    var
        OldFCHistDataAdd: Record HISFCHistDataAdd;
    begin
        if not FCHistDataAdd.Get(Rec."Entry No.") then begin
            FCHistDataAdd.Init();
            FCHistDataAdd.EntryNo := Rec."Entry No.";
            FCHistDataAdd.Insert(false);
        end else
            OldFCHistDataAdd := FCHistDataAdd;
        FCHistDataAdd.TableNo := Rec."Table No.";
        FCHistDataAdd.JobForecastNo := Rec."Job Forecast No.";
        FCHistDataAdd.JobForecastLineNo := Rec."Job Forecast Line No.";
        FCHistDataAdd.JobForecastDetailLineNo := Rec.HISJobForecastDetailLineNo;
        FCHistDataAdd.BudgetLineNo := Rec."HISBudget Line No.";

        if Format(OldFCHistDataAdd) <> Format(FCHistDataAdd) then
            FCHistDataAdd.Modify(false);
    end;

    [InherentPermissions(PermissionObjectType::TableData, Database::HISFCHistDataAdd, 'D')]
    internal procedure DeleteAdditionEntry()
    var
        FCHistDataAdd: Record HISFCHistDataAdd;
    begin
        FCHistDataAdd.Reset();
        FCHistDataAdd.SetRange(EntryNo, Rec."Entry No.");
        FCHistDataAdd.DeleteAll(true);
    end;
}
