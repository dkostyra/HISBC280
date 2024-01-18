tableextension 50134 HIStableextension50134 extends "KVSPSA Job PSP Line Template"
{
    // #1..89
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-11  stw     39           New Field 50800 "Outline Agreement Performance" Boolean
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS301  2021-09-01  DAKO    200053730    New Field "Differ. Budget Calculation", "Print Order No. Addition"
    // 002 HIS     2023-09-06  DAKO                 New Field "Sub-Project Leader"
    fields
    {
        field(50005; "HISPrint Order No. Addition"; Boolean)
        {
            Caption = 'Print Order No. Addition';
            DataClassification = CustomerContent;
            Description = 'HIS.DAKO';
        }
        field(50020; "HISDiffer. Budget Calculation"; Boolean)
        {
            Caption = 'Differ. Budget Calculation';
            DataClassification = CustomerContent;
            Description = 'HIS301.DAKO';
        }
        field(50025; "HISSub-Project Manager"; Code[20])
        {
            Caption = 'Sub-Project Manager';
            DataClassification = ToBeClassified;
            Description = 'HIS.DAKO';
            TableRelation = Resource."No.";
        }
        field(50800; "HISOutline Agreement Performance"; Boolean)
        {
            Caption = 'Outline Agreement Performance';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
        }
    }
}

