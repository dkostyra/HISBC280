table 50400 "HISJob Shipment Pallet Line"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-11  stw     932          Created

    Caption = 'Job Shipment Pallet Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Document Type"; Option)
        {
            Caption = 'Document Type';
            OptionCaption = 'Internal Job Order,Job Shipment';
            OptionMembers = "Internal Job Order","Job Shipment";
        }
        field(2; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            NotBlank = true;
        }
        field(3; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(10; Position; Text[10])
        {
            Caption = 'Position';
        }
        field(11; Quantity; Integer)
        {
            Caption = 'Quantity';
        }
        field(12; "Unit of Measure Code"; Code[10])
        {
            Caption = 'Unit of Measure Code';
            TableRelation = "Unit of Measure";

            trigger OnValidate()
            begin
                if "Unit of Measure Code" = '' then
                    "Unit of Measure" := ''
                else begin
                    if not UnitofMeasure.Get("Unit of Measure Code") then
                        UnitofMeasure.Init();
                    "Unit of Measure" := UnitofMeasure.Description;
                    if JobDocumentHeader."Language Code" <> '' then begin
                        UnitOfMeasureTranslation.SetRange(Code, "Unit of Measure Code");
                        UnitOfMeasureTranslation.SetRange("Language Code", JobDocumentHeader."Language Code");
                        if UnitOfMeasureTranslation.FindFirst() then
                            "Unit of Measure" := UnitOfMeasureTranslation.Description;
                    end;
                end;
            end;
        }
        field(13; "Unit of Measure"; Text[10])
        {
            Caption = 'Unit of Measure';
            Editable = false;
        }
        field(14; Measures; Text[30])
        {
            Caption = 'Measures';
        }
        field(15; Weight; Decimal)
        {
            Caption = 'Weight';
            DecimalPlaces = 2 : 2;
        }
        field(16; Description; Text[200])
        {
            Caption = 'Description';
        }
    }

    keys
    {
        key(Key1; "Document Type", "Document No.", "Line No.")
        {
            Clustered = true;
        }
    }

    trigger OnInsert()
    begin
        GetJobDocumentHeader();
    end;

    var
        JobDocumentHeader: Record "KVSPSAJob Document Header";
        UnitofMeasure: Record "Unit of Measure";
        UnitOfMeasureTranslation: Record "Unit of Measure Translation";

    local procedure GetJobDocumentHeader()
    begin
        TestField("Document No.");
        JobDocumentHeader.Get("Document Type", "Document No.");
    end;
}
