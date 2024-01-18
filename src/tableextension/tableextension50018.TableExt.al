tableextension 50018 HIStableextension50018 extends "Gen. Journal Line"
{
    // #1..96
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-05  stw     195          New Field added: 90000 "Job No. Filter" Code20
    //                         526          New Fields: "Shortcut Dimension 3 Code" to "Shortcut Dimension 8 Code"
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS087  2020-05-27  DAKO    100054960    New Field "Remaining Pmt. Discount possible"
    fields
    {
        field(50000; "HISShortcut Dimension 3 Code"; Code[20])
        {
            CaptionClass = '1,2,3';
            Caption = 'Shortcut Dimension 3 Code';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No." = CONST (3),
                                                          Blocked = CONST (false));

            trigger OnValidate()
            begin
                // START KVS001.stw
                ValidateShortcutDimCode(3, "Shortcut Dimension 3 Code");
                // STOP KVS001.stw
            end;
        }
        field(50001; "HISShortcut Dimension 4 Code"; Code[20])
        {
            CaptionClass = '1,2,4';
            Caption = 'Shortcut Dimension 4 Code';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No." = CONST (4),
                                                          Blocked = CONST (false));

            trigger OnValidate()
            begin
                // START KVS001.stw
                ValidateShortcutDimCode(4, "Shortcut Dimension 4 Code");
                // STOP KVS001.stw
            end;
        }
        field(50002; "HISShortcut Dimension 5 Code"; Code[20])
        {
            CaptionClass = '1,2,5';
            Caption = 'Shortcut Dimension 5 Code';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No." = CONST (5),
                                                          Blocked = CONST (false));

            trigger OnValidate()
            begin
                // START KVS001.stw
                ValidateShortcutDimCode(5, "Shortcut Dimension 5 Code");
                // STOP KVS001.stw
            end;
        }
        field(50003; "HISShortcut Dimension 6 Code"; Code[20])
        {
            CaptionClass = '1,2,6';
            Caption = 'Shortcut Dimension 6 Code';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No." = CONST (6),
                                                          Blocked = CONST (false));

            trigger OnValidate()
            begin
                // START KVS001.stw
                ValidateShortcutDimCode(6, "Shortcut Dimension 6 Code");
                // STOP KVS001.stw
            end;
        }
        field(50004; "HISShortcut Dimension 7 Code"; Code[20])
        {
            CaptionClass = '1,2,7';
            Caption = 'Shortcut Dimension 7 Code';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No." = CONST (7),
                                                          Blocked = CONST (false));

            trigger OnValidate()
            begin
                // START KVS001.stw
                ValidateShortcutDimCode(7, "Shortcut Dimension 7 Code");
                // STOP KVS001.stw
            end;
        }
        field(50005; "HISShortcut Dimension 8 Code"; Code[20])
        {
            CaptionClass = '1,2,8';
            Caption = 'Shortcut Dimension 8 Code';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No." = CONST (8),
                                                          Blocked = CONST (false));

            trigger OnValidate()
            begin
                // START KVS001.stw
                ValidateShortcutDimCode(8, "Shortcut Dimension 8 Code");
                // STOP KVS001.stw
            end;
        }
        field(50100; "HISRemaining Pmt. Disc. Possible"; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Remaining Pmt. Disc. Possible';
            DataClassification = CustomerContent;
            Description = 'HIS.DAKO';
        }
        field(90000; "HISJob No. Filter"; Code[20])
        {
            CalcFormula = Lookup ("Gen. Journal Line"."Job No." WHERE ("Job No." = FIELD ("Job No.")));
            Caption = 'Job No. Filter';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}

