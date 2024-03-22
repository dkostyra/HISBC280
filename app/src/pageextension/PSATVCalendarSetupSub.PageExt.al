pageextension 50135 "HISPSATVCalendarSetupSub" extends KVSPSATVCalendarSetupSub
{
    layout
    {
        addafter("Navision Calendar Code")
        {
            field("HISSAP Region Code"; Rec."HISSAP Region Code")
            {
                ApplicationArea = All;
            }
        }
    }
}