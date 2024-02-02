tableextension 50207 HIStableextension50207 extends "kvspsaWork Package"
{
    // #1..74
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-15  stw     51           New Field Effort Range
    //                         54           Get Product Group By Invoicing Type/No.
    //                         139          New Field Addendum
    //                         250          New Field Check Usage On Closing Invoice
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS168  2021-01-11  DAKO    100060217    New Field "Work Status"
    // 002 HIS310  2021-08-02  DAKO    200053731    New Field "Add. Order No. Text","Differ. Budget Calculation"
    // 003 HIS397  2022-02-23  DAKO    200066082    New Field "Sales Budget Blocked"
    // 004 HIS     2023-03-20  DAKO                 New Field "Gen. Prod. Posting Group"
    fields
    {
        field(50000; "HISWork Status"; Option)
        {
            Caption = 'Work Status';
            DataClassification = ToBeClassified;
            Description = 'HIS';
            OptionCaption = ' ,open,in progress,on hold,finished,checked,canceled';
            OptionMembers = " ",open,"in progress","on hold",finished,checked,canceled;
        }
        field(50001; "HISAdd. Order No. Text"; Text[20])
        {
            Caption = 'Add. Order No. Text';
            DataClassification = CustomerContent;
            Description = 'HIS310.DAKO';
        }
        field(50002; "HISSales Budget Blocked"; Boolean)
        {
            Caption = 'Sales Budget Blocked';
            DataClassification = CustomerContent;
            Description = 'HIS397.DAKO';
        }
        field(50003; "HISHierarchy 1"; Text[50])
        {
            Caption = 'Hierarchy 1';
            DataClassification = ToBeClassified;
            Description = 'HIS.DAKO';
        }
        field(50004; "HISHierarchy 2"; Text[50])
        {
            Caption = 'Hierarchy 2';
            DataClassification = ToBeClassified;
            Description = 'HIS.DAKO';
        }
        field(50020; "HISDiffer. Budget Calculation"; Boolean)
        {
            Caption = 'Differ. Budget Calculation';
            DataClassification = CustomerContent;
            Description = 'HIS301.DAKO';
        }
        field(50030; "HISGen. Prod. Posting Group"; Code[20])
        {
            Caption = 'Gen. Prod. Posting Group';
            DataClassification = ToBeClassified;
            Description = 'HIS.DAKO';
            TableRelation = "Gen. Product Posting Group";
        }
        field(50500; "HISCheck Usage On Closing Invoice"; Boolean)
        {
            Caption = 'Check Usage On Set Closing Invoice';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
        }
        field(50610; "HISEffort Range Code"; Code[20])
        {
            Caption = 'Effort Range Code';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            TableRelation = "HISEffort Range";
        }
        field(50611; HISAddendum; Boolean)
        {
            Caption = 'Addendum';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
        }
    }
    // keys
    // {
    //     key(Key1; "Check Usage On Closing Invoice")
    //     {
    //     }
    // }
}

