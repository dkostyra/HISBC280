page 50108 "HISRef. Unit Posting Setup"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-29  stw     1015         Created

    Caption = 'Ref. Unit Posting Setup';
    PageType = List;
    SourceTable = "Ref. Unit Posting Setup";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Reference Unit Code"; "Reference Unit Code")
                {
                    Visible = false;
                }
                field("Starting Date"; "Starting Date")
                {
                }
                field("Resource Group No."; "Resource Group No.")
                {
                }
                field("Resp. Center identical"; "Resp. Center identical")
                {
                }
                field("Admin. Project Code"; "Admin. Project Code")
                {
                }
                field("Proj. Acc. Direct Cost"; "Proj. Acc. Direct Cost")
                {
                }
                field("Cost Type Direct Cost"; "Cost Type Direct Cost")
                {
                }
                field("Fix % Direct Cost"; "Fix % Direct Cost")
                {
                }
                field("Proj. Acc. Overhead Cost"; "Proj. Acc. Overhead Cost")
                {
                }
                field("Cost Type Overhead Cost"; "Cost Type Overhead Cost")
                {
                }
                field("Fix % Overhead Cost"; "Fix % Overhead Cost")
                {
                }
                field("Car Share"; "Car Share")
                {
                }
                field("Proj. Acc. Car Share"; "Proj. Acc. Car Share")
                {
                }
                field("Cost Type Car Share"; "Cost Type Car Share")
                {
                }
                field("Fix % Car Share"; "Fix % Car Share")
                {
                }
            }
        }
    }

    actions
    {
    }
}

