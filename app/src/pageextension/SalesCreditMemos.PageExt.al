pageextension 50159 "HISSales Credit Memos" extends "Sales Credit Memos"
{
    actions
    {
        addfirst(Reporting)
        {
            group(HISPrint)
            {
                Caption = 'Print';
                Image = Print;
            }
            action(HISProformaCreditMemo)
            {
                ApplicationArea = All;
                Caption = 'Proforma-Credit Memo';
                Description = 'KVSNew';
                Image = Print;

                trigger OnAction()
                var
                    DocPrintLoc: Codeunit "Document-Print";
                    UsageLoc: Option "Order Confirmation","Work Order","Pick Instruction",,,,,,,,,"Pro Forma Invoice","Pro Forma Credit Memo";
                begin
                    DocPrintLoc.PrintSalesOrder(Rec, UsageLoc::"Pro Forma Credit Memo");
                end;
            }
        }
        addlast(Category_Report)
        {
            actionref(HISProformaCreditMemo_Promoted; HISProformaCreditMemo) { }
        }
    }
}
