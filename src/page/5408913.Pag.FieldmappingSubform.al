page 5408913 "HISFieldmapping Subform"
{
    // ------------------------------------------------------------------------------
    // Henrichsen AG
    // Module : ECMBridge ()
    // ------------------------------------------------------------------------------
    // Page for ECMBridge Addin
    // ------------------------------------------------------------------------------
    // Dev       Name
    // ------------------------------------------------------------------------------
    // HAG/sr    Stefan Reck
    // ------------------------------------------------------------------------------
    // No.       Date        Dev     ToDo        Description
    // ------------------------------------------------------------------------------
    // 000       2012-12-17  HAG/sr              Create page ...
    // 
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // Module : KUMAVISION
    // ---------------------------------------------------------------
    // Dev Name
    // ---------------------------------------------------------------
    // kha Klaus Haslach
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 001 2018-06-28  kha               New Field IsFilter

    AutoSplitKey = true;
    Caption = 'Fieldmapping Lines';
    DelayedInsert = true;
    PageType = ListPart;
    SourceTable = "Fieldmapping Line";

    layout
    {
        area(content)
        {
            repeater(Control1000000000)
            {
                ShowCaption = false;
                field("Entry No."; "Entry No.")
                {
                    Visible = false;
                }
                field("Line No."; "Line No.")
                {
                    Visible = false;
                }
                field("Table ID"; "Table ID")
                {
                    Editable = false;
                    LookupPageID = "Object";
                    Visible = false;
                }
                field(Schema; Schema)
                {
                    Editable = false;
                    Visible = false;
                }
                field("Schema Field No."; "Schema Field No.")
                {

                    trigger OnValidate()
                    begin
                        DDCFieldNoOnAfterValidate;
                    end;
                }
                field("Schema Field Name"; "Schema Field Name")
                {
                    Editable = false;
                }
                field("NAV Field No."; "NAV Field No.")
                {
                    LookupPageID = "Field";

                    trigger OnValidate()
                    begin
                        FieldNoOnAfterValidate;
                    end;
                }
                field("NAV Field Caption"; "NAV Field Caption")
                {
                    Editable = false;
                }
                field("Alternative Value"; "Alternative Value")
                {
                    DrillDown = true;
                    Lookup = true;
                }
                field(Editfield; Editfield)
                {
                }
                field(Displayfield; Displayfield)
                {
                }
                field(IsKeyField; IsKeyField)
                {
                }
                field(IsFilterField; IsFilterField)
                {
                }
                field(SortDirection; SortDirection)
                {
                }
                field(SortOrder; SortOrder)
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
        if FldMapHead.Get("Entry No.") then begin
            "Table ID" := FldMapHead."Table ID";
            Schema := FldMapHead.Schema;
            "Schema Type" := "Schema Type"::ECMBridge;
        end;
    end;

    var
        FldMapHead: Record "Fieldmapping Header";

    local procedure DDCFieldNoOnAfterValidate()
    begin
        CalcFields("Schema Field Name");
    end;

    local procedure FieldNoOnAfterValidate()
    begin
        CalcFields("NAV Field Caption");
    end;
}

