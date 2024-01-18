tableextension 50327 HIStableextension50327 extends "TempVision Setup Vol.2/T"
{
    fields
    {
        modify("GE/Filter Planning Lines")
        {
            OptionCaption = 'Begin of Current Year,Begin of Current Period,Without Filter';

            //Unsupported feature: Property Modification (OptionString) on ""GE/Filter Planning Lines"(Field 6)".

        }
        modify("GE/Standard Vacation 1")
        {
            Caption = 'GE/Standard Vacation 1';
        }
        modify("GE/Standard Vacation 2")
        {
            Caption = 'GE/Standard Vacation 2';
        }
        modify("GE/Standard Vacation 3")
        {
            Caption = 'GE/Standard Vacation 3';
        }
        modify("GE/Standard Vacation 4")
        {
            Caption = 'GE/Standard Vacation 4';
        }
        modify("GE/Standard Vacation 5")
        {
            Caption = 'GE/Standard Vacation 5';
        }
        modify("GE/Agreed Vacation Comp. 1")
        {
            Caption = 'GE/Agreed Vacation Comp. 1';
        }
        modify("GE/Agreed Vacation Comp. 2")
        {
            Caption = 'GE/Agreed Vacation Comp. 2';
        }
        modify("GE/Agreed Vacation Comp. 3")
        {
            Caption = 'GE/Agreed Vacation Comp. 3';
        }
        modify("GE/Agreed Vacation Comp. 4")
        {
            Caption = 'GE/Agreed Vacation Comp. 4';
        }
        modify("GE/Agreed Vacation Comp. 5")
        {
            Caption = 'GE/Agreed Vacation Comp. 5';
        }
        modify("GE/Agreed Vacation Comp. 6")
        {
            Caption = 'GE/Agreed Vacation Comp. 6';
        }
        modify("DS/Def. Entry Absent Days")
        {
            OptionCaption = 'Number,Description 2,Symbol,Character';
        }
        field(312; "HISGE/Handic.Car.Fwd.Pr.Y. Active"; Boolean)
        {
            Caption = 'GE/Handic.Car.Fwd.Pr.Y. Active';
        }
    }

    var
        GrUserLine2: Record "User Line Vol.2/T";
}

