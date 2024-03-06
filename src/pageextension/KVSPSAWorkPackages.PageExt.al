#pragma implicitwith disable
pageextension 50259 "HISKVSPSAWork Packages" extends "KVSPSAWork Packages"
{
    // #1..56
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-25  stw     51           New Field Effort Range
    //                         139          New Field Addendum
    //                         250          New Field Check Usage On Closing Invoice
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS168  2020-01-11  DAKO    100060217    New Field "Work Status"
    // 002 HIS310  2021-08-02  DAKO    200053731    New Field "Add. Order No. Text"
    // 003 HIS301  2021-09-01  DAKO    200053730    New Field "Differ. Budget Calculation"
    // 004 HIS397  2022-02-23  DAKO    200066082    New Field "Sales Budget Blocked"
    // 005 HIS     2023-11-21  DAKO    200111686    New Fields "Hierarchy 1", "Hierarchy 2"
    layout
    {
        addafter(WorkTypeCode)
        {
            field("HISWork Status"; Rec."HISWork Status")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
        }
        addafter(CommonCode)
        {
            field("HISAdd. Order No. Text"; Rec."HISAdd. Order No. Text")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
        }
        addafter(BudgetAllowed)
        {
            field("HISDiffer. Budget Calculation"; Rec."HISDiffer. Budget Calculation")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
            field("HISSales Budget Blocked"; Rec."HISSales Budget Blocked")
            {
                ApplicationArea = All;
                Description = 'HIS';
            }

            field("HISEffort Range Code"; Rec."HISEffort Range Code")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field(HISAddendum; Rec.HISAddendum)
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISCheck Usage On Closing Invoice"; Rec."HISCheckUsageOnClosing Invoice")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISHierarchy 1"; Rec."HISHierarchy 1")
            {
                ApplicationArea = All;
            }
            field("HISHierarchy 2"; Rec."HISHierarchy 2")
            {
                ApplicationArea = All;
            }
        }
    }
}

#pragma implicitwith restore
