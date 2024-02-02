#pragma implicitwith disable
pageextension 50010 HISpageextension50010 extends "Customer Ledger Entries"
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
                Description = 'HIS New';
            }
        }
        addafter("OPP Installment Entry")
        {
            field("HISDocument Date"; Rec."Document Date")
            {
                Description = 'KVS New';
            }
            field("HISCustomer Posting Group"; Rec."Customer Posting Group")
            {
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
                Caption = 'Export KWP';
                Description = 'HIS New';
                Image = Export;
                RunObject = Report "HISCreate KWP Export";
            }
        }
    }
}

#pragma implicitwith restore

