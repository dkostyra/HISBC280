page 50031 "HISEquipment Entry List"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Equipment Entry List';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = List;
    SourceTable = "HISEquipment Check Entry";

    layout
    {
        area(Content)
        {
            repeater(RepeaterCtrl)
            {
                field(ID; Rec.ID)
                {
                    Visible = false;
                }
                field("Entry No."; Rec."Entry No.") { }
                field("Entry Type"; Rec."Entry Type") { }
                field("Entry Date"; Rec."Entry Date") { }
                field("Date"; Rec.Date)
                {
                    Style = Standard;
                    StyleExpr = TxtStyleExpr;
                }
                field("Test Type"; Rec."Test Type") { }
                field("Test Result"; Rec."Test Result") { }
                field("Handover to Resource No."; Rec."Handover to Resource No.") { }
                field("Handover to Resouce Name"; Rec."Handover to Resouce Name") { }
                field(Open; Rec.Open) { }
                field("Equipment No."; Rec."Equipment No.") { }
                field("Test Description"; Rec."Test Description") { }
                field("Test Comment"; Rec."Test Comment") { }
                field("User ID"; Rec."User ID") { }
                field(Responsible; Rec.Responsible) { }
                field("Responsible Name"; Rec."Responsible Name") { }
                field("Internal Test"; Rec."Internal Test") { }
                field("Test Responsibility"; Rec."Test Responsibility") { }
                field("Test Responsible Name"; Rec."Test Responsible Name") { }
                field("Promised Test Date"; Rec."Promised Test Date") { }
                field(Type; Rec.Type) { }
                field("No."; Rec."No.") { }
                field(Description; Rec.Description) { }
                field("Dimension Code"; Rec."Dimension Code") { }
                field("Location Code"; Rec."Location Code") { }
                field("Current Location Code"; Rec."Current Location Code") { }
                field(Manufacturer; Rec.Manufacturer) { }
                field(Model; Rec.Model) { }
                field("Serial No. Manufacturer"; Rec."Serial No. Manufacturer") { }
                field("Shortcut Dimension 1 Code"; Rec."Shortcut Dimension 1 Code") { }
                field("Resource blocked"; Rec."Resource blocked") { }
                field("Department Code"; Rec."Department Code") { }
                field("Department Name"; Rec."Department Name") { }
                field("Supervisor No."; Rec."Supervisor No.") { }
                field("Supervisor Name"; Rec."Supervisor Name") { }
                field("Organizationally respons. Code"; Rec."Organizationally respons. Code") { }
                field("Organizationally respons. Name"; Rec."Organizationally respons. Name") { }
                field("Blocked Since"; Rec."Blocked Since") { }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        if (Rec."Entry Type" = Rec."Entry Type"::Test) and Rec.Open then begin
            if Rec.Date <= Today then
                TxtStyleExpr := 'Unfovorable'
            else
                TxtStyleExpr := 'Standard';
        end else
            TxtStyleExpr := 'Standard';
    end;

    var
        TxtStyleExpr: Text;
}
