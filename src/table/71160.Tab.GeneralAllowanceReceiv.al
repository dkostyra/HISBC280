table 71160 "HISGeneral Allowance Receiv."
{
    // ---------------------------------------------
    // KUMAvision AG: G/L PRO-Module (GL)
    // ---------------------------------------------
    // Nr. Update Date     SS     Description
    // ---------------------------------------------
    // 00         10.02.12 sk     created
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-10-26  stw     1593         Fixes for BC14 (Posting Group Length)

    Caption = 'General Allowance Receiv.';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Customer Posting Group"; Code[20])
        {
            Caption = 'Customer Posting Group';
            TableRelation = "Customer Posting Group";
        }
        field(2; "Report Period"; Code[10])
        {
            Caption = 'Report Period';
            TableRelation = "HISReport Period"."Report Period";
        }
        field(3; "Use for report"; Integer)
        {
            Caption = 'Use for report';
            TableRelation = AllObjWithCaption."Object ID" where("Object Type" = const(Report));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(4; "Allowance %"; Decimal)
        {
            Caption = 'Allowance %';
            MaxValue = 100;
            MinValue = 0;
        }
    }

    keys
    {
        key(Key1; "Customer Posting Group", "Report Period", "Use for report")
        {
            Clustered = true;
        }
    }
}
