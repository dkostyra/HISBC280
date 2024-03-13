pageextension 50090 "HISRequisition Lines" extends "Requisition Lines"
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
                ApplicationArea = All;
                Description = 'HIS New';
            }

            field("HISCauser of Demand Name"; Rec."HISCauser of Demand Name")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }
}
