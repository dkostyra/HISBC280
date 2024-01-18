pageextension 50355 HISpageextension50355 extends "Organization Forms List/T"
{

    //Unsupported feature: Property Modification (ModifyAllowed) on ""Organization Forms List/T"(Page 5056292)".

    layout
    {
        modify("Org-Form Code")
        {
            ApplicationArea = All;
        }
        modify("Org-Form Type")
        {
            ApplicationArea = All;
        }
        modify(Description)
        {
            ApplicationArea = All;
        }
        modify("Description 2")
        {
            ApplicationArea = All;
        }
        modify(Active)
        {
            Visible = false;
        }
    }
}

