#pragma implicitwith disable
pageextension 50277 HISpageextension50277 extends KVSKBACommissionEntries
{
    layout
    {
        addafter("Salesperson Code")
        {
            field("HISJob Commission"; Rec."HISJob Commission")
            {
                Editable = false;
            }
            field("HISJob No."; Rec."HISJob No.")
            {
                Editable = false;
            }
            field("HISJob Ledger Entry No."; Rec."HISJob Ledger Entry No.")
            {
                Editable = false;
            }
            field("HISJob Postings Allowed Until"; Rec."HISJob Postings Allowed Until")
            {
            }
        }
    }
}

#pragma implicitwith restore

