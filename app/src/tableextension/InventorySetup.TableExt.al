tableextension 50054 "HISInventory Setup" extends "Inventory Setup"
{
    fields
    {
        field(50000; "HISUpdate Shelf No."; Boolean)
        {
            Caption = 'Update Shelf No.';
            DataClassification = CustomerContent;
        }
        field(50001; HISLocationFilterShelfUpdate; Text[30])
        {
            Caption = 'Location Filter Shelf Update';
            DataClassification = CustomerContent;
        }
        field(50002; "HISAuto-create Item Barcode"; Boolean)
        {
            Caption = 'Auto-create Item Barcode';
            DataClassification = CustomerContent;
        }
        field(50003; "HISCalculate No.2"; Boolean)
        {
            Caption = 'Calculate No.2';
            DataClassification = CustomerContent;
        }
        field(50004; HISPostInvAdjmtwithChanges; Boolean)
        {
            Caption = 'Post Inv. Adjmt. with Changes';
            DataClassification = CustomerContent;
            ObsoleteReason = 'Unsupported - replaced by CKL Lagerwert +';
            ObsoleteState = Pending;
            ObsoleteTag = '12.09.2025';
        }
        field(50005; "HISQuestion Update Shelf No."; Boolean)
        {
            Caption = 'Question Do Shelf Update';
            DataClassification = CustomerContent;
        }
    }
}
