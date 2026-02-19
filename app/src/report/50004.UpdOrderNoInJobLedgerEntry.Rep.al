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
            RequestFilterFields = "Job No.", "Posting Date", "HIS Order No.";
            DataItemTableView = sorting("Posting Date") where("Entry Type" = const(Usage));
            trigger OnPreDataItem()
            var
                ConfirmLabel: Label 'Do you really want to update %1 Job Ledger Entries with associated Advance Job Ledger Entries?';
            begin
                if not Confirm(ConfirmLabel, true, JobLedgerEntry.Count) then
                    CurrReport.Break();
                f.Open('#########1# Job Ledger Entries #########2# Advance Job Ledger Entries modified. Counter ##########3# AdvChainOrder #############4#');
            end;

            trigger OnAfterGetRecord()
            var
                PurchRcptHeader: Record "Purch. Rcpt. Header";
                PurchInvHeader: record "Purch. Inv. Header";
                PurchHeader: Record "Purchase Header";
                PurchArch: Record "Purchase Header Archive";
                AdvJobLedgerEntry: Record KVSADVAdvanceJobLedgerEntry;
                OrderNo: Code[20];
                AdvChainDescr: Text;

            begin
                k += 1;
                OrderNo := '';
                if PurchRcptHeader.get(JobLedgerEntry."Document No.") then
                    OrderNo := PurchRcptHeader."Order No."
                else
                    if PurchInvHeader.Get(JobLedgerEntry."Document No.") then begin
                        OrderNo := PurchInvHeader."Order No.";
                        if OrderNo = '' then begin
                            if PurchInvHeader."KVSADVAdvance Chain No." <> 0 then
                                PurchInvHeader.CalcFields("KVSADVAdv. Chain Description");
                            AdvChainDescr := PurchInvHeader."KVSADVAdv. Chain Description";
                            if (Strpos(AdvChainDescr, 'Bestellung') <> 0) or (StrPos(AdvChainDescr, 'Order') <> 0) then begin
                                AdvChainDescr := DelStr(AdvChainDescr, 1, StrPos(AdvChainDescr, ' '));
                                AdvChainDescr := DelChr(AdvChainDescr, '=', ' ');
                                if PurchHeader.get(PurchHeader."Document Type"::Order, AdvChainDescr) or
                                   (PurchArch.Get(PurchArch."Document Type"::Order, AdvChainDescr, 1, 1)) then
                                    OrderNo := CopyStr(AdvChainDescr, 1, MaxStrLen(OrderNo));
                            end
                        end;



                        if OrderNo <> '' then begin

                            AdvJobLedgerEntry.SetRange("Advance Chain No.", PurchInvHeader."KVSADVAdvance Chain No.");
                            AdvJobLedgerEntry.SetRange("Document No.", PurchInvHeader."No.");
                            if AdvJobLedgerEntry.FindLast() then begin
                                AdvJobLedgerEntry."HISOrder No." := OrderNo;
                                AdvJobLedgerEntry.Modify(false);
                                j += 1;
                            end;
                        end;
                    end;

                if (OrderNo <> '') and (JobLedgerEntry."HIS Order No." = '') then begin
                    JobLedgerEntry."HIS Order No." := OrderNo;
                    JobLedgerEntry.Modify(false);
                    i += 1;
                end;
                f.Update(1, i);
                f.Update(2, j);
                f.Update(3, k);
                f.Update(4, AdvChainDescr);
            end;

            trigger OnPostDataItem()
            var
                MessageLabel: Label '%1 Job Ledger Entries %2 Advance Ledger Entries modified.';
            begin
                f.Close();
                Message(MessageLabel, i, j);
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
        i, j, k : Integer;
}
