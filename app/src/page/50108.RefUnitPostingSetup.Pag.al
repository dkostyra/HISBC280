page 50108 "HISRef. Unit Posting Setup"
{
    ApplicationArea = All;
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-29  stw     1015         Created

    Caption = 'Ref. Unit Posting Setup';
    PageType = List;
    SourceTable = "HISRef. Unit Posting Setup";

    layout
    {
        area(Content)
        {
            repeater(RepeaterCtrl)
            {
                field("Reference Unit Code"; Rec."Reference Unit Code")
                {
                    Visible = false;
                }
                field("Starting Date"; Rec."Starting Date") { }
                field("Resource Group No."; Rec."Resource Group No.") { }
                field("Resp. Center identical"; Rec."Resp. Center identical") { }
                field("Admin. Project Code"; Rec."Admin. Project Code") { }
                field("Proj. Acc. Direct Cost"; Rec."Proj. Acc. Direct Cost") { }
                field("Cost Type Direct Cost"; Rec."Cost Type Direct Cost") { }
                field("Fix % Direct Cost"; Rec."Fix % Direct Cost") { }
                field("Proj. Acc. Overhead Cost"; Rec."Proj. Acc. Overhead Cost") { }
                field("Cost Type Overhead Cost"; Rec."Cost Type Overhead Cost") { }
                field("Fix % Overhead Cost"; Rec."Fix % Overhead Cost") { }
                field("Car Share"; Rec."Car Share") { }
                field("Proj. Acc. Car Share"; Rec."Proj. Acc. Car Share") { }
                field("Cost Type Car Share"; Rec."Cost Type Car Share") { }
                field("Fix % Car Share"; Rec."Fix % Car Share") { }
            }
        }
    }
}
