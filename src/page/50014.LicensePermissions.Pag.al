#pragma implicitwith disable
page 50014 "HISLicense Permissions"
{
    ApplicationArea = All;
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-30  stw     1594         created

    Caption = 'License Permissions';
    Editable = false;
    PageType = List;
    SourceTable = "License Permission";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Object Type"; Rec."Object Type") { }
                field("Object Number"; Rec."Object Number") { }
                field("Read Permission"; Rec."Read Permission") { }
                field("Insert Permission"; Rec."Insert Permission") { }
                field("Modify Permission"; Rec."Modify Permission") { }
                field("Delete Permission"; Rec."Delete Permission") { }
                field("Execute Permission"; Rec."Execute Permission") { }
                field("Limited Usage Permission"; Rec."Limited Usage Permission") { }
            }
        }
    }
}

#pragma implicitwith restore
