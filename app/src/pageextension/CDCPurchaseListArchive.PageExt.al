pageextension 50653 HISCDCPurchaseListArchive extends "CDC Purchase List Archive"
{
    layout
    {
        addafter("Currency Code")
        {
            field("HISaWF - Project No."; Rec."HISaWF - Project No.")
            {
                ApplicationArea = All;
                Description = 'HIS';
            }
            field("HISaWF - Responsibility Center"; Rec."HISaWF - Responsibility Center")
            {
                ApplicationArea = All;
                Description = 'HIS';
            }
        }
    }
}
