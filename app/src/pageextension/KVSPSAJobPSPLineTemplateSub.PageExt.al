pageextension 50229 HISKVSPSAJobPSPLineTemplateSub extends KVSPSAJobPSPLineTemplateSub
{
    layout
    {
        addafter(Description2)
        {
            field(HISOutlineAgreementPerform; Rec.HISOutlineAgreementPerform)
            {
                ApplicationArea = All;

            }
        }
        addafter(Useasbundle)
        {
            field("HISPrint Order No. Addition"; Rec."HISPrint Order No. Addition")
            {
                ApplicationArea = All;

            }
        }
        addafter(WorkStatus)
        {
            field("HISSub-Project Manager"; Rec."HISSub-Project Manager")
            {
                ApplicationArea = All;
            }
            field("HISDiffer. Budget Calculation"; Rec."HISDiffer. Budget Calculation")
            {
                ApplicationArea = All;

            }
        }
    }
}