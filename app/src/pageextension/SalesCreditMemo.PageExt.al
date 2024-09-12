pageextension 50023 "HISSales Credit Memo" extends "Sales Credit Memo"
{
    layout
    {
        modify("Posting Description")
        {
            Visible = true;
        }
        addafter("VAT Bus. Posting Group")
        {
            field(HISCorrection; Rec.Correction)
            {
                ApplicationArea = All;
            }
        }
        addafter("EU 3-Party Trade")
        {
            field("HISCompany Location Code"; Rec."HISCompany Location Code")
            {
                ApplicationArea = All;
            }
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
                        DocumentPrintLoc: Codeunit "Document-Print";
                        UsageLoc: Option "Order Confirmation","Work Order","Pick Instruction",,,,,,,,,"Pro Forma Invoice","Pro Forma Credit Memo";
                    begin
                        DocumentPrintLoc.PrintSalesOrder(Rec, UsageLoc::"Pro Forma Credit Memo");
                    end;
                }
            }
        }
        addlast(Category_Report)
        {
            actionref(HISKVSPrintProfCrMemo_Promoted; HISKVSPrintProfCrMemo)
            {
            }
        }
    }
}
