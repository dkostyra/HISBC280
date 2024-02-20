#pragma implicitwith disable
pageextension 50127 HISpageextension50127 extends "Location Card"
{
    // #1..36
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS074  2020-04-28  DAKO   100053968     New Fields - Responsible Code
    //                                                         - Responsible Name
    //                                                         - Whse. Clerk Code
    //                                                         - Whse. Clerk Name
    layout
    {
        addafter(ContactDetails)
        {
            field("HISResponsible No."; Rec."HISResponsible No.")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
            field("HISResponsible Name"; Rec."HISResponsible Name")
            {
                ApplicationArea = All;
                Description = 'HIS New';
                DrillDown = false;
            }
            field("HISWhse. Clerk No."; Rec."HISWhse. Clerk No.")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
            field("HISWhse. Clerk Name"; Rec."HISWhse. Clerk Name")
            {
                ApplicationArea = All;
                Description = 'HIS New';
                DrillDown = false;
            }
        }
    }
}

#pragma implicitwith restore
