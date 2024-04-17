pageextension 50241 "HISKVSPSAZDE Time Recording" extends "KVSPSAZDE Time Recording"
{
    layout
    {
        modify(ResNoCtrl)
        {
            trigger OnBeforeValidate()
            var
                KVSPSATimeManagement: Codeunit KVSPSATimeManagement;
            begin
                // TODO New PSA
                // KVSPSATimeManagement.ValidateResNoWithResAdministration(GlobalResourceNo);
            end;
        }


        modify(ZDELines)
        {
            Caption = 'CTC Lines';
        }
        modify(PostZDELines)
        {
            Caption = 'Posted CTC Lines';
        }
    }
    actions
    {
        modify("Absence Registration")
        {
            Enabled = true;
        }
        addafter(BatchPosting)
        {
            group("Hörmann")
            {
                Caption = 'Hörmann', Locked = true;

                action(HISCopyFromLastZDE)
                {
                    Caption = 'Initialize from last ZDE-Card';
                    Enabled = HISGlobalIsOpenZDE;
                    Image = CopyWorksheet;
                    ApplicationArea = All;

                    trigger OnAction()
                    var
                        TimeCheckMgt: Codeunit "HISTime Check Mgt.";
                    begin
                        TimeCheckMgt.CopyLastZDEtoZDE(HISGlobalResourceNo, Rec."Period Start");
                        CurrPage.Update(false);
                    end;
                }
            }
        }
        addfirst(reporting)
        {
            action(HISPrintTimeCard)
            {
                ApplicationArea = All;
                Caption = 'Time Card';

                Image = "Report";
                trigger OnAction()
                begin
                    PrintTVCard();
                end;
            }
            action(HISPrintJobLedgerEntries)
            {
                ApplicationArea = All;
                Caption = 'Job Ledger Entries';

                Image = "Report";

                trigger OnAction()
                begin
                    PrintJobEntryPerEmployee();
                end;
            }
            action(HISPrintJobTimeEntries)
            {
                ApplicationArea = All;
                Caption = 'Job Time Entries';

                Image = "Report";

                trigger OnAction()
                begin
                    PrintJobTimeEntryPerEmployee();
                end;
            }
        }

        addlast(Category_Process)
        {
            actionref(HISCopyFromLastZDEPRomoted; HISCopyFromLastZDE) { }
        }
        addlast(Category_Report)
        {
            actionref(HISPrintTimeCardPromoted; HISPrintTimeCard) { }
            actionref(HISPrintJobLedgerEntriesPromoted; HISPrintJobLedgerEntries) { }
            actionref(HISPrintJobTimeEntriesPromoted; HISPrintJobTimeEntries) { }
        }
    }

    var
        HISGlobalIsOpenZDE: Boolean; // TODO: with Next PSA, delete variable and use Name without HIS
        HISGlobalResourceNo: Code[20]; // TODO: with Next PSA, delete variable and use Name without HIS
        EnterResFirstErr: Label 'You need to select a resource first.';

    local procedure PrintTVCard()
    var
        EmployeeTVX: Record EmployeeTVX;
        TimeCardTVX: Report TimeCardTVX;
    begin
        if HISGlobalResourceNo = '' then begin
            Error(EnterResFirstErr);
        end;
        Rec.TestField("Period Start");

        EmployeeTVX.SetRange("Employee No. - Resource", HISGlobalResourceNo);
        EmployeeTVX.FindFirst;

        TimeCardTVX.Def(EmployeeTVX."No.");
        TimeCardTVX.SetTableView(EmployeeTVX);
        TimeCardTVX.RunModal;
    end;

    local procedure PrintJobTimeEntryPerEmployee()
    var
        KVSPSAJobTimeLedgerEntry: Record KVSPSAJobTimeLedgerEntry;
    begin
        if HISGlobalResourceNo = '' then
            Error(EnterResFirstErr);
        Rec.TestField("Period Start");
        KVSPSAJobTimeLedgerEntry.Reset;
        KVSPSAJobTimeLedgerEntry.SetRange("Resource No.", HISGlobalResourceNo);
        KVSPSAJobTimeLedgerEntry.SetRange("Posting Date", CalcDate('<-CM>', Rec."Period Start"), CalcDate('<+CM>', Rec."Period Start"));
        REPORT.Run(REPORT::KVSPSAJobTimeEntrPerEmployeeJ, true, true, KVSPSAJobTimeLedgerEntry);
    end;

    local procedure PrintJobEntryPerEmployee()
    var
        JobLedgerEntry: Record "Job Ledger Entry";
    begin
        if HISGlobalResourceNo = '' then
            Error(EnterResFirstErr);

        Rec.TestField("Period Start");
        JobLedgerEntry.Reset;
        JobLedgerEntry.SetRange(Type, Enum::"Job Journal Line Type"::Resource);
        JobLedgerEntry.SetRange("No.", HISGlobalResourceNo);
        JobLedgerEntry.SetRange("Posting Date", CalcDate('<-CM>', Rec."Period Start"), CalcDate('<+CM>', Rec."Period Start"));
        JobLedgerEntry.SetRange("Entry Type", JobLedgerEntry."Entry Type"::Usage);
        REPORT.Run(REPORT::KVSPSAJobEntriesPerEmployeeJ, true, true, JobLedgerEntry);
    end;
}
