#pragma implicitwith disable
pageextension 50143 "HISPostedPhysInvtOrderList" extends "Posted Phys. Invt. Order List"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS098  2020-08-19  DAKO    100056876    Person Responsible Visible FALSE,New Field "Responsible Resource Name",
    layout
    {
        modify("Person Responsible")
        {
            Description = 'HIS Visible FALSE';
            Visible = false;
        }
        addafter("No. Finished Recordings")
        {
            field("HISResponsible Resource Name"; Rec."HISResponsible Resource Name")
            {
                ApplicationArea = All;
                Description = 'HIS New';
                DrillDown = false;
            }
        }
    }
}

#pragma implicitwith restore
