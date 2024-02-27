tableextension 50395 "HISCDC Document Capture Setup" extends "CDC Document Capture Setup"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-16  stw                  MultiLine Recognition:
    //                                      Fields added:
    //                                      - 75001 "Multi-Line Recognition Mode"
    //                                      - 75010 "Multi-Line Wizard Example 1"
    //                                      - 75011 "Multi-Line Wizard Example 2"
    //                                      - 75012 "Multi-Line Wizard Example 3"
    //                                      - 75013 "Multi-Line Wizard Example 4"
    // 002 2022-02-21  TEN  1622         Fields added:
    //                                   - 50000 "Fieldmapping Guar. Cust."
    //                                   - 50001 "Fieldmapping Guar. Vend."
    fields
    {
        field(50000; "HISFieldmapping Guar. Cust."; Integer)
        {
            Caption = 'Fieldmapping Guarantee Statement Customer';
            DataClassification = CustomerContent;
            Description = 'KVS002.TEN';
            // ToDo : Fieldmapping Tablerelation
            //TableRelation = "Fieldmapping Header"."Entry No.";
        }
        field(50001; "HISFieldmapping Guar. Vend."; Integer)
        {
            Caption = 'Fieldmapping Guarantee Statement Vendor';
            DataClassification = CustomerContent;
            Description = 'KVS002.TEN';
            //TableRelation = "Fieldmapping Header"."Entry No.";
        }
        field(75001; "HISMulti-Line Recognition Mode"; Option)
        {
            Caption = 'Multi-Line Recognition Mode';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw (KDC?)';
            OptionCaption = ' ,Manually,Comfort';
            OptionMembers = " ",Manually,Comfort;
        }
        field(75010; "HISMulti-Line Wizard Example 1"; Blob)
        {
            Caption = 'Multi-Line Wizard Example 1';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw (KDC?)';
        }
        field(75011; "HISMulti-Line Wizard Example 2"; Blob)
        {
            Caption = 'Multi-Line Wizard Example 2';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw (KDC?)';
        }
        field(75012; "HISMulti-Line Wizard Example 3"; Blob)
        {
            Caption = 'Multi-Line Wizard Example 3';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw (KDC?)';
        }
        field(75013; "HISMulti-Line Wizard Example 4"; Blob)
        {
            Caption = 'Multi-Line Wizard Example 4';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw (KDC?)';
        }
    }
}
