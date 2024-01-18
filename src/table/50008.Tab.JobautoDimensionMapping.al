table 50008 "HISJob auto. Dimension Mapping"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-10  stw     825         Created

    Caption = 'Job automatic Dimension Mapping';

    fields
    {
        field(1; "Dimension Code"; Code[20])
        {
            Caption = 'Dimension Code';
            NotBlank = true;
            TableRelation = Dimension;

            trigger OnValidate()
            var
                GLSetupLoc: Record "General Ledger Setup";
            begin
                if "Dimension Code" = '' then begin
                    "Shortcut Dimension" := 0;
                end else begin
                    GLSetupLoc.Get;
                    case true of
                        "Dimension Code" = GLSetupLoc."Shortcut Dimension 1 Code":
                            begin
                                "Shortcut Dimension" := 1;
                            end;
                        "Dimension Code" = GLSetupLoc."Shortcut Dimension 2 Code":
                            begin
                                "Shortcut Dimension" := 2;
                            end;
                        "Dimension Code" = GLSetupLoc."Shortcut Dimension 3 Code":
                            begin
                                "Shortcut Dimension" := 3;
                            end;
                        "Dimension Code" = GLSetupLoc."Shortcut Dimension 4 Code":
                            begin
                                "Shortcut Dimension" := 4;
                            end;
                        "Dimension Code" = GLSetupLoc."Shortcut Dimension 5 Code":
                            begin
                                "Shortcut Dimension" := 5;
                            end;
                        "Dimension Code" = GLSetupLoc."Shortcut Dimension 6 Code":
                            begin
                                "Shortcut Dimension" := 6;
                            end;
                        "Dimension Code" = GLSetupLoc."Shortcut Dimension 7 Code":
                            begin
                                "Shortcut Dimension" := 7;
                            end;
                        "Dimension Code" = GLSetupLoc."Shortcut Dimension 8 Code":
                            begin
                                "Shortcut Dimension" := 8;
                            end;
                        else begin
                                "Shortcut Dimension" := 0;
                                Error(C_DimCodeNotValidErr, "Dimension Code", GLSetupLoc.TableCaption);
                            end;
                    end;
                end;
            end;
        }
        field(2; "Shortcut Dimension"; Integer)
        {
            BlankZero = true;
            Caption = 'Shortcut Dimension';
            Editable = false;
            MaxValue = 8;
            MinValue = 0;
        }
        field(3; "Field Name Job"; Text[30])
        {
            CalcFormula = Lookup (Field."Field Caption" WHERE (TableNo = CONST (167),
                                                              "No." = FIELD ("Field No. Job")));
            Caption = 'Field Name Job';
            Editable = false;
            FieldClass = FlowField;
            TableRelation = Field."Field Caption" WHERE (TableNo = CONST (167),
                                                         "No." = FIELD ("Field No. Job"));
        }
        field(4; "Field No. Job"; Integer)
        {
            Caption = 'Field No. Job';
            TableRelation = Field."No." WHERE (TableNo = CONST (167));

            trigger OnLookup()
            begin
                LookUpFieldNo;
            end;

            trigger OnValidate()
            begin
                CheckImplementedFields;
            end;
        }
    }

    keys
    {
        key(Key1; "Dimension Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    var
        C_DimCodeNotValidErr: Label 'The specified dimension code %1 must be defined as shortcut dimension in %2.';
        C_NotImplementedErr: Label 'The specified field" %1" is not implemented in this customization.';
        AllowedFieldsArr: array[100] of Integer;

    local procedure CheckImplementedFields()
    var
        CounterLoc: Integer;
    begin
        GetFieldNoFilter;
        CounterLoc := 1;
        while AllowedFieldsArr[CounterLoc] <> 0 do begin
            if AllowedFieldsArr[CounterLoc] = "Field No. Job" then begin
                exit;
            end;
            CounterLoc := CounterLoc + 1;
        end;
        CalcFields("Field Name Job");
        Error(C_NotImplementedErr, "Field Name Job");
    end;

    local procedure LookUpFieldNo()
    var
        FieldLoc: Record "Field";
        TableFieldListLoc: Page "Table Field List";
    begin
        FieldLoc.FilterGroup := 2;
        FieldLoc.SetRange(TableNo, DATABASE::Job);
        FieldLoc.SetFilter("No.", GetFieldNoFilter);
        FieldLoc.FilterGroup := 0;
        TableFieldListLoc.SetTableView(FieldLoc);
        TableFieldListLoc.LookupMode(true);
        if TableFieldListLoc.RunModal = ACTION::LookupOK then begin
            TableFieldListLoc.GetRecord(FieldLoc);
            "Field No. Job" := FieldLoc."No."
        end;
    end;

    local procedure GetFieldNoFilter(): Text
    var
        JobLoc: Record Job;
        CounterLoc: Integer;
        FilterStrLoc: Text;
    begin
        AllowedFieldsArr[1] := JobLoc.FieldNo("Job Type");
        AllowedFieldsArr[2] := JobLoc.FieldNo("Sell-to Country/Region Code");

        CounterLoc := 1;
        while AllowedFieldsArr[CounterLoc] <> 0 do begin
            FilterStrLoc += Format(AllowedFieldsArr[CounterLoc]) + '|';
            CounterLoc += 1;
        end;
        FilterStrLoc := DelChr(FilterStrLoc, '>', '|');
        exit(FilterStrLoc);
    end;
}

