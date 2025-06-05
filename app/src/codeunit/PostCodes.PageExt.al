pageextension 50288 "HISPost Codes" extends "Post Codes"
{
    layout
    {
        addafter(County)
        {
            field("HISFederal Region Code"; Rec."HISFederal Region Code")
            {
                ApplicationArea = all;
            }
            field("HISFederal Region Name"; Rec."HISFederal Region Name")
            {
                Editable = false;
                ApplicationArea = all;
            }
        }
    }
}
