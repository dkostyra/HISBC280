#pragma implicitwith disable
pageextension 50232 HISpageextension50232 extends "KVSPSAJob Controling List Part"
{
    // #1..25
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-26  stw     111          Add Columns
    //                                       - Responsible Name
    //                                       - Sell-to name
    //                                       - Bill to Name
    layout
    {
        addafter(No)
        {
            field("HISSell-to Name"; Rec."Sell-to Customer Name")
            {
                Description = 'KVS New';
            }
            field("HISBill-to Name"; Rec."Bill-to Name")
            {
                Description = 'KVS New';
            }
        }
        addafter(PersonResponsible)
        {
            field("HISResponsible Name"; Rec."KVSPSAResponsible Name")
            {
                Description = 'KVS New';
                DrillDown = false;
            }
        }
    }
}

#pragma implicitwith restore

