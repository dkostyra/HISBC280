codeunit 50616 HISTimeSheetTravelExpensesMgt
{
    var
        C_KVS_MultipleTEEmplFoundErr: Label 'There are multiple TE Employees with %1 = %2. This is not valid.';
        C_KVS_NoTEEmplFoundErr: Label 'No TE Employee with %1 %2 found.';

    internal procedure CreateAndOpenTEAccount(var TimeSheetHeaderVar: Record "Time Sheet Header")
    var
        TEAccount: Record "CRK Account";
        TEEmployeeNoLoc: Code[20];
    begin
        // Call from Time Sheet Pages

        TimeSheetHeaderVar.TestField("Starting Date");
        TimeSheetHeaderVar.TestField("Ending Date");
        TimeSheetHeaderVar.TestField("Resource No.");
        Clear(TEAccount);

        TEEmployeeNoLoc := GetTeEmployeeNoFromResNo(TimeSheetHeaderVar."Resource No.");

        if not FindOpenTEAccount(teaccount, TEEmployeeNoLoc, TimeSheetHeaderVar."Starting Date", TimeSheetHeaderVar."Ending Date") then begin
            CreateTEAccount(TEEmployeeNoLoc, TimeSheetHeaderVar."Starting Date", TimeSheetHeaderVar."Ending Date", TEAccount);
            Commit();
        end;

        OpenTEAccount(TEAccount);
    end;

    local procedure GetTeEmployeeNoFromResNo(ResNoPar: Code[20]): Code[20]
    var
        TEEmployeeLoc: Record "CRK Employee";
    begin
        TEEmployeeLoc.Reset();
        TEEmployeeLoc.SetRange("Ressource No.", ResNoPar);
        case TEEmployeeLoc.Count of
            0:

                Error(C_KVS_NoTEEmplFoundErr, TEEmployeeLoc.FieldCaption("Ressource No."), ResNoPar);
            1:
                begin
                    TEEmployeeLoc.FindFirst();
                    exit(TEEmployeeLoc."No.");
                end;
            else
                Error(C_KVS_MultipleTEEmplFoundErr, TEEmployeeLoc.FieldCaption("Ressource No."), ResNoPar);
        end;
    end;


    local procedure FindOpenTEAccount(var TEAccount: Record "CRK Account"; TEEmployeeNoPar: Code[20]; StartingDatePar: Date; EndingDatePar: Date): Boolean
    begin
        TEAccount.Reset();
        TEAccount.SetRange("Employee-No.", TEEmployeeNoPar);
        TEAccount.SetFilter("Period Start Date", '<=%1', EndingDatePar);
        TEAccount.SetFilter("Period Final Date", '>=%1', StartingDatePar);
        exit(TEAccount.FindFirst());
    end;

    local procedure CreateTEAccount(TEEmployeeNoPar: Code[20]; StartingDatePar: Date; EndingDatePar: Date; var CRKAccount: Record "CRK Account")
    begin
        CRKAccount.Reset();
        CRKAccount.Init();
        CRKAccount.Validate("Employee-No.", TEEmployeeNoPar);
        CRKAccount.Validate("Period Start Date", StartingDatePar);
        CRKAccount.Validate("Period Final Date", EndingDatePar);
        CRKAccount.Insert(true);
    end;

    local procedure OpenTEAccount(var CRKAccount: record "CRK Account")
    begin
        CRKAccount.TestField("No.");
        Page.Run(Page::"CRK Entry Account Card", CRKAccount);
    end;
}
