pageextension 50325 "HISKVSPSAMain Job" extends "KVSPSAMain Job"
{
    layout
    {
        addafter(GeneralGrp)
        {
            group(HIS)
            {
                Caption = 'HIS';
                field("HISExpected total order value"; Rec."HISExpected total order value")
                {
                    ApplicationArea = All;
                    ToolTip = 'Displays the expected total order value.';
                }
                field("HISExpected Siren Count"; Rec."HISExpected Siren Count")
                {
                    ApplicationArea = All;
                    ToolTip = 'Expected number of sirens.';
                }
                field("HISOrder Type HP"; Rec."HISOrder Type HP")
                {
                    ApplicationArea = All;
                    ToolTip = 'Order type HP.';
                }
                field("HISResponsibility Center Code"; Rec."HISResponsibility Center Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Responsibility unit for this main job.';
                }
                field(HISCompleted; Rec.HISCompleted)
                {
                    ApplicationArea = All;
                    ToolTip = 'Indicates whether the main job is completed.';
                }
                field("HISOrder Receipt Date HP"; Rec."HISOrder Receipt Date HP")
                {
                    ApplicationArea = All;
                    ToolTip = 'Order receipt date HP.';
                }
            }
        }
    }
}
