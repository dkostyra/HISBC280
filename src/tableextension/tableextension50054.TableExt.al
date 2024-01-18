tableextension 50054 HIStableextension50054 extends "Inventory Setup"
{
    // #1..14
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS066  2020-04-02  DAKO    100052905    New Fields "Update Shelf No", "Location Filter Shelf Upd"
    // 002 HIS088  2020-06-15  DAKO    100056093    New Field "Auto-create Item Barcode"
    // 003 HIS     2022-10-13  DAKO                 New Field "Calculate No.2"
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2023-05-12  stw     HOER46-95    Implement Inventory Change Posting (New Field 50004)
    fields
    {
        field(50000; "HISUpdate Shelf No."; Boolean)
        {
            Caption = 'Update Shelf No.';
            DataClassification = CustomerContent;
            Description = 'HIS.DAKO';
        }
        field(50001; "HISLocation Filter Shelf Update"; Text[30])
        {
            Caption = 'Location Filter Shelf Update';
            DataClassification = CustomerContent;
            Description = 'HIS.DAKO';
        }
        field(50002; "HISAuto-create Item Barcode"; Boolean)
        {
            Caption = 'Auto-create Item Barcode';
            DataClassification = CustomerContent;
            Description = 'HIS088.dako';
        }
        field(50003; "HISCalculate No.2"; Boolean)
        {
            Caption = 'Calculate No.2';
            DataClassification = ToBeClassified;
            Description = 'HIS.DAKO';
        }
        field(50004; "HISPost Inv. Adjmt. with Changes"; Boolean)
        {
            Caption = 'Post Inv. Adjmt. with Changes';
            DataClassification = CustomerContent;
            Description = 'KVS001';
        }
    }
}

