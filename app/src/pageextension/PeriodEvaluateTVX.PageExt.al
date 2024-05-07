pageextension 50432 HISPeriodEvaluateTVX extends PeriodEvaluateTVX
{
    actions
    {
        addafter("&Summary of payroll data")
        {
            action(HISDatevPayroll)
            {
                ApplicationArea = All;
                Caption = '(HIS) Datev Payroll';
                Image = ReceivablesPayables;

                trigger OnAction()
                begin
                    if GiProc = 0 then
                        Error(ProcessNumberNotCorrectErr);

                    GrRemarkLine.Reset();
                    GrRemarkLine.SetRange(GrRemarkLine."Table Name", GrRemarkLine."Table Name"::"Log/T");
                    GrRemarkLine.SetRange(GrRemarkLine."No.", Format(GiProc));
                    if not GrRemarkLine.Find('-') then
                        Error(ProcessNumberNotAvailableErr);

                    if GrRemarkLine."Function Code" <> DatevPayTok then
                        Error(ProcessNumberMustBeASumErr);

                    if Confirm(StartInterfaceQst, false) then
                        FillIndivHIERMANNDatevLohn();
                end;
            }
        }
    }

    var
        DatevAbsenceCodeTok: Label 'TV/F/ABS', MaxLength = 10;
        DatevAbsenceDescriptionTxt: Label 'Fill Absent Times', MaxLength = 50;
        DatevPaymentDescriptionTxt: Label 'Fill Datev Pay', MaxLength = 50;
        DatevPaymentTok: Label 'TV/F/DATEV', MaxLength = 10;
        DatevPayTok: Label 'TV/S/PAY', MaxLength = 10;
        DialogTitleTxt: Label 'Summary of payroll data';
        NoPathFoundMsg: Label 'No destination path found.';
        ProcessNumberMustBeASumErr: Label 'Process-Number has to be a sum';
        ProcessNumberNotAvailableErr: Label 'Process-Number not avaible';
        ProcessNumberNotCorrectErr: Label 'Process-Number not correct';
        Progress001Txt: Label 'Employee No. ##############1#\';
        Progress002Txt: Label 'Name           ##############2#\';
        StartInterfaceQst: Label 'Do you want to start the Individual-Interface';
        TransfercompletedMsg: Label 'Transfer of the individual interface completed.';

    internal procedure FillIndivHIERMANNDatevLohn()
    var
        TempBlob: Codeunit "Temp Blob";
        LbFirst1: Boolean;
        LbFlag: Boolean;
        LbLoop: Boolean;
        LcPayTypeIndiv: Code[20];
        LcTimeAccAbs: Code[20];
        LcTimeAccHr: Code[20];
        LnDecimal: Decimal;
        LnI: Decimal;
        File1InStream: InStream;
        LiI: Integer;
        LiMonth: Integer;
        LiYear: Integer;
        File1OutStream: OutStream;
        LtRec: Text;
        TargetFileName: Text;
        LtField: Text[10];
        LtDec: Text[80];
    begin
        //FillIndivHÖRMDatevLohn
        GrSetup3.Get('1');

        if GrSetup."CC/Payroll Dest. Path/Sums 1" = '' then begin
            Message(NoPathFoundMsg);
            exit;
        end;

        GwWindowMain.Open(Progress001Txt + Progress002Txt);

        TempBlob.CreateOutStream(File1OutStream, TextEncoding::Windows);

        if GrSetup3."HIS/DATEVCompanyNo" = '' then
            LtRec := '20697;10714;'
        else begin
            LtRec := GrSetup3."HIS/DATEVCompanyNo" + ';';
            LtRec := LtRec + GrSetup3."HIS/DATEVConsultantNo" + ';';
        end;

        LiMonth := Date2DMY(GdFrDat, 2);
        LtField := Format(LiMonth);
        while StrLen(LtField) < 2 do
#pragma warning disable AA0139
            LtField := '0' + LtField;
        LtRec := LtRec + LtField + '/';
#pragma warning restore AA0139
        LiYear := Date2DMY(GdFrDat, 3);
        LtField := Format(LiYear);
        while StrLen(LtField) < 2 do
#pragma warning disable AA0139
            LtField := '0' + LtField;
        LtRec := LtRec + LtField;
#pragma warning restore AA0139
        File1OutStream.WriteText(LtRec);

        GrEmployee.Reset();
#pragma warning disable AA0210
        GrEmployee.SetRange("All Modules Inactive", false);
        GrEmployee.SetRange("Payroll/Absent Int. Inactive", false);
        GrEmployee.SetRange("Payroll Integration Inactive", false);
#pragma warning restore AA0210
        if GtFilterPayGroup <> '' then
            GrEmployee.SetFilter(GrEmployee."Pay Group No.", GtFilterPayGroup);
        GlobalFilter();

        if GrEmployee.Find('-') then
            repeat
                LbLoop := false;
                if not GuStdServices.TvUserCheck(GrEmployee, false) then
                    LbLoop := true;
                if not LbLoop then begin
                    GwWindowMain.Update(1, GrEmployee."No.");
                    GwWindowMain.Update(2, GrEmployee.Name);

                    GrPeriodEntry.Reset();
                    GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.", GrEmployee."No.");
                    GrPeriodEntry.SetRange(GrPeriodEntry."Process No.", GiProc);
                    GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay", false);
                    if GrPeriodEntry.Find('-') then
                        repeat
                            if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then
                                if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then
                                    if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
                                       (GrTimeAcc."Pay Integration Zero Values" = true)) then begin

                                        if LbFirst1 then begin
                                            LbFirst1 := false;

                                            if GrSetup3."HIS/DATEVCompanyNo" = '' then
                                                LtRec := '20697;10714;'
                                            else begin
                                                LtRec := GrSetup3."HIS/DATEVCompanyNo" + ';';
                                                LtRec := LtRec + GrSetup3."HIS/DATEVConsultantNo" + ';';
                                            end;

                                            LiMonth := Date2DMY(GrPeriodEntry."From Period Date", 2);
                                            LtField := Format(LiMonth);
                                            while StrLen(LtField) < 2 do
