table 50008 "HISJob auto. Dimension Mapping"
{
    Caption = 'Job automatic Dimension Mapping';
    DataClassification = CustomerContent;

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
                if "Dimension Code" = '' then
                    "Shortcut Dimension" := 0
                else begin
                    GLSetupLoc.Get();
                    case true of
                        "Dimension Code" = GLSetupLoc."Shortcut Dimension 1 Code":

                            "Shortcut Dimension" := 1;
                        "Dimension Code" = GLSetupLoc."Shortcut Dimension 2 Code":

                            "Shortcut Dimension" := 2;
                        "Dimension Code" = GLSetupLoc."Shortcut Dimension 3 Code":

                            "Shortcut Dimension" := 3;
                        "Dimension Code" = GLSetupLoc."Shortcut Dimension 4 Code":

                            "Shortcut Dimension" := 4;
                        "Dimension Code" = GLSetupLoc."Shortcut Dimension 5 Code":

                            "Shortcut Dimension" := 5;
                        "Dimension Code" = GLSetupLoc."Shortcut Dimension 6 Code":

                            "Shortcut Dimension" := 6;
                        "Dimension Code" = GLSetupLoc."Shortcut Dimension 7 Code":

                            "Shortcut Dimension" := 7;
                        "Dimension Code" = GLSetupLoc."Shortcut Dimension 8 Code":

                            "Shortcut Dimension" := 8;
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
        field(3; "Field Name Job"; Text[80])
        {
            CalcFormula = lookup(Field."Field Caption" where(TableNo = const(167),
                                                              "No." = field("Field No. Job")));
            Caption = 'Field Name Job';
            Editable = false;
            FieldClass = FlowField;
            TableRelation = Field."Field Caption" where(TableNo = const(167),
                                                         "No." = field("Field No. Job"));
        }
        field(4; "Field No. Job"; Integer)
        {
            Caption = 'Field No. Job';
            TableRelation = Field."No." where(TableNo = const(167));

            trigger OnLookup()
            begin
                LookUpFieldNo();
            end;

            trigger OnValidate()
            begin
                CheckImplementedFields();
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

    var
        AllowedFieldsArr: array[100] of Integer;
        C_DimCodeNotValidErr: Label 'The specified dimension code %1 must be defined as shortcut dimension in %2.';
        C_NotImplementedErr: Label 'The specified field" %1" is not implemented in this customization.';

    local procedure CheckImplementedFields()
    var
        CounterLoc: Integer;
    begin
        GetFieldNoFilter();
        CounterLoc := 1;
        while AllowedFieldsArr[CounterLoc] <> 0 do begin
            if AllowedFieldsArr[CounterLoc] = "Field No. Job" then
                exit;
            CounterLoc := CounterLoc + 1;
        end;
        CalcFields("Field Name Job");
        Error(C_NotImplementedErr, "Field Name Job");
    end;

    local procedure LookUpFieldNo()
    var
        FieldLoc: Record "Field";
        TableFieldListLoc: Page "Fields Lookup";
    //TableFieldListLoc: Page "Table Field List";

    begin
        FieldLoc.FilterGroup := 2;
        FieldLoc.SetRange(TableNo, Database::Job);
        FieldLoc.SetFilter("No.", GetFieldNoFilter());
        FieldLoc.FilterGroup := 0;
        TableFieldListLoc.SetTableView(FieldLoc);
        TableFieldListLoc.LookupMode(true);
        if TableFieldListLoc.RunModal() = Action::LookupOK then begin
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
        AllowedFieldsArr[1] := JobLoc.FieldNo("KVSPSAJob Type");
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
