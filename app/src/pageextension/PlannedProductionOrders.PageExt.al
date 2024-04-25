pageextension 50165 "HISPlanned Production Orders" extends "Planned Production Orders"
{
    layout
    {
        addafter(Description)
        {
            field("HISDescription 2"; Rec."Description 2")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }
}
