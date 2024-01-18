page 50031 "HISEquipment Entry List"
{
    // New Fields "Manufacturer","Model",Manufacturer Serial No."

    Caption = 'Equipment Entry List';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = List;
    SourceTable = "Equipment Check Entry";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(ID; ID)
                {
                    Visible = false;
                }
                field("Entry No."; "Entry No.")
                {
                }
                field("Entry Type"; "Entry Type")
                {
                }
                field("Entry Date"; "Entry Date")
                {
                }
                field("Date"; Date)
                {
                }
                field("Test Type"; "Test Type")
                {
                }
                field("Test Result"; "Test Result")
                {
                }
                field("Handover to Resource No."; "Handover to Resource No.")
                {
                }
                field("Handover to Resouce Name"; "Handover to Resouce Name")
                {
                }
                field(Open; Open)
                {
                }
                field("Equipment No."; "Equipment No.")
                {
                }
                field("Test Description"; "Test Description")
                {
                }
                field("Test Comment"; "Test Comment")
                {
                }
                field("User ID"; "User ID")
                {
                }
                field(Responsible; Responsible)
                {
                }
                field("Responsible Name"; "Responsible Name")
                {
                }
                field("Internal Test"; "Internal Test")
                {
                }
                field("Test Responsibility"; "Test Responsibility")
                {
                }
                field("Test Responsible Name"; "Test Responsible Name")
                {
                }
                field("Promised Test Date"; "Promised Test Date")
                {
                }
                field(Type; Type)
                {
                }
                field("No."; "No.")
                {
                }
                field(Description; Description)
                {
                }
                field("Dimension Code"; "Dimension Code")
                {
                }
                field("Location Code"; "Location Code")
                {
                }
                field("Current Location Code"; "Current Location Code")
                {
                }
                field(Manufacturer; Manufacturer)
                {
                }
                field(Model; Model)
                {
                }
                field("Serial No. Manufacturer"; "Serial No. Manufacturer")
                {
                }
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                }
                field("Resource blocked"; "Resource blocked")
                {
                }
                field("Department Code"; "Department Code")
                {
                }
                field("Department Name"; "Department Name")
                {
                }
                field("Supervisor No."; "Supervisor No.")
                {
                }
                field("Supervisor Name"; "Supervisor Name")
                {
                }
                field("Organizationally respons. Code"; "Organizationally respons. Code")
                {
                }
                field("Organizationally respons. Name"; "Organizationally respons. Name")
                {
                }
                field("Blocked Since"; "Blocked Since")
                {
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        if ("Entry Type" = "Entry Type"::test) and Open then begin
            if Date <= Today then
                bAttention := true
            else
                bAttention := false;
        end else
            bAttention := false;
    end;

    var
        bAttention: Boolean;
}

