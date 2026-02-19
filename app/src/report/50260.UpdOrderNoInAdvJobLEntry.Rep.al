report 50260 HISUpdOrderNoInAdvJobLEntry
{
    ApplicationArea = All;
    Caption = 'Update Order No. in Advance Job Ledger Entry';
    UsageCategory = Administration;
    ProcessingOnly = true;
    Permissions = tabledata KVSADVAdvanceJobLedgerEntry = rm;

    dataset
    {
        dataitem(AdvJobLedgerEntry; KVSADVAdvanceJobLedgerEntry)
        {
            RequestFilterFields = "Job No.", "Posting Date", "HISOrder No.";

            trigger OnPreDataItem()
            begin
                if not Confirm('Bestellnummer für %1 Anzahlungsprojektposten aktualisieren?', true, AdvJobLedgerEntry.Count) then
                    CurrReport.Break();
            end;

            trigger OnAfterGetRecord()
            var
                PurchInvHeader: Record "Purch. Inv. Header";
                PurchHeader: Record "Purchase Header";
                PurchArch: Record "Purchase Header Archive";
                OrderNo: Code[20];
                AdvChainDescr: Text;
            begin
                OrderNo := '';

                if PurchInvHeader.Get(AdvJobLedgerEntry."Document No.") then begin
                    OrderNo := PurchInvHeader."Order No.";

                    if OrderNo = '' then begin
                        if PurchInvHeader."KVSADVAdvance Chain No." <> 0 then
                            PurchInvHeader.CalcFields("KVSADVAdv. Chain Description");
                        AdvChainDescr := PurchInvHeader."KVSADVAdv. Chain Description";

                        if (StrPos(AdvChainDescr, 'Bestellung') <> 0) or (StrPos(AdvChainDescr, 'Order') <> 0) then begin
                            AdvChainDescr := DelStr(AdvChainDescr, 1, StrPos(AdvChainDescr, ' '));
                            AdvChainDescr := DelChr(AdvChainDescr, '=', ' ');

                            if PurchHeader.Get(PurchHeader."Document Type"::Order, AdvChainDescr) or
                               (PurchArch.Get(PurchArch."Document Type"::Order, AdvChainDescr, 1, 1)) then
                                OrderNo := CopyStr(AdvChainDescr, 1, MaxStrLen(OrderNo));
                        end;
                    end;
                end;

                if (OrderNo <> '') and (AdvJobLedgerEntry."HISOrder No." = '') then begin
                    AdvJobLedgerEntry."HISOrder No." := OrderNo;
                    AdvJobLedgerEntry.Modify(false);
                    ModifiedCount += 1;
                end;
            end;

            trigger OnPostDataItem()
            begin
                Message('%1 Anzahlungsprojektposten aktualisiert.', ModifiedCount);
            end;
        }
    }

    var
        ModifiedCount: Integer;
}
