page 5408912 HISFieldmapping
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
    // HAG/kh    Klaus Haslach
    // 
    // ------------------------------------------------------------------------------
    // No.       Date        Dev     ToDo        Description
    // ------------------------------------------------------------------------------
    // 000       2012-12-17  HAG/sr              Create page ...
    // 001       2015-01-28  HAG/kh              Add Field "Field No. Schema Extension"
    // 002       2015-08-07  HAG/kh              Add Action "Add Fields"
    // 003       2015-08-27  HAG/kh              Added Field "Hitlist Result Limit"
    // 004       2015-10-29  HAG/kh              Implementing SAPERION Direct Access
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
    // 001 2018-07-02  kha  J988         add field Fileplan Counter
    // 002 2019-05-17  kha               add field OpenIndexMask

    Caption = 'Fieldmapping';
    PageType = Document;
    RefreshOnActivate = true;
    SourceTable = "Fieldmapping Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                Enabled = FieldmapEnable;
                field("Action Type"; "Action Type")
                {

                    trigger OnValidate()
                    begin
                        ActionTypeOnAfterValidate;
                    end;
                }
                field("Action Object"; "Action Object")
                {

                    trigger OnValidate()
                    begin
                        ActionObjectOnAfterValidate;
                    end;
                }
                field("Schema Type"; "Schema Type")
                {

                    trigger OnValidate()
                    begin
                        SchemaTypeOnAfterValidate;
                    end;
                }
                field(Schema; Schema)
                {
                }
                field("Field No. Schema Extension"; "Field No. Schema Extension")
                {
                    LookupPageID = "Field";
                }
                grid(Control1000000008)
                {
                    GridLayout = Rows;
                    ShowCaption = false;
                    group("Table ID and Description")
                    {
                        Caption = 'Table ID and Description';
                        //The GridLayout property is only supported on controls of type Grid
                        //GridLayout = Columns;
                        field("Table ID"; "Table ID")
                        {
                            LookupPageID = "Object";
                            ShowCaption = false;

                            trigger OnValidate()
                            begin
                                TableIDOnAfterValidate;
                            end;
                        }
                        field("Table Caption"; "Table Caption")
                        {
                            Editable = false;
                            ShowCaption = false;
                        }
                    }
                }
                field(Description; Description)
                {
                }
                field(Hide; Hide)
                {
                }
                field(Disabled; Disabled)
                {
                }
                field("Multiple Archiving"; "Multiple Archiving")
                {
                    Enabled = MultipleArchivingEnable;

                    trigger OnValidate()
                    begin
                        MultipleArchivingOnAfterValida;
                    end;
                }
                field(Revision; Revision)
                {
                    Enabled = RevisionEnable;
                }
                field("Add Business Paper"; "Add Business Paper")
                {
                }
                field("Business Paper Code"; "Business Paper Code")
                {

                    trigger OnValidate()
                    begin
                        if "Business Paper Code" = '' then
                            "Add Business Paper" := false
                        else
                            "Add Business Paper" := true
                    end;
                }
                field("PDF Name Template"; "PDF Name Template")
                {
                }
            }
            group(ECMBridge)
            {
                Caption = 'ECMBridge';
                Visible = ECMBridgeEnable;
                field("Default Mapping"; "Default Mapping")
                {

                    trigger OnValidate()
                    begin
                        CurrPage.Update;
                    end;
                }
                field("Hitlist Result Limit"; "Hitlist Result Limit")
                {
                    Enabled = LimitEnable;
                }
                field("Fileplan Counter"; "Fileplan Counter")
                {
                }
                field(OpenIndexMask; OpenIndexMask)
                {
                }
            }
            group("SAPERION Direct Access General")
            {
                Caption = 'SAPERION Direct Access General';
                Visible = DirectAccessEnable;
                field(Mask; Mask)
                {
                }
                field("Delayed Archiving"; "Delayed Archiving")
                {
                }
                field("Delayed Processing"; "Delayed Processing")
                {
                    Enabled = DelayedProcessingEnable;
                }
                field("Use Macros"; "Use Macros")
                {
                }
                field("Direct Query"; "Direct Query")
                {
                }
                field("ECMBridge Schema"; "ECMBridge Schema")
                {
                }
            }
            group("SAPERION Direct Access Extended")
            {
                Caption = 'SAPERION Direct Access Extended';
                Visible = DirectAccessEnable;
                field("Next Mapping No."; "Next Mapping No.")
                {
                }
                field("Cursor Export"; "Cursor Export")
                {
                }
                field(Filename; Filename)
                {
                }
                field(Mode; Mode)
                {
                }
                field("Only Search Data"; "Only Search Data")
                {
                }
                field("Query Mask"; "Query Mask")
                {
                }
                field("Use MediaData"; "Use MediaData")
                {
                }
            }
            part(Lines; "Fieldmapping Subform")
            {
                Enabled = FieldmapEnable;
                SubPageLink = "Entry No." = FIELD ("Entry No.");
                Visible = ECMBridgeEnable;
            }
            part(LinesDA; "Fieldmapping Subform DA")
            {
                Enabled = FieldmapEnable;
                SubPageLink = "Entry No." = FIELD ("Entry No.");
                Visible = DirectAccessEnable;
            }
            group(Extended)
            {
                Caption = 'Extended';
                Enabled = FieldmapEnable;
                field(IsLocked; IsLocked)
                {
                    Editable = false;
                }
                field("Changed by"; "Changed by")
                {
                }
                field("Changed at"; "Changed at")
                {
                }
                field("Changed on"; "Changed on")
                {
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group(Mapping)
            {
                Caption = 'Mapping';
                action("Create lines")
                {
                    Caption = 'Create lines';
                    Image = EditList;

                    trigger OnAction()
                    begin
                        CreateLines;
                    end;
                }
                action("Delete empty lines")
                {
                    Caption = 'Delete empty lines';
                    Image = delete;

                    trigger OnAction()
                    begin
                        DeleteEmptyLines;
                    end;
                }
                action("Add lines")
                {
                    Caption = 'Add lines';
                    Image = Add;

                    trigger OnAction()
                    var
                        SaperionField: Record "ECMBridge Schema Field";
                        FldMapLine: Record "Fieldmapping Line";
                        LineNo: Integer;
                        FldMapLineLoc: Record "Fieldmapping Line";
                    begin
                        SaperionField.SetRange("Schema Name", Schema);
                        if SaperionField.Find('-') then begin
                            LineNo := 0;
                            FldMapLine.SetRange("Entry No.", "Entry No.");
                            if FldMapLine.Find('-') then begin
                                repeat
                                    if FldMapLine."Line No." > LineNo then
                                        LineNo := FldMapLine."Line No.";
                                until FldMapLine.Next = 0;
                            end;
                            LineNo += 10000;
                            repeat
                                FldMapLineLoc.SetRange("Entry No.", "Entry No.");
                                FldMapLineLoc.SetRange("Schema Field No.", SaperionField."No.");
                                if not FldMapLineLoc.FindFirst then begin
                                    FldMapLine.Init;
                                    FldMapLine."Entry No." := "Entry No.";
                                    FldMapLine."Line No." := LineNo;
                                    FldMapLine."Table ID" := "Table ID";
                                    FldMapLine.Schema := Schema;
                                    FldMapLine."Schema Field No." := SaperionField."No.";
                                    FldMapLine.Displayfield := false;
                                    FldMapLine.Editfield := false;
                                    FldMapLine.Insert;
                                    LineNo += 10000;
                                end;
                            until SaperionField.Next = 0;
                        end;
                    end;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        OnAfterGetCurrRecord;

        if IsLocked then
            FieldmapEnable := false
        else
            FieldmapEnable := true;
        CurrPage.Update;
    end;

    trigger OnInit()
    begin
        DelayedProcessingEnable := true;
        PDFEnable := true;
        MultipleArchivingEnable := true;
        RevisionEnable := true;
        FieldmapEnable := true;
        //003.HAG/kh start
        LimitEnable := true;
        //003.HAG/kh end
        //004.HAG/kh start
        ECMBridgeEnable := true;
        DirectAccessEnable := false;
        //004.HAG/kh end
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        FldMapHead.Reset;
        if FldMapHead.FindLast then
            "Entry No." := FldMapHead."Entry No." + 1
        else
            "Entry No." := 1;

        OnAfterGetCurrRecord;
    end;

    var
        FldMapHead: Record "Fieldmapping Header";
        Text0001: Label 'This action deletes existing lines and creates new ones.\Do you want to continue?';
        Text0002: Label 'Cancelled by user.';
        [InDataSet]
        RevisionEnable: Boolean;
        [InDataSet]
        MultipleArchivingEnable: Boolean;
        [InDataSet]
        PDFEnable: Boolean;
        [InDataSet]
        DelayedProcessingEnable: Boolean;
        FieldmapEnable: Boolean;
        [InDataSet]
        LimitEnable: Boolean;
        ECMBridgeEnable: Boolean;
        DirectAccessEnable: Boolean;

    [Scope('Internal')]
    procedure CreateLines()
    var
        SaperionField: Record "ECMBridge Schema Field";
        FldMapLine: Record "Fieldmapping Line";
        LineNo: Integer;
    begin
        //TESTFIELD(Schema);
        SaperionField.SetRange("Schema Name", Schema);
        SaperionField.SetRange("Schema Type", "Schema Type");
        if SaperionField.FindSet then begin
            FldMapLine.SetRange("Entry No.", "Entry No.");
            if FldMapLine.FindFirst then begin
                if not Confirm(Text0001, false) then
                    Error(Text0002);
                FldMapLine.DeleteAll;
            end;
            LineNo := 10000;
            repeat
                FldMapLine.Init;
                FldMapLine."Entry No." := "Entry No.";
                FldMapLine."Line No." := LineNo;
                FldMapLine."Table ID" := "Table ID";
                FldMapLine.Schema := Schema;
                FldMapLine."Schema Field No." := SaperionField."No.";
                FldMapLine.Insert;
                LineNo += 10000;
            until SaperionField.Next = 0;
        end;
    end;

    [Scope('Internal')]
    procedure DeleteEmptyLines()
    var
        FldMapLine: Record "Fieldmapping Line";
    begin
        FldMapLine.SetRange("Entry No.", "Entry No.");
        FldMapLine.SetRange("NAV Field No.", 0);
        FldMapLine.SetRange("Alternative Value", '');
        FldMapLine.SetRange(SortOrder, 0);
        FldMapLine.DeleteAll;
        FldMapLine.Reset;
    end;

    [Scope('Internal')]
    procedure UpdateControls()
    begin
        if ("Multiple Archiving" = "Multiple Archiving"::Yes) or ("Multiple Archiving" = "Multiple Archiving"::Ask) then
            RevisionEnable := true
        else begin
            RevisionEnable := false;
            Revision := false;
        end;

        if "Action Type" = "Action Type"::Query then begin
            Revision := false;
            "Delayed Processing" := false;
            "Multiple Archiving" := "Multiple Archiving"::No;
        end;

        MultipleArchivingEnable := "Action Type" = "Action Type"::Archive;
        RevisionEnable := "Action Type" = "Action Type"::Archive;
        PDFEnable := "Action Object" = "Action Object"::Report;
        DelayedProcessingEnable := "Action Type" = "Action Type"::Archive;
        //003.HAG/kh start
        LimitEnable := ("Action Type" = "Action Type"::Query) or ("Action Type" = "Action Type"::Category);
        //003.HAG/kh end
    end;

    local procedure ActionTypeOnAfterValidate()
    begin
        UpdateControls;
    end;

    local procedure ActionObjectOnAfterValidate()
    begin
        UpdateControls;
    end;

    local procedure TableIDOnAfterValidate()
    begin
        CalcFields("Table Caption");
    end;

    local procedure MultipleArchivingOnAfterValida()
    begin
        UpdateControls;
    end;

    local procedure OnAfterGetCurrRecord()
    begin
        xRec := Rec;
        UpdateControls;
        SchemaTypeOnAfterValidate;
    end;

    local procedure SchemaTypeOnAfterValidate()
    begin
        if "Schema Type" = "Schema Type"::ECMBridge then begin
            ECMBridgeEnable := true;
            DirectAccessEnable := false;
        end else begin
            ECMBridgeEnable := false;
            DirectAccessEnable := true;
        end;
    end;
}

