codeunit 50616 "Time Sheet Travel Expenses Mgt"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-12-10  stw     157          created
    // 
    // Logic:
    // Start Process by Subscribers to Page:
    //   CreateTEACcountOnTimeSheetList
    //   CreateTEACcountOnTimeSheet
    // 
    // "CreateAndopenTEAccount" handles the whole Process: Looking for an Account or creates one, then opens.


    trigger OnRun()
    begin
    end;

    var
        C_KVS_NoTEEmplFoundErr: Label 'No TE Employee with %1 %2 found.';
        C_KVS_MultipleTEEmplFoundErr: Label 'There are multiple TE Employees with %1 = %2. This is not valid.';
        TEAccount: Record "CRK Account";

    local procedure CreateAndOpenTEAccount(var TimeSheetHeaderVar: Record "Time Sheet Header")
    var
        TEEmployeeNoLoc: Code[20];
    begin
        // Call from Time Sheet Pages

        TimeSheetHeaderVar.TestField("Starting Date");
        TimeSheetHeaderVar.TestField("Ending Date");
        TimeSheetHeaderVar.TestField("Resource No.");
        Clear(TEAccount);

        TEEmployeeNoLoc := GetTeEmployeeNoFromResNo(TimeSheetHeaderVar."Resource No.");

        if not FindOpenTEAccount(TEEmployeeNoLoc, TimeSheetHeaderVar."Starting Date", TimeSheetHeaderVar."Ending Date") then begin
            CreateTEAccount(TEEmployeeNoLoc, TimeSheetHeaderVar."Starting Date", TimeSheetHeaderVar."Ending Date");
            Commit;
        end;

        OpenTEAccount;
    end;

    local procedure GetTeEmployeeNoFromResNo(ResNoPar: Code[20]) TEEmplNo: Code[20]
    var
        TEEmployeeLoc: Record "CRK Employee";
    begin
        TEEmployeeLoc.Reset;
        TEEmployeeLoc.SetRange("Ressource No.", ResNoPar);
        case TEEmployeeLoc.Count of
            0:
                begin
                    Error(C_KVS_NoTEEmplFoundErr, TEEmployeeLoc.FieldCaption("Ressource No."), ResNoPar);
                end;
            1:
                begin
                    TEEmployeeLoc.FindFirst;
                    exit(TEEmployeeLoc."No.");
                end;
            else begin
                Error(C_KVS_MultipleTEEmplFoundErr, TEEmployeeLoc.FieldCaption("Ressource No."), ResNoPar);
            end;
        end;
    end;

    local procedure FindOpenTEAccount(TEEmployeeNoPar: Code[20]; StartingDatePar: Date; EndingDatePar: Date): Boolean
    begin
        TEAccount.Reset;
        TEAccount.SetRange("Employee-No.", TEEmployeeNoPar);
        TEAccount.SetFilter("Period Start Date", '<=%1', EndingDatePar);
        TEAccount.SetFilter("Period Final Date", '>=%1', StartingDatePar);
        exit(TEAccount.FindFirst);
    end;

    local procedure CreateTEAccount(TEEmployeeNoPar: Code[20]; StartingDatePar: Date; EndingDatePar: Date)
    begin
        TEAccount.Reset;
        TEAccount.Init;
        TEAccount.Validate("Employee-No.", TEEmployeeNoPar);
        TEAccount.Validate("Period Start Date", StartingDatePar);
        TEAccount.Validate("Period Final Date", EndingDatePar);
        TEAccount.Insert(true);
    end;

    local procedure OpenTEAccount()
    begin
        TEAccount.TestField("No.");
        PAGE.Run(PAGE::"CRK Entry Account Card", TEAccount);
    end;
    // ToDo : Missing Event Object
    // [EventSubscriber(ObjectType::Page, 5025893, 'OnAfterActionEvent', 'KVS_CreateTEAccount', false, false)]
    // local procedure CreateTEACcountOnTimeSheetList(var Rec: Record "Time Sheet Header")
    // begin
    //     CreateAndOpenTEAccount(Rec);
    // end;

    // [EventSubscriber(ObjectType::Page, 5025892, 'OnAfterActionEvent', 'KVS_CreateTEAccount', false, false)]
    // local procedure CreateTEACcountOnTimeSheet(var Rec: Record "Time Sheet Line")
    // var
    //     TimeSheetHeaderLoc: Record "Time Sheet Header";
    // begin
    //     Rec.TestField("Time Sheet No.");
    //     TimeSheetHeaderLoc.Get(Rec."Time Sheet No.");
    //     CreateAndOpenTEAccount(TimeSheetHeaderLoc);
    // end;
}

