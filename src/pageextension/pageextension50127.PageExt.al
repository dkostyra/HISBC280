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
            field("HISResponsible No."; "Responsible No.")
            {
                Description = 'HIS New';
            }
            field("HISResponsible Name"; "Responsible Name")
            {
                Description = 'HIS New';
                DrillDown = false;
            }
            field("HISWhse. Clerk No."; "Whse. Clerk No.")
            {
                Description = 'HIS New';
            }
            field("HISWhse. Clerk Name"; "Whse. Clerk Name")
            {
                Description = 'HIS New';
                DrillDown = false;
            }
        }
    }
}

