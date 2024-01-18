page 50107 "HISHKN Job Activities"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-29  stw     154          Created

    Caption = 'Activities';
    PageType = CardPart;
    SourceTable = "Job Cue";

    layout
    {
        area(content)
        {
            cuegroup("My Jobs as Job Manager")
            {
                Caption = 'My Jobs as Job Manager';
                field("Planned Jobs as PM"; "Planned Jobs as PM")
                {
                }
                field("Quoted Jobs as PM"; "Quoted Jobs as PM")
                {
                }
                field("Order Jobs as PM"; "Order Jobs as PM")
                {
                }
                field("Completed Jobs as PM"; "Completed Jobs as PM")
                {
                }
                field("Lost Jobs as PM"; "Lost Jobs as PM")
                {
                    Description = 'KVS New';
                }

                actions
                {
                    action(Action1119300008)
                    {
                        AccessByPermission = TableData Job = I;
                        Caption = 'New Job';
                        Image = NewSparkle;
                        RunObject = Page "Job Card";
                        RunPageMode = Create;
                    }
                    action(Action5025850)
                    {
                        Caption = 'Capacity Plan';
                        Image = Capacity;
                        RunObject = Page "Res. Capacity Plan";
                    }
                    action("<Page Resource Planning>")
                    {
                        Caption = 'Resource Planning';
                        RunObject = Page "Resource Planning";
                    }
                }
            }
            cuegroup(Forecasts)
            {
                Caption = 'Forecasts';
                field("Open Forecasts"; "Open Forecasts")
                {
                    DrillDownPageID = "Job Forecast List";
                    Image = Diagnostic;
                }

                actions
                {
                    action(Action50006)
                    {
                        AccessByPermission = TableData "Job Forecast Header" = R;
                        Caption = 'Forecast';
                        Image = Forecast;
                        RunObject = Page "Job Forecast List";
                    }
                    action("Create Job Forecast Batch")
                    {
                        Caption = 'Create Job Forecast Batch';

                        trigger OnAction()
                        begin
                            REPORT.RunModal(REPORT::"Create Job Forecast Batch");
                            CalcFields("Open Forecasts");
                        end;
                    }
                }
            }
            cuegroup("Assigned Budget ToDos")
            {
                Caption = 'Assigned Budget ToDos';
                field("Budget ToDos Prio A"; "Budget ToDos Prio A")
                {
                    Image = Person;
                }
                field("Budget ToDos Prio B"; "Budget ToDos Prio B")
                {
                    Image = Person;
                }
                field("Budget ToDos Prio C"; "Budget ToDos Prio C")
                {
                    Image = Person;
                }
                field("Budget ToDos Prio D"; "Budget ToDos Prio D")
                {
                    Image = Person;
                }

                actions
                {
                    action("ZDE Card")
                    {
                        AccessByPermission = TableData "ZDE-Header" = R;
                        Caption = 'ZDE Card';
                        Description = 'PSA018.stw New';
                        Image = TileYellow;
                        RunObject = Page "ZDE-Card";
                    }
                    action(Action5025858)
                    {
                        AccessByPermission = TableData "ZDE-Header" = R;
                        Caption = 'ZDE Time Recording';
                        Image = Timesheet;
                        RunObject = Page "ZDE Time Recording";
                    }
                    action(Action50001)
                    {
                        Caption = 'Soft-Terminal Full-Client (Vacation...)';
                        Image = History;
                        RunObject = Page "Soft-Terminal/T";
                    }
                }
            }
            cuegroup("List open ToDos")
            {
                Caption = 'List open ToDos';
                field("Orders Released For Invoicing"; "Orders Released For Invoicing")
                {
                    Image = Checklist;
                }

                actions
                {
                    action("New Task")
                    {
                        AccessByPermission = TableData "Resource Planning Setup" = R;
                        Caption = 'New Task';
                        Image = NewSparkle;
                        RunObject = Page "Resource Planning Setup";
                        RunPageMode = Create;
                    }
                }
            }
            cuegroup("Job Time-Ledger Entires")
            {
                Caption = 'Job Time-Ledger Entires';
                field("JobTimeLedger to Transfer CM"; "JobTimeLedger to Transfer CM")
                {
                    Image = Time;
                }
                field("JobTimeLedger to Transfer LM"; "JobTimeLedger to Transfer LM")
                {
                    Image = Time;
                }
                field("JobTimeLedger to Transfer Old"; "JobTimeLedger to Transfer Old")
                {
                    Image = Time;
                }

                actions
                {
                    action(Action1119300009)
                    {
                        AccessByPermission = TableData "Job Journal Line" = R;
                        Caption = 'Job Journals';
                        RunObject = Page "Job Journal";
                    }
                    action("<Action5025852>")
                    {
                        AccessByPermission = TableData "CRK Account" = R;
                        Caption = 'Travel Recording';
                        Image = NewDocument;
                        RunObject = Page "CRK List";
                    }
                }
            }
            cuegroup("To invoice")
            {
                Caption = 'To invoice';
                field("Invoice Plan CM"; "Invoice Plan CM")
                {
                    Image = Cash;
                    Visible = false;
                }
                field("Invoice Plan LM"; "Invoice Plan LM")
                {
                    Image = Cash;
                    Visible = false;
                }
                field("Invoice Plan Old"; "Invoice Plan Old")
                {
                    Image = Cash;
                    Visible = false;
                }
                field("Job Ledger to Invoice CM"; "Job Ledger to Invoice CM")
                {
                    Image = Cash;
                }
                field("Job Ledger to Invoice LM"; "Job Ledger to Invoice LM")
                {
                    Image = Cash;
                }
                field("Job Ledger to Invoice Old"; "Job Ledger to Invoice Old")
                {
                    Image = Cash;
                }

                actions
                {
                    action(Action1119300032)
                    {
                        AccessByPermission = TableData "Invoice Suggestion Line" = R;
                        Caption = 'Invoice Suggestion';
                        RunObject = Page "Invoice Suggestion";
                    }
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Job Journals")
            {
                Caption = 'Job Journals';
                Image = JobJournal;
                RunObject = Page "Job Journal";
            }
            action("Travel Recording")
            {
                Caption = 'Travel Recording';
                Image = NewDocument;
                RunObject = Page "CRK List";
            }
            action("Invoice Suggestion")
            {
                Caption = 'Invoice Suggestion';
                Image = CashReceiptJournal;
                RunObject = Page "Invoice Suggestion";
            }
            action("Capacity Plan")
            {
                Caption = 'Capacity Plan';
                Image = Capacity;
                RunObject = Page "Res. Capacity Plan";
            }
            action("ZDE Time Recording")
            {
                Caption = 'ZDE Time Recording';
                Image = Timesheet;
                RunObject = Page "ZDE Time Recording";
            }
            action("Soft-Terminal Full-Client (Vacation...)")
            {
                Caption = 'Soft-Terminal Full-Client (Vacation...)';
                Image = History;
                RunObject = Page "Soft-Terminal/T";
            }
            action("New Job")
            {
                Caption = 'New Job';
                Image = NewSparkle;
                RunObject = Page "Job Card";
                RunPageMode = Create;
            }
            action(Forecast)
            {
                Caption = 'Forecast';
                Image = Forecast;
                RunObject = Page "Job Forecast List";
            }
            action("Set Up Cues")
            {
                Caption = 'Set Up Cues';
                Image = Setup;

                trigger OnAction()
                var
                    CueRecordRef: RecordRef;
                begin
                    CueRecordRef.GetTable(Rec);
                    CueSetup.OpenCustomizePageForCurrentUser(CueRecordRef.Number);
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        Reset;
        if not Get then begin
            Init;
            Insert;
        end;

        ActMonth := CalcDate('<-CM>', Today);
        ActMonthEnd := CalcDate('<+CM>', Today);
        LastMonthStart := CalcDate('<-1M>', ActMonth);
        LastMonthEnd := CalcDate('<-1D>', ActMonth);

        SetFilter("Date Filter", '%1..%2', ActMonth, ActMonthEnd);
        SetFilter("Date Filter2", '%1..%2', LastMonthStart, LastMonthEnd);
        SetFilter("Date Filter3", '<%1', LastMonthStart);

        if UserSetup.Get(UserId) then
            SetFilter("Resource Filter", UserSetup."Resource No.");
    end;

    var
        UserSetup: Record "User Setup";
        CueSetup: Codeunit "Cue Setup";
        ActMonth: Date;
        ActMonthEnd: Date;
        LastMonthStart: Date;
        LastMonthEnd: Date;
}

