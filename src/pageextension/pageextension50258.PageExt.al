#pragma implicitwith disable
pageextension 50258 HISpageextension50258 extends "KVSPSAWork Package"
{
    // #1..17
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-25  stw     51           New Field Effort Range
    //                         139          New Field Addendum
    //                         250          New Field Check Usage On Closing Invoice
    //                         1594         Add HIS Fields Work Status, Add. Order No. Text, Differ Budget Calculation
    // 002 2022-11-07  stw                  Add Work Status
    // 
    // 
    // HIS.DAKO  2023-03-20  New Field "Gen. Prod Posting Group"
    // HIS.DAKO  2023-10-31  New Fields Hierarchy 1/2
    layout
    {
        addafter(General)
        {
            field("HISGen. Prod. Posting Group"; Rec."HISGen. Prod. Posting Group")
            {
            }

            group("Hörmann")
            {
                Caption = 'Hörmann';
                field("HISAdd. Order No. Text"; Rec."HISAdd. Order No. Text")
                {
                    Description = 'KVS New';
                }
                field("HISDiffer. Budget Calculation"; Rec."HISDiffer. Budget Calculation")
                {
                    Description = 'KVS New';
                }
                field("HISCheck Usage On Closing Invoice"; Rec."HISCheck Usage On Closing Invoice")
                {
                    Description = 'KVS New';
                }
                field("HISEffort Range Code"; Rec."HISEffort Range Code")
                {
                    Description = 'KVS New';
                }
                field(HISAddendum; Rec.HISAddendum)
                {
                    Description = 'KVS New';
                }
                field("HISWork Status"; Rec."HISWork Status") { }
                field("HISHierarchy 1"; Rec."HISHierarchy 1") { }
                field("HISHierarchy 2"; Rec."HISHierarchy 2") { }
            }
        }
    }
}

#pragma implicitwith restore

