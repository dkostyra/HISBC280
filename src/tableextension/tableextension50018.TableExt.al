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
            Caption = 'Shortcut Dimension 3 Code';
            CaptionClass = '1,2,3';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(3),
                                                          Blocked = const(false));

            trigger OnValidate()
            begin
                // START KVS001.stw
                ValidateShortcutDimCode(3, "HISShortcut Dimension 3 Code");
                // STOP KVS001.stw
            end;
        }
        field(50001; "HISShortcut Dimension 4 Code"; Code[20])
        {
            Caption = 'Shortcut Dimension 4 Code';
            CaptionClass = '1,2,4';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(4),
                                                          Blocked = const(false));

            trigger OnValidate()
            begin
                // START KVS001.stw
                ValidateShortcutDimCode(4, "HISShortcut Dimension 4 Code");
                // STOP KVS001.stw
            end;
        }
        field(50002; "HISShortcut Dimension 5 Code"; Code[20])
        {
            Caption = 'Shortcut Dimension 5 Code';
            CaptionClass = '1,2,5';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(5),
                                                          Blocked = const(false));

            trigger OnValidate()
            begin
                // START KVS001.stw
                ValidateShortcutDimCode(5, "HISShortcut Dimension 5 Code");
                // STOP KVS001.stw
            end;
        }
        field(50003; "HISShortcut Dimension 6 Code"; Code[20])
        {
            Caption = 'Shortcut Dimension 6 Code';
            CaptionClass = '1,2,6';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(6),
                                                          Blocked = const(false));

            trigger OnValidate()
            begin
                // START KVS001.stw
                ValidateShortcutDimCode(6, "HISShortcut Dimension 6 Code");
                // STOP KVS001.stw
            end;
        }
        field(50004; "HISShortcut Dimension 7 Code"; Code[20])
        {
            Caption = 'Shortcut Dimension 7 Code';
            CaptionClass = '1,2,7';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(7),
                                                          Blocked = const(false));

            trigger OnValidate()
            begin
                // START KVS001.stw
                ValidateShortcutDimCode(7, "HISShortcut Dimension 7 Code");
                // STOP KVS001.stw
            end;
        }
        field(50005; "HISShortcut Dimension 8 Code"; Code[20])
        {
            Caption = 'Shortcut Dimension 8 Code';
            CaptionClass = '1,2,8';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(8),
                                                          Blocked = const(false));

            trigger OnValidate()
            begin
                // START KVS001.stw
                ValidateShortcutDimCode(8, "HISShortcut Dimension 8 Code");
                // STOP KVS001.stw
            end;
        }
        field(50100; "HISRemainingPmt Disc. Possible"; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Remaining Pmt. Disc. Possible';
            DataClassification = CustomerContent;
            Description = 'HIS.DAKO';
        }
        field(90000; "HISJob No. Filter"; Code[20])
        {
            CalcFormula = lookup("Gen. Journal Line"."Job No." where("Job No." = field("Job No.")));
            Caption = 'Job No. Filter';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}
