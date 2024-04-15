tableextension 50098 "HISInventory Posting Setup" extends "Inventory Posting Setup"
{
    fields
    {
        field(50000; "HISConsumption Account No."; Code[20])
        {
            Caption = 'Consumption Account No.';
            DataClassification = CustomerContent;
            TableRelation = "G/L Account";

            trigger OnValidate()
            begin
                GLAccountCategoryMgt.CheckGLAccountWithoutCategory("HISConsumption Account No.", false, false);
            end;
        }
        field(50001; HISAccNoChangefSemifinGoods; Code[20])
        {
            Caption = 'Acc. No. Change for Semifin. Goods';
            DataClassification = CustomerContent;
            TableRelation = "G/L Account";

            trigger OnValidate()
            begin
                GLAccountCategoryMgt.CheckGLAccountWithoutCategory(HISAccNoChangefSemifinGoods, false, false);
            end;
        }
        field(50002; HISAccNoChangefFinishedGoods; Code[20])
        {
            Caption = 'Acc. No. Change for Finished Goods';
            DataClassification = CustomerContent;
            TableRelation = "G/L Account";

            trigger OnValidate()
            begin
                GLAccountCategoryMgt.CheckGLAccountWithoutCategory(HISAccNoChangefFinishedGoods, false, false);
            end;
        }
        field(50003; "HISMfg. Overhead Account No."; Code[20])
        {
            Caption = 'Mfg. Overhead Account No.';
            DataClassification = CustomerContent;
            TableRelation = "G/L Account";

            trigger OnValidate()
            begin
                GLAccountCategoryMgt.CheckGLAccountWithoutCategory("HISMfg. Overhead Account No.", false, false);
            end;
        }
    }
    var
        GLAccountCategoryMgt: Codeunit "G/L Account Category Mgt.";
}
