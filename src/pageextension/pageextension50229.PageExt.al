#pragma implicitwith disable
pageextension 50229 HISpageextension50229 extends KVSPSAJobPSPLineTemplateSub
{
    // #1..64
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-26  stw     39           Add "Outline Agreement Performance"
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS310  2021-08-02  DAKO    200053731    New Field "Add. Order No. Text"
    // 002 HIS301  2021-09-01  DAKO    200053730    New Field "Differ. Budget Calculation"
    // 003 HIS     2023-09-06  DAKO                 New Field "Sub-Project Leader"
    layout
    {
        addafter(Description2)
        {
            field(HISOutlineAgreementPerform; Rec.HISOutlineAgreementPerform)
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
        }
        addafter(Useasbundle)
        {
            field("HISPrint Order No. Addition"; Rec."HISPrint Order No. Addition")
            {
                ApplicationArea = All;
                Description = 'HIS New';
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
                Description = 'HIS New';
            }
        }
    }
}

#pragma implicitwith restore
