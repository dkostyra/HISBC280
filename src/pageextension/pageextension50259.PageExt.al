pageextension 50259 HISpageextension50259 extends "Work Packages"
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
        addafter("Work Type Code")
        {
            field("HISWork Status"; "Work Status")
            {
                Description = 'HIS New';
            }
        }
        addafter("Common Code")
        {
            field("HISAdd. Order No. Text"; "Add. Order No. Text")
            {
                Description = 'HIS New';
            }
        }
        addafter("Budget Allowed")
        {
            field("HISDiffer. Budget Calculation"; "Differ. Budget Calculation")
            {
                Description = 'HIS New';
            }
            field("HISSales Budget Blocked"; "Sales Budget Blocked")
            {
                Description = 'HIS';
            }
        }
        addafter("HOAI Resource Group No.")
        {
            field("HISEffort Range Code"; "Effort Range Code")
            {
                Description = 'KVS New';
            }
            field(HISAddendum; Addendum)
            {
                Description = 'KVS New';
            }
            field("HISCheck Usage On Closing Invoice"; "Check Usage On Closing Invoice")
            {
                Description = 'KVS New';
            }
            field("HISHierarchy 1"; "Hierarchy 1")
            {
            }
            field("HISHierarchy 2"; "Hierarchy 2")
            {
            }
        }
    }
}

