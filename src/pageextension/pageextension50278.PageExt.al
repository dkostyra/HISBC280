#pragma implicitwith disable
pageextension 50278 HISpageextension50278 extends KVSKBACommissionJournal
{
    layout
    {
        addafter("Commission Amount (LCY)")
        {
            field("HISJob Commission"; Rec."HISJob Commission")
            {
                ApplicationArea = All;
            }
            field("HISJob No."; Rec."HISJob No.")
            {
                ApplicationArea = All;
            }
            field("HISJob Ledger Entry No."; Rec."HISJob Ledger Entry No.")
            {
                ApplicationArea = All;
            }
            field("HISJob Postings Allowed Until"; Rec."HISJob Postings Allowed Until")
            {
                ApplicationArea = All;
            }
        }
    }
    // ToDo : Build up Commission
    // actions
    // {
    //     addafter("Build up Commission")
    //     {
    //         action("HISBuild up Job Commission")
    //         {
    //             ApplicationArea = KVSComm;
    //             Caption = 'Build up Job Commission';
    //             Ellipsis = true;
    //             Image = Setup;
    //             Promoted = true;
    //             PromotedCategory = Process;

    //             trigger OnAction()
    //             var
    //                 comJnlBatchLoc: Record KVSKBACommissionJournalBatch;
    //                 salesPersonLoc: Record "Salesperson/Purchaser";
    //                 buildUpCommissionLoc: Report "HISBuild up Job Commission";
    //             begin
    //                 comJnlBatchLoc.Get(Rec."Journal Template Name", Rec."Journal Batch Name");

    //                 if salesPersonLoc.Get(comJnlBatchLoc."Salesperson Code") then begin
    //                     salesPersonLoc.SetRecFilter;
    //                     buildUpCommissionLoc.SetTableView(salesPersonLoc);
    //                 end;

    //                 buildUpCommissionLoc.SetCurrentJnlBatch(comJnlBatchLoc);
    //                 buildUpCommissionLoc.RunModal;
    //                 Clear(buildUpCommissionLoc);
    //             end;
    //         }
    //         action("HISBuild up Individual Commission")
    //         {
    //             ApplicationArea = KVSComm;
    //             Caption = 'Build up Individual Commission';
    //             Ellipsis = true;
    //             Image = Setup;
    //             Promoted = true;
    //             PromotedCategory = Process;

    //             trigger OnAction()
    //             var
    //                 comJnlBatchLoc: Record "KVSKBACommissionJournalBatch";
    //                 salesPersonLoc: Record "Salesperson/Purchaser";
    //                 buildUpCommissionLoc: Report "Build up Individual Commission";
    //             begin
    //                 comJnlBatchLoc.Get(Rec."Journal Template Name", Rec."Journal Batch Name");

    //                 if salesPersonLoc.Get(comJnlBatchLoc."Salesperson Code") then begin
    //                     salesPersonLoc.SetRecFilter;
    //                     buildUpCommissionLoc.SetTableView(salesPersonLoc);
    //                 end;

    //                 buildUpCommissionLoc.SetCurrentJnlBatch(comJnlBatchLoc);
    //                 buildUpCommissionLoc.RunModal;
    //                 Clear(buildUpCommissionLoc);
    //             end;
    //         }
    //     }
    // }
}

#pragma implicitwith restore
