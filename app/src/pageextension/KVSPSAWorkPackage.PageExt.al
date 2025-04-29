pageextension 50258 "HISKVSPSAWork Package" extends "KVSPSAWork Package"
{
    layout
    {
        addafter(General)
        {
            group("Hörmann")
            {
                Caption = 'Hörmann', Locked = true;
                field("HISAdd. Order No. Text"; Rec."HISAdd. Order No. Text")
                {
                    ApplicationArea = All;
                }
                field("HISSales Budget Blocked"; Rec."HISSales Budget Blocked")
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
                field("HISGen. Prod. Posting Group"; Rec."HISGen. Prod. Posting Group")
                {
                    ApplicationArea = All;
                }
                field(HISTransJobEntryToPSATempVis; Rec.HISTransJobEntryToPSATempVis)
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
