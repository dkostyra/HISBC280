pageextension 50482 HISpageextension50482 extends "Soft-Terminal List/T"
{
    layout
    {
        modify(GdFrDate)
        {
            ApplicationArea = All;
        }
        modify(GdToDate)
        {
            ApplicationArea = All;
        }
        modify(GnTarifVac)
        {
            Caption = 'Standard Vacation';
            ApplicationArea = All;
        }
        modify(GnTarifVacCarFwd)
        {
            ApplicationArea = All;
        }
        modify(GnTarifVacPlanned)
        {
            ApplicationArea = All;
        }
        modify(GnRemVacPlanned)
        {
            ApplicationArea = All;
        }
        modify("Values Car. Fwd.")
        {
            ApplicationArea = All;
        }
        modify("Balances Period")
        {
            ApplicationArea = All;
        }
        modify("Balances Total")
        {
            ApplicationArea = All;
        }
        modify("Presence Times")
        {
            ApplicationArea = All;
        }
        modify(GnFAN1000)
        {
            ApplicationArea = All;
        }
        modify(GnFAN1210)
        {
            ApplicationArea = All;
        }
        modify(GnFAN682)
        {
            ApplicationArea = All;
        }
        modify(Control1113500070)
        {
            ApplicationArea = All;
        }
    }
    actions
    {
        modify(BtnTimeCard)
        {
            ApplicationArea = All;
        }
    }

    //Unsupported feature: Property Modification (Subtype) on "GrUserLine(Variable 1113500019)".

    //var
    //>>>> ORIGINAL VALUE:
    //GrUserLine : "User Line/T";
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GrUserLine : "User Line Vol.1/T";
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "TgText052(Variable 1113500029)".

    //var
    //>>>> ORIGINAL VALUE:
    //TgText052 : DEU=Tarifurlaub verplant;ENU=Agreed Vacation Planned;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //TgText052 : DEU=Urlaub verplant;ENU=Agreed Vacation Planned;
    //Variable type has not been exported.

    //Unsupported feature: Property Modification (Name) on "Def1(PROCEDURE 2)".

}

