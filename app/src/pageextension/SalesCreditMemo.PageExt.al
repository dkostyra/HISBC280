pageextension 50023 HISSalesCreditMemo extends "Sales Credit Memo"
{
    layout
    {
        modify("Posting Description")
        {
            Visible = true;
        }
        addafter("VAT Bus. Posting Group")
        {
            field(HISCorrection; Rec.Correction) { ApplicationArea = All; }
        }
        addafter("EU 3-Party Trade")
        {
            field("HISCompany Location Code"; Rec."HISCompany Location Code") { ApplicationArea = All; }
        }
        addafter("Reason Code")
        {
            field("HISFinish Entry"; Rec."HISFinish Entry") { ApplicationArea = All; Editable = true; }
        }
    }
    actions
    {
        addfirst(Reporting)
        {
            group(HISKVSPrint)
            {
                Caption = 'Print';

                action(HISKVSPrintProfCrMemo)
                {
                    ApplicationArea = All;
                    Caption = 'Proforma-Credit Memo';
                    Image = Print;

                    trigger OnAction()
                    var
                        ReportSelections: Record "Report Selections";
                    begin
                        ReportSelections.PrintForCust(
                             ReportSelections.Usage::HISSalesProFormaCreditMemo, Rec, Rec.FieldNo("Bill-to Customer No."));
                    end;
                }
            }
        }
        addlast(Category_Report)
        {
            actionref(HISKVSPrintProfCrMemo_Promoted; HISKVSPrintProfCrMemo) { }
        }
    }
}
