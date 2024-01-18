page 50051 "HISEPlan Mapping Entries"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 ?       ?           DAKO    ?            ?

    PageType = List;
    SourceTable = "EPlan Mapping";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Entry No."; "Entry No.")
                {
                    Visible = false;
                }
                field(Type; Type)
                {
                }
                field("Field Index"; "Field Index")
                {
                    DrillDownPageID = "Fields Lookup";
                    LookupPageID = "Fields Lookup";
                }
                field("Field Value"; "Field Value")
                {
                }
                field("New Field Value"; "New Field Value")
                {
                }
                field("Source Table No."; "Source Table No.")
                {
                }
            }
        }
    }

    actions
    {
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Type := gType;
        if Type = Type::Item then begin
            "Source Table No." := DATABASE::"EPlan Item Im-/Export";
        end else begin
            "Source Table No." := DATABASE::"EPlan BOM Import";
        end;
    end;

    var
        gType: Option Item,BOM;

    [Scope('Internal')]
    procedure Set(pType: Option Item,BOM)
    begin
        gType := pType;
    end;
}

