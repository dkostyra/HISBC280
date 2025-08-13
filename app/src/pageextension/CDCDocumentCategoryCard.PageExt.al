pageextension 50637 HISCDCDocumentCategoryCard extends "CDC Document Category Card"
{
    layout
    {
        addafter(Description)
        {
            field("HISDocument Type"; Rec."HISDocument Type") { ApplicationArea = All; }
        }
    }
}