#pragma warning disable AA0139
                                                LtField := '0' + LtField;
#pragma warning restore AA0139
                                            LtRec := LtRec + LtField + '/';
                                            LiYear := Date2DMY(GrPeriodEntry."From Period Date", 3);
                                            LtField := Format(LiYear);
                                            while StrLen(LtField) < 2 do
#pragma warning disable AA0139
                                                LtField := '0' + LtField;
#pragma warning restore AA0139
                                            LtRec := LtRec + LtField;
                                            File1OutStream.Write(LtRec);
                                        end;

                                        if GrEmployee."Employee No. - Payroll" <> '' then
                                            LtRec := GrEmployee."Employee No. - Payroll" + ';;;'
                                        else
                                            if Evaluate(LiI, GrEmployee."No.") then
                                                LtRec := Format(LiI) + ';;;'
                                            else
                                                LtRec := GrEmployee."No." + ';;;';
                                        LtRec := LtRec + GrPeriodEntry."Pay Type" + ';;;';

                                        LnDecimal := Round(GrPeriodEntry."Time Account Value", 0.01, '=');
                                        if LnDecimal <> 0 then begin
                                            LnI := Round(LnDecimal, 1);
                                            if LnI = LnDecimal then
                                                LtDec := Format(LnDecimal) + ',00'
                                            else begin
                                                LnI := Round(LnDecimal * 10, 1);
                                                if LnI = LnDecimal * 10 then
                                                    LtDec := Format(LnDecimal, 0) + '0'
                                                else
                                                    LtDec := Format(LnDecimal, 0);
                                            end;
                                        end;

                                        LtRec := LtRec + LtDec + ';;;;';
                                        File1OutStream.Write(LtRec);
                                    end;
                        until GrPeriodEntry.Next() = 0;

                    LcTimeAccAbs := '';
                    GdDate := GdFrDat;
                    repeat
                        if GrTimePlan.Get(GrEmployee."No.", GdDate) then
                            if (GrTimePlan."TA No. Absent Day 1" <> '') and (GrTimePlan."TA No. Absent Day 2" <> '') and
                               (GrTimePlan."TA No. Absent Day 1" = GrTimePlan."TA No. Absent Day 2") then begin
                                if (GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 1") = true) and
                                   (GrTimeAcc."Pay Type/Absent Day" <> '') then begin
                                    LbFlag := true;
                                    if GcFilterTAGroup <> '' then begin
                                        LbFlag := false;
                                        GrTAGrLine.Reset();
                                        GrTAGrLine.SetRange(GrTAGrLine."Time Account Group No.", GcFilterTAGroup);
                                        if GrTAGrLine.Find('-') then
                                            repeat
                                                if GrTAGrLine."Time Account No." <> '' then
                                                    if (GrTAGrLine."Time Account No." = GrTimeAcc."No.") then
                                                        LbFlag := true;
                                            until (LbFlag = true) or (GrTAGrLine.Next() = 0);
                                    end;
                                    if LbFlag then begin
                                        LcTimeAccAbs := GrTimeAcc."Pay Type/Absent Day";
                                        if GrTimeAcc."Time Acc. No. - Absent Day/H" = '' then
                                            LcTimeAccHr := GrTimeAcc."Datev/AK"
                                        else
                                            LcTimeAccHr := GrTimeAcc."Time Acc. No. - Absent Day/H";

                                        if GrEmployee."Employee No. - Payroll" <> '' then
                                            LtRec := GrEmployee."Employee No. - Payroll" + ';'
                                        else
                                            if Evaluate(LiI, GrEmployee."No.") then
                                                LtRec := Format(LiI) + ';'
                                            else
                                                LtRec := GrEmployee."No." + ';';

                                        LtRec := LtRec + Format(Date2DMY(GdDate, 1)) + ';' + LcTimeAccAbs + ';';

                                        if GrEmployee."Pay Group No." = 'GEW' then
                                            LcPayTypeIndiv := GrTimeAcc."Import-Code Absent Day"
                                        else
                                            LcPayTypeIndiv := '';
                                        LtRec := LtRec + LcPayTypeIndiv + ';';

                                        LnDecimal := 0;
                                        GrTimeEntry.Reset();
                                        GrTimeEntry.SetRange(GrTimeEntry."Employee No.", GrEmployee."No.");
                                        GrTimeEntry.SetRange(GrTimeEntry."Current Date", GdDate);
                                        GrTimeEntry.SetRange(GrTimeEntry."Time Account No.", LcTimeAccHr);
                                        if GrTimeEntry.Find('-') then
                                            repeat
                                                LnDecimal := LnDecimal + GrTimeEntry."Time Account Value";
                                            until GrTimeEntry.Next() = 0;
                                        if LnDecimal <> 0 then begin
                                            LnI := Round(LnDecimal, 1);
                                            if LnI = LnDecimal then
                                                LtDec := Format(LnDecimal) + ',00'
                                            else begin
                                                LnI := Round(LnDecimal * 10, 1);
                                                if LnI = LnDecimal * 10 then
                                                    LtDec := Format(LnDecimal, 0) + '0'
                                                else
                                                    LtDec := Format(LnDecimal, 0);
                                            end;

                                            LtRec := LtRec + LtDec + ';';

                                            LnDecimal := 0;
                                            GrTimeEntry.Reset();
                                            GrTimeEntry.SetRange(GrTimeEntry."Employee No.", GrEmployee."No.");
                                            GrTimeEntry.SetRange(GrTimeEntry."Current Date", GdDate);
                                            GrTimeEntry.SetRange(GrTimeEntry."Time Account No.", GrTimeAcc."No.");
                                            if GrTimeEntry.Find('-') then
                                                repeat
                                                    LnDecimal := LnDecimal + GrTimeEntry."Time Account Value";
                                                until GrTimeEntry.Next() = 0;
                                            if LnDecimal <> 0 then begin
                                                LnI := Round(LnDecimal, 1);
                                                if LnI = LnDecimal then
                                                    LtDec := Format(LnDecimal) + ',00'
                                                else begin
                                                    LnI := Round(LnDecimal * 10, 1);
                                                    if LnI = LnDecimal * 10 then
                                                        LtDec := Format(LnDecimal, 0) + '0'
                                                    else
                                                        LtDec := Format(LnDecimal, 0);
                                                end;
                                            end;
                                            LtRec := LtRec + LtDec + ';;;;;';
                                            File1OutStream.Write(LtRec);
                                        end;
                                    end;
                                end;
                            end else begin
                                if GrTimePlan."TA No. Absent Day 1" <> '' then
                                    if (GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 1") = true) and
                                       (GrTimeAcc."Pay Type/Absent Day" <> '') then begin
                                        LbFlag := true;
                                        if GcFilterTAGroup <> '' then begin
                                            LbFlag := false;
                                            GrTAGrLine.Reset();
                                            GrTAGrLine.SetRange(GrTAGrLine."Time Account Group No.", GcFilterTAGroup);
                                            if GrTAGrLine.Find('-') then
                                                repeat
                                                    if GrTAGrLine."Time Account No." <> '' then
                                                        if (GrTAGrLine."Time Account No." = GrTimeAcc."No.") then
                                                            LbFlag := true;
                                                until (LbFlag = true) or (GrTAGrLine.Next() = 0);
                                        end;
                                        if LbFlag then begin
                                            LcTimeAccAbs := GrTimeAcc."Pay Type/Absent Day";
                                            if GrTimeAcc."Time Acc. No. - Absent Day/H" = '' then
                                                LcTimeAccHr := GrTimeAcc."Datev/AK"
                                            else
                                                LcTimeAccHr := GrTimeAcc."Time Acc. No. - Absent Day/H";

                                            if GrEmployee."Pay Group No." = 'GEW' then
                                                LtRec := GrEmployee."Employee No. - Payroll" + ';'
                                            else
                                                if Evaluate(LiI, GrEmployee."No.") then
                                                    LtRec := Format(LiI) + ';'
                                                else
                                                    LtRec := GrEmployee."No." + ';';

                                            LtRec := LtRec + Format(Date2DMY(GdDate, 1)) + ';' + LcTimeAccAbs + ';';

                                            if GrEmployee."Division No." = '2' then
                                                LcPayTypeIndiv := GrTimeAcc."Pay Type Individual"
                                            else
                                                LcPayTypeIndiv := '';
                                            LtRec := LtRec + LcPayTypeIndiv + ';';

                                            LnDecimal := 0;
                                            GrTimeEntry.Reset();
                                            GrTimeEntry.SetRange(GrTimeEntry."Employee No.", GrEmployee."No.");
                                            GrTimeEntry.SetRange(GrTimeEntry."Current Date", GdDate);
                                            GrTimeEntry.SetRange(GrTimeEntry."Time Account No.", LcTimeAccHr);
                                            if GrTimeEntry.Find('-') then
                                                repeat
                                                    LnDecimal := LnDecimal + GrTimeEntry."Time Account Value";
                                                until GrTimeEntry.Next() = 0;
                                            if LnDecimal <> 0 then begin
                                                LnI := Round(LnDecimal, 1);
                                                if LnI = LnDecimal then
                                                    LtDec := Format(LnDecimal) + ',00'
                                                else begin
                                                    LnI := Round(LnDecimal * 10, 1);
                                                    if LnI = LnDecimal * 10 then
                                                        LtDec := Format(LnDecimal, 0) + '0'
                                                    else
                                                        LtDec := Format(LnDecimal, 0);
                                                end;

                                                LtRec := LtRec + LtDec + ';';

                                                LnDecimal := 0;
                                                GrTimeEntry.Reset();
                                                GrTimeEntry.SetRange(GrTimeEntry."Employee No.", GrEmployee."No.");
                                                GrTimeEntry.SetRange(GrTimeEntry."Current Date", GdDate);
                                                GrTimeEntry.SetRange(GrTimeEntry."Time Account No.", GrTimeAcc."No.");
                                                if GrTimeEntry.Find('-') then
                                                    repeat
                                                        LnDecimal := LnDecimal + GrTimeEntry."Time Account Value";
                                                    until GrTimeEntry.Next() = 0;
                                                if LnDecimal <> 0 then begin
                                                    LnI := Round(LnDecimal, 1);
                                                    if LnI = LnDecimal then
                                                        LtDec := Format(LnDecimal) + ',00'
                                                    else begin
                                                        LnI := Round(LnDecimal * 10, 1);
                                                        if LnI = LnDecimal * 10 then
                                                            LtDec := Format(LnDecimal, 0) + '0'
                                                        else
                                                            LtDec := Format(LnDecimal, 0);
                                                    end;
                                                end;
                                                LtRec := LtRec + LtDec + ';;;;;';
                                                File1OutStream.Write(LtRec);
                                            end;
                                        end;
                                    end;
                                if GrTimePlan."TA No. Absent Day 2" <> '' then
                                    if (GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 2") = true) and
                                       (GrTimeAcc."Pay Type/Absent Day" <> '') then begin
                                        LbFlag := true;
                                        if GcFilterTAGroup <> '' then begin
                                            LbFlag := false;
                                            GrTAGrLine.Reset();
                                            GrTAGrLine.SetRange(GrTAGrLine."Time Account Group No.", GcFilterTAGroup);
                                            if GrTAGrLine.Find('-') then
                                                repeat
                                                    if GrTAGrLine."Time Account No." <> '' then
                                                        if (GrTAGrLine."Time Account No." = GrTimeAcc."No.") then
                                                            LbFlag := true;
                                                until (LbFlag = true) or (GrTAGrLine.Next() = 0);
                                        end;
                                        if LbFlag then begin
                                            LcTimeAccAbs := GrTimeAcc."Pay Type/Absent Day";
                                            if GrTimeAcc."Time Acc. No. - Absent Day/H" = '' then
                                                LcTimeAccHr := GrTimeAcc."Datev/AK"
                                            else
                                                LcTimeAccHr := GrTimeAcc."Time Acc. No. - Absent Day/H";

                                            if GrEmployee."Employee No. - Payroll" <> '' then
                                                LtRec := GrEmployee."Employee No. - Payroll" + ';'
                                            else
                                                if Evaluate(LiI, GrEmployee."No.") then
                                                    LtRec := Format(LiI) + ';'
                                                else
                                                    LtRec := GrEmployee."No." + ';';

                                            LtRec := LtRec + Format(Date2DMY(GdDate, 1)) + ';' + LcTimeAccAbs + ';';

                                            if GrEmployee."Pay Group No." = 'GEW' then
                                                LcPayTypeIndiv := GrTimeAcc."Import-Code Absent Day"
                                            else
                                                LcPayTypeIndiv := '';
                                            LtRec := LtRec + LcPayTypeIndiv + ';';

                                            LnDecimal := 0;
                                            GrTimeEntry.Reset();
                                            GrTimeEntry.SetRange(GrTimeEntry."Employee No.", GrEmployee."No.");
                                            GrTimeEntry.SetRange(GrTimeEntry."Current Date", GdDate);
                                            GrTimeEntry.SetRange(GrTimeEntry."Time Account No.", LcTimeAccHr);
                                            if GrTimeEntry.Find('-') then
                                                repeat
                                                    LnDecimal := LnDecimal + GrTimeEntry."Time Account Value";
                                                until GrTimeEntry.Next() = 0;
                                            if LnDecimal <> 0 then begin
                                                LnI := Round(LnDecimal, 1);
                                                if LnI = LnDecimal then
                                                    LtDec := Format(LnDecimal) + ',00'
                                                else begin
                                                    LnI := Round(LnDecimal * 10, 1);
                                                    if LnI = LnDecimal * 10 then
                                                        LtDec := Format(LnDecimal, 0) + '0'
                                                    else
                                                        LtDec := Format(LnDecimal, 0);
                                                end;
                                                LtRec := LtRec + LtDec + ';';

                                                LnDecimal := 0;
                                                GrTimeEntry.Reset();
                                                GrTimeEntry.SetRange(GrTimeEntry."Employee No.", GrEmployee."No.");
                                                GrTimeEntry.SetRange(GrTimeEntry."Current Date", GdDate);
                                                GrTimeEntry.SetRange(GrTimeEntry."Time Account No.", GrTimeAcc."No.");
                                                if GrTimeEntry.Find('-') then
                                                    repeat
                                                        LnDecimal := LnDecimal + GrTimeEntry."Time Account Value";
                                                    until GrTimeEntry.Next() = 0;
                                                if LnDecimal <> 0 then begin
                                                    LnI := Round(LnDecimal, 1);
                                                    if LnI = LnDecimal then
                                                        LtDec := Format(LnDecimal) + ',00'
                                                    else begin
                                                        LnI := Round(LnDecimal * 10, 1);
                                                        if LnI = LnDecimal * 10 then
                                                            LtDec := Format(LnDecimal, 0) + '0'
                                                        else
                                                            LtDec := Format(LnDecimal, 0);
                                                    end;
                                                end;
                                                LtRec := LtRec + LtDec + ';;;;;';
                                                File1OutStream.Write(LtRec);
                                            end;
                                        end;
                                    end;
                            end;

                        if not GrEmployee."Absent Integration Inactive" then begin
                            GoRegion := GrSetup."GE/State No.";
                            if GrEmployee."State No." > 0 then
                                GoRegion := GrEmployee."State No.";
                            GrCalendar.Reset();
                            GrCalendar.SetRange(GrCalendar."State No.", GoRegion);
                            GrCalendar.SetRange(GrCalendar."Current Date", GdDate);
                            if GrCalendar.Find('-') then
                                if (GrCalendar."TA No. Public Holiday" <> '') and
                                   (GrTimeAcc.Get(GrCalendar."TA No. Public Holiday") = true) then
                                    if GrTimeAcc."Pay Type/Absent Day" <> '' then begin
                                        LbFlag := true;
                                        if GrTimeAcc."ineff. TAGrp/Abs./Empl./D/Hrs." <> '' then
                                            if GrTimePlan.Get(GrEmployee."No.", GdDate) then
                                                if (GrTimePlan."TA No. Absent Day 1" <> '') and (GrTimePlan."TA No. Absent Day 2" <> '') and
                                                   (GrTimePlan."TA No. Absent Day 1" = GrTimePlan."TA No. Absent Day 2") then begin
                                                    GrTAGrLine.Reset();
                                                    GrTAGrLine.SetRange(GrTAGrLine."Time Account Group No.", GrTimeAcc."ineff. TAGrp/Abs./Empl./D/Hrs.");
                                                    if GrTAGrLine.Find('-') then
                                                        repeat
                                                            if GrTAGrLine."Time Account No." <> '' then
                                                                if (GrTAGrLine."Time Account No." = GrTimePlan."TA No. Absent Day 1") then
                                                                    LbFlag := false;
                                                        until (LbFlag = false) or (GrTAGrLine.Next() = 0);
                                                end;
                                        if LbFlag then begin
                                            LcTimeAccAbs := GrTimeAcc."Pay Type/Absent Day";
                                            if GrTimeAcc."Time Acc. No. - Absent Day/H" = '' then
                                                LcTimeAccHr := GrTimeAcc."Datev/AK"
                                            else
                                                LcTimeAccHr := GrTimeAcc."Time Acc. No. - Absent Day/H";

                                            if GrEmployee."Employee No. - Payroll" <> '' then
                                                LtRec := GrEmployee."Employee No. - Payroll" + ';'
                                            else
                                                if Evaluate(LiI, GrEmployee."No.") then
                                                    LtRec := Format(LiI) + ';'
                                                else
                                                    LtRec := GrEmployee."No." + ';';

                                            LtRec := LtRec + Format(Date2DMY(GdDate, 1)) + ';' + LcTimeAccAbs + ';';

                                            if GrEmployee."Pay Group No." = 'GEW' then
                                                LcPayTypeIndiv := GrTimeAcc."Import-Code Absent Day"
                                            else
                                                LcPayTypeIndiv := '';

                                            LtRec := LtRec + LcPayTypeIndiv + ';';

                                            LnDecimal := 0;
                                            GrTimeEntry.Reset();
                                            GrTimeEntry.SetRange(GrTimeEntry."Employee No.", GrEmployee."No.");
                                            GrTimeEntry.SetRange(GrTimeEntry."Current Date", GdDate);
                                            GrTimeEntry.SetRange(GrTimeEntry."Time Account No.", LcTimeAccHr);
                                            if GrTimeEntry.Find('-') then
                                                repeat
                                                    LnDecimal := LnDecimal + GrTimeEntry."Time Account Value";
                                                until GrTimeEntry.Next() = 0;
                                            if LnDecimal <> 0 then begin
                                                LnI := Round(LnDecimal, 1);
                                                if LnI = LnDecimal then
                                                    LtDec := Format(LnDecimal) + ',00'
                                                else begin
                                                    LnI := Round(LnDecimal * 10, 1);
                                                    if LnI = LnDecimal * 10 then
                                                        LtDec := Format(LnDecimal, 0) + '0'
                                                    else
                                                        LtDec := Format(LnDecimal, 0);
                                                end;
                                                LtRec := LtRec + LtDec + ';';

                                                LnDecimal := 0;
                                                GrTimeEntry.Reset();
                                                GrTimeEntry.SetRange(GrTimeEntry."Employee No.", GrEmployee."No.");
                                                GrTimeEntry.SetRange(GrTimeEntry."Current Date", GdDate);
                                                GrTimeEntry.SetRange(GrTimeEntry."Time Account No.", GrTimeAcc."No.");
                                                if GrTimeEntry.Find('-') then
                                                    repeat
                                                        LnDecimal := LnDecimal + GrTimeEntry."Time Account Value";
                                                    until GrTimeEntry.Next() = 0;
                                                if LnDecimal <> 0 then begin
                                                    LnI := Round(LnDecimal, 1);
                                                    if LnI = LnDecimal then
                                                        LtDec := Format(LnDecimal) + ',00'
                                                    else begin
                                                        LnI := Round(LnDecimal * 10, 1);
                                                        if LnI = LnDecimal * 10 then
                                                            LtDec := Format(LnDecimal, 0) + '0'
                                                        else
                                                            LtDec := Format(LnDecimal, 0);
                                                    end;
                                                end;
                                                LtRec := LtRec + LtDec + ';;;;;';
                                                File1OutStream.Write(LtRec);
                                            end;
                                        end;
                                    end;
                        end;
                        GdDate := GdDate + 1;
                    until GdDate > GdToDat;
                end;
            until GrEmployee.Next() = 0;

        if not GbTestintegration then begin
            GiProcOld := GiProc;
            GrRemarkLine.Reset();
            GrRemarkLine.SetCurrentKey(GrRemarkLine."Process No.");
            GrRemarkLine.SetRange(GrRemarkLine."Table Name", GrRemarkLine."Table Name"::"Log/T");
            if GrRemarkLine.Find('+') then
                GiProc := GrRemarkLine."Process No." + 1
            else
                GiProc := 1;
            GrRemarkLine.Init();
            GrRemarkLine."Table Name" := GrRemarkLine."Table Name"::"Log/T";
            GrRemarkLine."No." := Format(GiProc);
            GrRemarkLine."Line No." := 10000;
            GrRemarkLine.Insert();
            GrRemarkLine."Process No." := GiProc;
            GrRemarkLine."Entry Date" := Today;
            GrRemarkLine."Entry Time" := Time;
#pragma warning disable AA0139
            GrRemarkLine."Created by User No." := UpperCase(UserId);
#pragma warning restore AA0139
            GrRemarkLine."From Period Date" := GdFrDat;
            GrRemarkLine."To Period Date" := GdToDat;
            GrRemarkLine."Function Code" := DatevPaymentTok;
            GrRemarkLine."Function Description" := DatevPaymentDescriptionTxt;
            GrRemarkLine."Pay Group Filter" := GtFilterPayGroup;
            if GtDestCompany <> '' then
                GrRemarkLine.Company := GtDestCompany
            else
#pragma warning disable AA0139
                GrRemarkLine.Company := CompanyName;
#pragma warning restore AA0139
            GrRemarkLine."Processed Process No." := GiProcOld;
            GrRemarkLine."Employee Filter" := GtFilterEmployee;
            GrRemarkLine."Department Filter" := GtFilterDepartment;
            GrRemarkLine."Division Filter" := GtFilterDivision;
            GrRemarkLine."Activity Filter" := GtFilterActivity;
            GrRemarkLine."Company Filter" := GtFilterComp;
            GrRemarkLine."Group 1 Filter" := GtFilterGroup1;
            GrRemarkLine."Group 2 Filter" := GtFilterGroup2;
            GrRemarkLine."Group 3 Filter" := GtFilterGroup3;
            GrRemarkLine."Time Object Filter" := GtFilterTimeObj;
            GrRemarkLine."Period Date + 1 Inactive" := GbPerDatPlus1Dea;
            GrRemarkLine.Modify();

            GrRemarkLine.Reset();
            GrRemarkLine.SetCurrentKey(GrRemarkLine."Process No.");
            GrRemarkLine.SetRange(GrRemarkLine."Table Name", GrRemarkLine."Table Name"::"Log/T");
            if GrRemarkLine.Find('+') then
                GiProc := GrRemarkLine."Process No." + 1
            else
                GiProc := 1;
            GrRemarkLine.Init();
            GrRemarkLine."Table Name" := GrRemarkLine."Table Name"::"Log/T";
            GrRemarkLine."No." := Format(GiProc);
            GrRemarkLine."Line No." := 10000;
            GrRemarkLine.Insert();
            GrRemarkLine."Process No." := GiProc;
            GrRemarkLine."Entry Date" := Today;
            GrRemarkLine."Entry Time" := Time;
#pragma warning disable AA0139
            GrRemarkLine."Created by User No." := UpperCase(UserId);
#pragma warning restore AA0139
            GrRemarkLine."From Period Date" := GdFrDat;
            GrRemarkLine."To Period Date" := GdToDat;
            GrRemarkLine."Function Code" := DatevAbsenceCodeTok;
            GrRemarkLine."Function Description" := DatevAbsenceDescriptionTxt;
            GrRemarkLine."Pay Group Filter" := GtFilterPayGroup;
            if GtDestCompany <> '' then
                GrRemarkLine.Company := GtDestCompany
            else
#pragma warning disable AA0139
                GrRemarkLine.Company := CompanyName;
#pragma warning restore AA0139
            GrRemarkLine."Processed Process No." := GiProcOld;
            GrRemarkLine."Employee Filter" := GtFilterEmployee;
            GrRemarkLine."Department Filter" := GtFilterDepartment;
            GrRemarkLine."Division Filter" := GtFilterDivision;
            GrRemarkLine."Activity Filter" := GtFilterActivity;
            GrRemarkLine."Company Filter" := GtFilterComp;
            GrRemarkLine."Group 1 Filter" := GtFilterGroup1;
            GrRemarkLine."Group 2 Filter" := GtFilterGroup2;
            GrRemarkLine."Group 3 Filter" := GtFilterGroup3;
            GrRemarkLine."Time Object Filter" := GtFilterTimeObj;
            GrRemarkLine."Period Date + 1 Inactive" := GbPerDatPlus1Dea;
            GrRemarkLine.Modify();
        end;

        GwWindowMain.Close();

        TempBlob.CreateInStream(File1InStream);
        TargetFileName := GrSetup."CC/Payroll Dest. Path/Sums 1";
        DownloadFromStream(File1InStream, DialogTitleTxt, '', '', TargetFileName);

        Commit();

        GrEmployee.Reset();
        if GtFilterTestEmpl <> '' then
            GrEmployee.SetFilter(GrEmployee."No.", GtFilterTestEmpl);
        GrEmployee.Find('-');
        GrEmployee.SetRange(GrEmployee."All Modules Inactive", false);
        GlobalFilterInit();
        Message(TransfercompletedMsg);
    end;

    //Unsupported feature: Deletion (VariableCollection) on "FillIndivEMSBuchungsdaten(PROCEDURE 14).LiClocNum(Variable 1113500011)".

    //Unsupported feature: Property Modification (OptionString) on "CaseThen3(PROCEDURE 125).PoAssign(Parameter 1113500003)".
}
