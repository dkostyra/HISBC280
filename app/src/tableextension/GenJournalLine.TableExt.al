tableextension 50018 HISGenJournalLine extends "Gen. Journal Line"
{
    fields
    {
        modify("Bal. Account No.")
        {
            trigger OnAfterValidate()
            begin
                GetFAPostingTypeDim();
            end;
        }
        modify("FA Posting Type")
        {
            trigger OnAfterValidate()
            begin
                GetFAPostingTypeDim();
            end;
        }
        field(50000; "HISShortcut Dimension 3 Code"; Code[20])
        {
            Caption = 'Shortcut Dimension 3 Code';
            CaptionClass = '1,2,3';
            DataClassification = CustomerContent;
            Editable = false;
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(3),
                                                          Blocked = const(false));

            trigger OnValidate()
            begin
                ValidateShortcutDimCode(3, "HISShortcut Dimension 3 Code");
            end;
        }
        field(50001; "HISShortcut Dimension 4 Code"; Code[20])
        {
            Caption = 'Shortcut Dimension 4 Code';
            CaptionClass = '1,2,4';
            DataClassification = CustomerContent;
            Editable = false;
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(4),
                                                          Blocked = const(false));

            trigger OnValidate()
            begin
                ValidateShortcutDimCode(4, "HISShortcut Dimension 4 Code");
            end;
        }
        field(50002; "HISShortcut Dimension 5 Code"; Code[20])
        {
            Caption = 'Shortcut Dimension 5 Code';
            CaptionClass = '1,2,5';
            DataClassification = CustomerContent;
            Editable = false;
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(5),
                                                          Blocked = const(false));

            trigger OnValidate()
            begin
                ValidateShortcutDimCode(5, "HISShortcut Dimension 5 Code");
            end;
        }
        field(50003; "HISShortcut Dimension 6 Code"; Code[20])
        {
            Caption = 'Shortcut Dimension 6 Code';
            CaptionClass = '1,2,6';
            DataClassification = CustomerContent;
            Editable = false;
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(6),
                                                          Blocked = const(false));

            trigger OnValidate()
            begin
                ValidateShortcutDimCode(6, "HISShortcut Dimension 6 Code");
            end;
        }
        field(50004; "HISShortcut Dimension 7 Code"; Code[20])
        {
            Caption = 'Shortcut Dimension 7 Code';
            CaptionClass = '1,2,7';
            DataClassification = CustomerContent;
            Editable = false;
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(7),
                                                          Blocked = const(false));

            trigger OnValidate()
            begin
                ValidateShortcutDimCode(7, "HISShortcut Dimension 7 Code");
            end;
        }
        field(50005; "HISShortcut Dimension 8 Code"; Code[20])
        {
            Caption = 'Shortcut Dimension 8 Code';
            CaptionClass = '1,2,8';
            DataClassification = CustomerContent;
            Editable = false;
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(8),
                                                          Blocked = const(false));

            trigger OnValidate()
            begin
                ValidateShortcutDimCode(8, "HISShortcut Dimension 8 Code");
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
    }

    trigger OnInsert()
    begin
        GetFAPostingTypeDim();
    end;

    local procedure GetFAPostingTypeDim()
    var
        FAPostingTypeDimensionsLoc: Record "HISFA Posting Type Dimensions";
        DimensionManagement: Codeunit DimensionManagement;
    begin
        FAPostingTypeDimensionsLoc.AssignFAPostingDim(Rec."FA Posting Type", Rec."FA Reclassification Entry", Rec."Dimension Set ID");
        DimensionManagement.UpdateGlobalDimFromDimSetID(Rec."Dimension Set ID", Rec."Shortcut Dimension 1 Code", Rec."Shortcut Dimension 2 Code");
    end;
}
