pageextension 50190 HISKVSPSAJobPaymPlanningChart extends KVSPSAJobPaymentPlanningChart
{
    layout
    {
        addlast(FactBoxes)
        {
            part(KVSDMSDocuments; KVSDMSDocumentsFactbox)
            {
                ApplicationArea = All;
            }

        }
        addafter(Description)
        {
            field("HISDescription 2"; Rec."HISDescription 2")
            {
                ApplicationArea = All;
            }
        }
        addafter(WorkPackageCode)
        {
            field("HISG/L Account No."; Rec."HISG/L Account No.")
            {
                ApplicationArea = All;
            }
            field("HISCustomer Reference No."; Rec."HISCustomer Reference No.")
            {
                ApplicationArea = All;
            }
            field("HISGuarantee Statement No."; Rec."HISGuarantee Statement No.")
            {
                ApplicationArea = All;
            }
            field("HISGuarantee Statement Status"; Rec."HISGuarantee Statement Status")
            {
                ApplicationArea = All;
            }
            field("HISDate of Invoice"; Rec."HISDate of Invoice")
            {
                ApplicationArea = All;
            }
            field("HISMilestone Date"; Rec."HISMilestone Date")
            {
                ApplicationArea = All;
            }
            field("HISMilestone UserID"; Rec."HISMilestone UserID")
            {
                ApplicationArea = All;
            }
            field("HISPosting Date"; Rec."HISPosting Date")
            {
                ApplicationArea = All;
            }
            field("HISPurch. Inv. Posting Date"; Rec."HISPurch. Inv. Posting Date")
            {
                ApplicationArea = All;
            }
            field("HISPurchase Remaining Amount"; Rec."HISPurchase Remaining Amount")
            {
                ApplicationArea = All;
            }
            field("HISRemaining Amount"; Rec."HISRemaining Amount")
            {
                ApplicationArea = All;
            }
        }
    }
    actions
    {
        addlast(Processing)
        {
            action(HISCopySelectedLines)
            {
                Caption = 'Copy selected Lines', Comment = 'Ausgewählte Zeilen kopieren';
                Image = Copy;
                ApplicationArea = All;

                trigger OnAction()
                var
                    KVSPSAJobPaymentPlanningEntry: Record KVSPSAJobPaymentPlanningEntry;
                    NewKVSPSAJobPaymentPlanningEntry: Record KVSPSAJobPaymentPlanningEntry;
                    QuantityEnter: Page "HISQuantity Enter";
                    CopyQty: Decimal;
                    i: Integer;
                    CopyQtyInt: Integer;
                    NextEntryNo: Integer;
                begin
                    CurrPage.SetSelectionFilter(KVSPSAJobPaymentPlanningEntry);
                    QuantityEnter.SetQuantity(1, HISEnterNoOfCopiesTxt);
                    if QuantityEnter.RunModal() = Action::OK then begin
                        CopyQty := QuantityEnter.GetQuantity();
                        if CopyQty = 0 then
                            exit;
                        CopyQtyInt := ROUND(CopyQty, 1);

                        NewKVSPSAJobPaymentPlanningEntry.Reset();
                        if NewKVSPSAJobPaymentPlanningEntry.FindLast() then
                            NextEntryNo := NewKVSPSAJobPaymentPlanningEntry."Entry No." + 1
                        else
                            NextEntryNo := 1;

                        for i := 1 to CopyQtyInt do
                            if KVSPSAJobPaymentPlanningEntry.FindSet(false) then
                                repeat
                                    NewKVSPSAJobPaymentPlanningEntry.Init();
                                    NewKVSPSAJobPaymentPlanningEntry.TransferFields(KVSPSAJobPaymentPlanningEntry);
                                    NewKVSPSAJobPaymentPlanningEntry."Entry No." := NextEntryNo;
                                    NewKVSPSAJobPaymentPlanningEntry."Invoice No." := '';
                                    NewKVSPSAJobPaymentPlanningEntry."Invoice Line No." := 0;
                                    NewKVSPSAJobPaymentPlanningEntry."Net Amount" := 0;
                                    NewKVSPSAJobPaymentPlanningEntry."Net Amount (LCY)" := 0;
                                    NewKVSPSAJobPaymentPlanningEntry."HISMilestone Date" := 0D;
                                    NewKVSPSAJobPaymentPlanningEntry."Milestone Passed" := false;
                                    NewKVSPSAJobPaymentPlanningEntry."HISMilestone UserID" := '';
                                    NewKVSPSAJobPaymentPlanningEntry."HISPosting Date" := 0D;
                                    NewKVSPSAJobPaymentPlanningEntry.Insert(true);
                                    NextEntryNo += 1;
                                until KVSPSAJobPaymentPlanningEntry.Next() = 0;
                    end;
                end;
            }
        }
    }
    var
        HISEnterNoOfCopiesTxt: Label 'Enter quantity of copies', Comment = 'Bitte Anzahl Kopien eingeben';

    trigger OnAfterGetCurrRecord()
    var
    begin
        CurrPage.KVSDMSDocuments.Page.SetSourceRecord(Rec);
    end;
}