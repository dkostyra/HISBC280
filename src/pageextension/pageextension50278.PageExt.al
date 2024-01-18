pageextension 50278 HISpageextension50278 extends "Commission Journal"
{
    layout
    {
        addafter("Commission Amount (LCY)")
        {
            field("HISJob Commission"; "Job Commission")
            {
            }
            field("HISJob No."; "Job No.")
            {
            }
            field("HISJob Ledger Entry No."; "Job Ledger Entry No.")
            {
            }
            field("HISJob Postings Allowed Until"; "Job Postings Allowed Until")
            {
            }
        }
    }
    actions
    {
        addafter("Build up Commission")
        {
            action("HISBuild up Job Commission")
            {
                ApplicationArea = KVSComm;
                Caption = 'Build up Job Commission';
                Ellipsis = true;
                Image = Setup;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    comJnlBatchLoc: Record "Commission Journal Batch";
                    salesPersonLoc: Record "Salesperson/Purchaser";
                    buildUpCommissionLoc: Report "Build up Job Commission";
                begin
                    comJnlBatchLoc.Get("Journal Template Name", "Journal Batch Name");

                    if salesPersonLoc.Get(comJnlBatchLoc."Salesperson Code") then begin
                        salesPersonLoc.SetRecFilter;
                        buildUpCommissionLoc.SetTableView(salesPersonLoc);
                    end;

                    buildUpCommissionLoc.SetCurrentJnlBatch(comJnlBatchLoc);
                    buildUpCommissionLoc.RunModal;
                    Clear(buildUpCommissionLoc);
                end;
            }
            action("HISBuild up Individual Commission")
            {
                ApplicationArea = KVSComm;
                Caption = 'Build up Individual Commission';
                Ellipsis = true;
                Image = Setup;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    comJnlBatchLoc: Record "Commission Journal Batch";
                    salesPersonLoc: Record "Salesperson/Purchaser";
                    buildUpCommissionLoc: Report "Build up Individual Commission";
                begin
                    comJnlBatchLoc.Get("Journal Template Name", "Journal Batch Name");

                    if salesPersonLoc.Get(comJnlBatchLoc."Salesperson Code") then begin
                        salesPersonLoc.SetRecFilter;
                        buildUpCommissionLoc.SetTableView(salesPersonLoc);
                    end;

                    buildUpCommissionLoc.SetCurrentJnlBatch(comJnlBatchLoc);
                    buildUpCommissionLoc.RunModal;
                    Clear(buildUpCommissionLoc);
                end;
            }
        }
    }
}

