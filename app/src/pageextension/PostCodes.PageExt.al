pageextension 50288 "HISPost Codes" extends "Post Codes"
{
    layout
    {
        addafter(County)
        {
            field("HISDistrict Code"; Rec.HISDistrict) { ApplicationArea = All; }
            field("HISDistrict Name"; Rec."HISDistrict Name")
            {
                ApplicationArea = All;
                Editable = false;
            }
        }
    }
}
