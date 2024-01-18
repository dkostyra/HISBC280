page 5408945 "HISFieldmapping Subform DA"
{
    // ------------------------------------------------------------------------------
    // Henrichsen AG
    // Module : ECMBridge ()
    // ------------------------------------------------------------------------------
    // Page for ECMBridge Addin
    // ------------------------------------------------------------------------------
    // Dev       Name
    // ------------------------------------------------------------------------------
    // HAG/kh    Klaus Haslach
    // ------------------------------------------------------------------------------
    // No.       Date        Dev     ToDo        Description
    // ------------------------------------------------------------------------------
    // 000       2016-03-07  HAG/kh              Create page ...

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
                field(Condition; Condition)
                {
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
                field(IsKeyField; IsKeyField)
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
            "Schema Type" := "Schema Type"::SAPERION;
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

