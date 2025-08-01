table 50400 "HISJob Shipment Pallet Line"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-11  stw     932          Created
    // 001 2025-07-31  anm                  Document Type extended for Sales and Purchase Return Orders (HWS) 

    Caption = 'Job Shipment Pallet Line';
    DataClassification = CustomerContent;

    fields
    {
        //field(1; "Document Type"; Enum "KVSPSAJob Document Type")
        field(1; "Document Type"; Enum "HISShipm. Pallet Line DocType")
        {
            Caption = 'Document Type';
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
            var
                LanguageCode: Code[20];
            begin
                LanguageCode := '';
                if "Unit of Measure Code" = '' then
                    "Unit of Measure" := ''
                else begin
                    if not UnitofMeasure.Get("Unit of Measure Code") then
                        UnitofMeasure.Init();
                    "Unit of Measure" := UnitofMeasure.Description;

                    Case Rec."Document Type" of
                        Rec."Document Type"::"Internal Job Order":
                            LanguageCode := JobDocumentHeader."Language Code";
                        Rec."Document Type"::"Sales Order":
                            LanguageCode := SalesHeader."Language Code";
                    End;
                    if LanguageCode <> '' then begin
                        UnitOfMeasureTranslation.SetRange(Code, "Unit of Measure Code");
                        UnitOfMeasureTranslation.SetRange("Language Code", LanguageCode);
                        if UnitOfMeasureTranslation.FindFirst() then
                            "Unit of Measure" := UnitOfMeasureTranslation.Description;
                    end;
                end;
            end;
        }
        field(13; "Unit of Measure"; Text[50])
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
        case Rec."Document Type" of
            Rec."Document Type"::"Internal Job Order":
                GetJobDocumentHeader();
            Rec."Document Type"::"Sales Order":
                GetSalesHeader();
        end;
    end;

    var
        JobDocumentHeader: Record "KVSPSAJob Document Header";
        SalesHeader: Record "Sales Header";
        UnitofMeasure: Record "Unit of Measure";
        UnitOfMeasureTranslation: Record "Unit of Measure Translation";

    local procedure GetJobDocumentHeader()
    begin
        TestField("Document No.");
        JobDocumentHeader.Get(JobDocumentHeader."Document Type"::"Internal Job Order", "Document No.");
    end;

    local procedure GetSalesHeader()
    begin
        TestField("Document No.");
        SalesHeader.Get(SalesHeader."Document Type"::Order, "Document No.");
    end;
}
