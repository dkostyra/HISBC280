tableextension 50098 HIStableextension50098 extends "Inventory Posting Setup"
{
    // #2..7
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2023-05-12  stw     HOER46-95    Implement Inventory Change Posting (New Fields 50000-50004)
    fields
    {
        field(50000; "HISConsumption Account No."; Code[20])
        {
            Caption = 'Consumption Account No.';
            DataClassification = CustomerContent;
            TableRelation = "G/L Account";

            trigger OnValidate()
            begin
                // START KVS001.stw
                GLAccountCategoryMgt.CheckGLAccountWithoutCategory("HISConsumption Account No.", false, false);
                // STOP KVS001.stw
            end;
        }
        field(50001; "HISAccNo Change f. Semifin. Goods"; Code[20])
        {
            Caption = 'Acc. No. Change for Semifin. Goods';
            DataClassification = CustomerContent;
            TableRelation = "G/L Account";

            trigger OnValidate()
            begin
                // START KVS001.stw
                GLAccountCategoryMgt.CheckGLAccountWithoutCategory("HISAccNo Change f. Semifin. Goods", false, false);
                // STOP KVS001.stw
            end;
        }
        field(50002; "HISAccNo Change f. Finished Goods"; Code[20])
        {
            Caption = 'Acc. No. Change for Finished Goods';
            DataClassification = CustomerContent;
            TableRelation = "G/L Account";

            trigger OnValidate()
            begin
                // START KVS001.stw
                GLAccountCategoryMgt.CheckGLAccountWithoutCategory("HISAccNo Change f. Finished Goods", false, false);
                // STOP KVS001.stw
            end;
        }
        field(50003; "HISMfg. Overhead Account No."; Code[20])
        {
            Caption = 'Mfg. Overhead Account No.';
            DataClassification = CustomerContent;
            TableRelation = "G/L Account";

            trigger OnValidate()
            begin
                // START KVS001.stw
                GLAccountCategoryMgt.CheckGLAccountWithoutCategory("HISMfg. Overhead Account No.", false, false);
                // STOP KVS001.stw
            end;
        }
    }
    var
        GLAccountCategoryMgt: Codeunit "G/L Account Category Mgt.";
}

