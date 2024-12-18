pageextension 50085 "HISSales & Receivables Setup" extends "Sales & Receivables Setup"
{
    layout
    {
        addafter(Archiving)
        {
            field("HISAdvance Entry mandatory"; Rec."HISAdvance Entry mandatory")
            {
                ApplicationArea = All;
            }
            group("Hörmann")
            {
                Caption = 'Hörmann', Locked = true;
                field("HISText Code for Sales Invoice"; Rec."HISText Code for Sales Invoice")
                {
                    ApplicationArea = All;
                }
                field(HISTextCodeforSalesCrMemo; Rec.HISTextCodeforSalesCrMemo)
                {
                    ApplicationArea = All;
                }
                field(HISPrintPaymInfoonSalesInv; Rec.HISPrintPaymInfoonSalesInv)
                {
                    ApplicationArea = All;
                }
                field("HISPrint VAT Registration No."; Rec."HISPrint VAT Registration No.")
                {
                    ApplicationArea = All;
                }
                field(HISNoDocumentPostingwoJobNo; Rec.HISNoDocumentPostingwoJobNo)
                {
                    ApplicationArea = All;
                }
                field("HISPerformance Date Necessary"; Rec."HISPerformance Date Necessary")
                {
                    ApplicationArea = All;
                }
                field(HISAllownottoprintSalesLines; Rec.HISAllownottoprintSalesLines)
                {
                    ApplicationArea = All;
                }
                field("HISPrint Resp.-Center Addr."; Rec."HISPrint Resp.-Center Addr.")
                {
                    ApplicationArea = All;
                }
                field("HISUse Job Commission Grp."; Rec."HISUse Job Commission Grp.")
                {
                    ApplicationArea = All;
                }
                field("HISShow Proforma Caption Bool"; Rec."HISShow Proforma Caption Bool")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
