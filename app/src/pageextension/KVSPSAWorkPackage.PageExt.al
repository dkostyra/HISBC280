pageextension 50258 "HISKVSPSAWork Package" extends "KVSPSAWork Package"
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
                ApplicationArea = All;
            }

            group("Hörmann")
            {
                Caption = 'Hörmann', Locked = true;
                field("HISAdd. Order No. Text"; Rec."HISAdd. Order No. Text")
                {
                    ApplicationArea = All;

                }
                field("HISDiffer. Budget Calculation"; Rec."HISDiffer. Budget Calculation")
                {
                    ApplicationArea = All;

                }
                field("HISCheck Usage On Closing Invoice"; Rec."HISCheckUsageOnClosing Invoice")
                {
                    ApplicationArea = All;

                }
                field("HISEffort Range Code"; Rec."HISEffort Range Code")
                {
                    ApplicationArea = All;

                }
                field(HISAddendum; Rec.HISAddendum)
                {
                    ApplicationArea = All;

                }
                field("HISWork Status"; Rec."HISWork Status")
                {
                    ApplicationArea = All;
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
}

