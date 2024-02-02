#pragma implicitwith disable
page 50051 "HISEPlan Mapping Entries"
{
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
        area(content)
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
                    DrillDownPageID = "Fields Lookup";
                    LookupPageID = "Fields Lookup";
                }
                field("Field Value"; Rec."Field Value") { }
                field("New Field Value"; Rec."New Field Value") { }
                field("Source Table No."; Rec."Source Table No.") { }
            }
        }
    }

    actions
    {
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec.Type := gType;
        if Rec.Type = Rec.Type::Item then begin
            Rec."Source Table No." := DATABASE::"HISEPlan Item Im-/Export";
        end else begin
            Rec."Source Table No." := DATABASE::"HISEPlan BOM Import";
        end;
    end;

    var
        gType: Option Item,BOM;

    internal procedure Set(pType: Option Item,BOM)
    begin
        gType := pType;
    end;
}

#pragma implicitwith restore

