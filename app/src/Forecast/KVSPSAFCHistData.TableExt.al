#pragma warning disable AL0432 // TODO: - // ToDo : Forecast
tableextension 50166 "HISKVSPSAFC Hist. Data" extends "KVSPSAFC Hist. Data"
#pragma warning restore AL0432 // TODO: - // ToDo : Forecast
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

    [InherentPermissions(PermissionObjectType::TableData, Database::HISFCHistDataAdd, 'D')]
    internal procedure DeleteAdditionEntry()
    var
        FCHistDataAdd: Record HISFCHistDataAdd;
    begin
        FCHistDataAdd.Reset();
        FCHistDataAdd.SetRange(EntryNo, Rec."Entry No.");
        FCHistDataAdd.Delete(true);
    end;

    [InherentPermissions(PermissionObjectType::TableData, Database::HISFCHistDataAdd, 'IM')]
    internal procedure GetAdditionEntry(var FCHistDataAdd: Record HISFCHistDataAdd);
    begin
        if not FCHistDataAdd.Get(Rec."Entry No.") then begin
            FCHistDataAdd.Init();
            FCHistDataAdd.EntryNo := Rec."Entry No.";
            FCHistDataAdd.Insert(false);
        end;
        FCHistDataAdd.TableNo := Rec."Table No.";
        FCHistDataAdd.JobForecastNo := Rec."Job Forecast No.";
        FCHistDataAdd.JobForecastLineNo := Rec."Job Forecast Line No.";
        FCHistDataAdd.JobForecastDetailLineNo := Rec.HISJobForecastDetailLineNo;
        FCHistDataAdd.BudgetLineNo := Rec."HISBudget Line No.";
        FCHistDataAdd.Modify(false);
    end;
}
