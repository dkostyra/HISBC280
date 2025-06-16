pageextension 50288 "HISPost Codes" extends "Post Codes"
{
    layout
    {
        addafter(County)
        {
            field("HISDistrict Code"; Rec.HISDistrict)
            {
                ApplicationArea = all;
            }
            field("HISDistrict Name"; Rec."HISDistrict Name")
            {
                Editable = false;
                ApplicationArea = all;
            }
        }
    }
}
