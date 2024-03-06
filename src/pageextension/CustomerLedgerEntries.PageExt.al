#pragma implicitwith disable
pageextension 50010 "HISCustomer Ledger Entries" extends "Customer Ledger Entries"
{
    layout
    {
        modify("Pmt. Discount Date")
        {
            //Unsupported feature: Property Modification (Name) on ""Pmt. Discount Date"(Control 18)".

            //Unsupported feature: Property Modification (SourceExpr) on ""Pmt. Discount Date"(Control 18)".

            Visible = false;
        }
        addafter("On Hold")
        {
            field("HISLast Issued Reminder Level"; Rec."Last Issued Reminder Level")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
        }
        addafter("OPP Installment Entry")
        {
            field("HISDocument Date"; Rec."Document Date")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISCustomer Posting Group"; Rec."Customer Posting Group")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
        }
    }
    actions
    {
        addafter(ShowDocumentAttachment)
        {
            action("HISExport KWP")
            {
                ApplicationArea = All;
                Caption = 'Export KWP';
                Description = 'HIS New';
                Image = Export;
                RunObject = report "HISCreate KWP Export";
            }
        }
    }
}

#pragma implicitwith restore
