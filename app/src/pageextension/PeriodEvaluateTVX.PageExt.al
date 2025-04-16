pageextension 50272 HISPeriodEvaluateTVX extends PeriodEvaluateTVX
{
    actions
    {
        addafter("&Datev Payroll")
        {
            action("HISFill Payroll Journal/ Build Value Car. Fwd.")
            {
                ApplicationArea = All;
                Caption = 'Fill Payroll Journal/ Build Value Car. Fwd.';
                Image = ReceivablesPayablesSetup;
                trigger OnAction()
                var

                    LbFlag: Boolean;
                    LdDate: Date;
                    TgError001: Label 'Process-Number not correct';
                    TgError003: Label 'Process-Number not avaible';
                    TgError004: Label 'Process-Number has to be a sum';
                    TgField010: Label 'TV/S/PAY';
                    TgText008: Label 'Do you want to start the <payroll integration / build values car. fwd.> for the prodecure-number %1?';
                    TgText059: Label 'The selected period is not equal the calendar period - do you want to continue?';
                begin
                    if GiProc = 0 then
                        Error(TgError001)
                    else begin
                        GrRemarkLine.Reset();
                        GrRemarkLine.SetRange(GrRemarkLine."Table Name", GrRemarkLine."Table Name"::"Log/T");
                        GrRemarkLine.SetRange(GrRemarkLine."No.", Format(GiProc));
                        if GrRemarkLine.Find('-') then begin
                            if GrRemarkLine."Function Code" <> TgField010 then
                                Error(TgError004);
                        end else
                            Error(TgError003);
                    end;
                    if Confirm(TgText008, false, GiProc) then begin
                        LbFlag := true;
                        GrPeriodEntry.Reset();
                        GrPeriodEntry.SetRange(GrPeriodEntry."Process No.", GiProc);
                        if GrPeriodEntry.Find('-') then
                            repeat
                                if GrPeriodEntry."TA No. Value Car. Fwd." <> '' then
                                    if GrPeriodEntry."From Period Date" <> 0D then begin
                                        LdDate := GuStdServices.TvGoMonth(GrPeriodEntry."From Period Date", 1, false, false) - 1;
                                        if LdDate <> GrPeriodEntry."To Period Date" then
                                            LbFlag := false;
                                    end;
                            until GrPeriodEntry.Next() = 0;
                        if not LbFlag then
                            if Confirm(TgText059, false, GiProc) then
                                LbFlag := true;
                        if LbFlag then
                            this.FillPayJournal(true, true);
                    end;
                end;
            }
        }
    }
}
