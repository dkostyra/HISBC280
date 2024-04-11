pageextension 50259 "HISKVSPSAWork Packages" extends "KVSPSAWork Packages"
{
    layout
    {
        addafter(WorkTypeCode)
        {
            field("HISWork Status"; Rec."HISWork Status")
            {
                ApplicationArea = All;

            }
        }
        addafter(CommonCode)
        {
            field("HISAdd. Order No. Text"; Rec."HISAdd. Order No. Text")
            {
                ApplicationArea = All;

            }
        }
        addafter(BudgetAllowed)
        {
            field("HISDiffer. Budget Calculation"; Rec."HISDiffer. Budget Calculation")
            {
                ApplicationArea = All;

            }
            field("HISSales Budget Blocked"; Rec."HISSales Budget Blocked")
            {
                ApplicationArea = All;
                Description = 'HIS';
            }

            field("HISEffort Range Code"; Rec."HISEffort Range Code")
            {
                ApplicationArea = All;

            }
            field(HISAddendum; Rec.HISAddendum)
            {
                ApplicationArea = All;

            }
            field("HISCheck Usage On Closing Invoice"; Rec."HISCheckUsageOnClosing Invoice")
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

