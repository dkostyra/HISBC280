#pragma implicitwith disable
page 50051 "HISEPlan Mapping Entries"
{
    ApplicationArea = All;
    Caption = 'HISEPlan Mapping Entries';
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 ?       ?           DAKO    ?            ?

    PageType = List;
    SourceTable = "HISEPlan Mapping";
    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    Visible = false;
                }
                field(Type; Rec.Type) { }
                field("Field Index"; Rec."Field Index")
                {
                    DrillDownPageId = "Fields Lookup";
                    LookupPageId = "Fields Lookup";
                }
                field("Field Value"; Rec."Field Value") { }
                field("New Field Value"; Rec."New Field Value") { }
                field("Source Table No."; Rec."Source Table No.") { }
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec.Type := gType;
        if Rec.Type = Rec.Type::Item then
            Rec."Source Table No." := Database::"HISEPlan Item Im-/Export"
        else
            Rec."Source Table No." := Database::"HISEPlan BOM Import";
    end;

    var
        gType: Option Item,BOM;

    internal procedure Set(pType: Option Item,BOM)
    begin
        gType := pType;
    end;
}

#pragma implicitwith restore
