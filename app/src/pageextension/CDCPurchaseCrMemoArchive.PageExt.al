pageextension 50649 HISCDCPurchaseCrMemoArchive extends "CDC Purchase Cr. Memo Archive"
{
    layout
    {
        addafter(Status)
        {
            field("HISaWF - Project No."; Rec."HISaWF - Project No.") { ApplicationArea = All; }
            field("HISaWF - Responsibility Center"; Rec."HISaWF - Responsibility Center") { ApplicationArea = All; }
        }
    }
}
