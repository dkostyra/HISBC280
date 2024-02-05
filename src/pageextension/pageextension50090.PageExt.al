pageextension 50090 HISpageextension50090 extends "Requisition Lines"
{
    // #1..20
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS259  2021-05-17  DAKO    200044608    New Fields "Direct Unit Cost", "Causer of Demand Name"
    layout
    {
        addafter("Location Code")
        {
            field("HISDirect Unit Cost"; Rec."Direct Unit Cost")
            {
                Description = 'HIS New';
                ApplicationArea = All;
            }

            field("HISCauser of Demand Name"; Rec."HISCauser of Demand Name")
            {
                Visible = false;
                ApplicationArea = All;
            }
        }
    }
}

