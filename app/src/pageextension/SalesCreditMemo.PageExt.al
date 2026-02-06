// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-02-05  AnMa    200169576   Correction ReportUsage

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

    /*
    // Kumvaision hat Aufruf Report bereits eingebunden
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
                            SalesHead: Record "Sales Header";
                        begin
                            SalesHead.Setrange("Document Type", Rec."Document Type");
                            SalesHead.Setrange("No.", rec."No.");
                            if SalesHead.FindFirst() then
                                ReportSelections.PrintForCust(
                                    ReportSelections.Usage::KVSKBASalesProFormaCrMemo, SalesHead, SalesHead.FieldNo("Bill-to Customer No."));
                            //ReportSelections.PrintReport(ReportSelections.Usage::KVSKBASalesProFormaCrMemo, SalesHead);
                        end;
                    }
                }
            }

            addlast(Category_Report)
            {
                actionref(HISKVSPrintProfCrMemo_Promoted; ) { }
            }
        }
    */
}
