pageextension 50010 "HISCustomer Ledger Entries" extends "Customer Ledger Entries"
{
    layout
    {
        addafter("On Hold")
        {
            field("HISLast Issued Reminder Level"; Rec."Last Issued Reminder Level")
            {
                ApplicationArea = All;
                Editable = false;
            }
        }
        modify("Customer Posting Group")
        {
            Visible = true;
        }
        addafter("Pmt. Discount Date")
        {
            field("HISDue Date adjusted"; Rec."HISDue Date adjusted")
            {
                ApplicationArea = All;
                Editable = true;
                Visible = false;
            }
        }
    }
    // TODO HIS - Is there any use after HWS Reloaded?
    actions
    {
        addlast("F&unctions")
        {
            action(HISExportKWP)
            {
                ApplicationArea = All;
                Caption = 'Export KWP';
                Image = Export;
                RunObject = report "HISCreate KWP Export";
            }
        }
    }
}
