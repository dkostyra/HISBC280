pageextension 50314 "HISFA Posting Groups" extends "FA Posting Groups"
{
    layout
    {
        addafter(Code)
        {
            field("HISG/L Account Name"; Rec."HISG/L Account Name")
            {
                ApplicationArea = All;
            }
        }
    }
}
