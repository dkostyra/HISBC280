report 50004 HISUpdOrderNoInJobLedgerEntry
{
    ApplicationArea = All;
    Caption = 'UpdOrderNoInJobLedgerEntry';
    UsageCategory = Administration;
    ProcessingOnly = true;
    Permissions = tabledata "Job Ledger Entry" = rm, tabledata KVSADVAdvanceJobLedgerEntry = rm;
    dataset
    {
        dataitem(JobLedgerEntry; "Job Ledger Entry")
        {
            RequestFilterFields = "Job No.", "Posting Date";
            DataItemTableView = sorting("Posting Date") where("Entry Type" = const(Usage), "HIS Order No." = const(''));
            trigger OnPreDataItem()
            var
                ConfirmLabel: Label 'Do you really want to update %1 Job Ledger Entries with associated Advance Job Ledger Entries?';
            begin
                if not Confirm(ConfirmLabel, true, JobLedgerEntry.Count) then
                    CurrReport.Break();
                f.Open('#########1# Entries modified');
            end;

            trigger OnAfterGetRecord()
            var
                PurchRcptHeader: Record "Purch. Rcpt. Header";
                PurchInvHeader: record "Purch. Inv. Header";
                AdvJobLedgerEntry: Record KVSADVAdvanceJobLedgerEntry;
                OrderNo: Code[20];

            begin
                if PurchRcptHeader.get(JobLedgerEntry."Document No.") then
                    OrderNo := PurchRcptHeader."Order No."
                else
                    if PurchInvHeader.Get(JobLedgerEntry."Document No.") then begin
                        OrderNo := PurchInvHeader."Order No.";
                        if OrderNo <> '' then begin

                            AdvJobLedgerEntry.SetRange("Advance Chain No.", PurchInvHeader."KVSADVAdvance Chain No.");
                            AdvJobLedgerEntry.SetRange("Document No.", PurchInvHeader."No.");
                            if AdvJobLedgerEntry.FindLast() then begin
                                AdvJobLedgerEntry."HISOrder No." := OrderNo;
                                AdvJobLedgerEntry.Modify(false);
                            end;
                        end;
                    end;

                if (OrderNo <> '') and (JobLedgerEntry."HIS Order No." = '') then begin
                    JobLedgerEntry."HIS Order No." := OrderNo;
                    JobLedgerEntry.Modify(false);
                    i += 1;
                end;
                f.Update(1, i);
            end;

            trigger OnPostDataItem()
            var
                MessageLabel: Label '%1 Job Ledger Entries modified.';
            begin
                f.Close();
                Message(MessageLabel, i);
            end;
        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                group(GroupName)
                {
                }
            }
        }
        actions
        {
            area(Processing)
            {
            }
        }
    }
    var
        f: Dialog;
        i: Integer;
}
