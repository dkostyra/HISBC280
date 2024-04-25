pageextension 50166 "HISFirm Planned Prod. Orders" extends "Firm Planned Prod. Orders"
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

