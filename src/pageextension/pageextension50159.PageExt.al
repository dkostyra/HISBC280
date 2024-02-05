pageextension 50159 HISpageextension50159 extends "Sales Credit Memos"
{
    // #1..27
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-30  stw     270          Insert new action to print Proforma Credit Memo
    actions
    {
        addfirst(reporting)
        {
            group(HISPrint)
            {
                Caption = 'Print';
                Description = 'KVS New';
                Image = Print;
            }
            action("HISProforma-Credit Memo")
            {
                Caption = 'Proforma-Credit Memo';
                Description = 'KVSNew';
                Image = Print;
                Promoted = true;
                PromotedCategory = "Report";
                ApplicationArea = All;

                trigger OnAction()
                var
                    DocPrintLoc: Codeunit "Document-Print";
                    UsageLoc: Option "Order Confirmation","Work Order","Pick Instruction",,,,,,,,,"Pro Forma Invoice","Pro Forma Credit Memo";
                begin
                    // START KVS001.stw
                    DocPrintLoc.PrintSalesOrder(Rec, UsageLoc::"Pro Forma Credit Memo");
                    // STOP KVS001.stw
                end;
            }
        }
    }
}

