pageextension 50229 HISpageextension50229 extends "PSA Job PSP Line Template Sub"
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
        addafter("Description 2")
        {
            field("HISOutline Agreement Performance"; "Outline Agreement Performance")
            {
                Description = 'KVS New';
            }
        }
        addafter("Use as bundle")
        {
            field("HISPrint Order No. Addition"; "Print Order No. Addition")
            {
                Description = 'HIS New';
            }
        }
        addafter("Work Status")
        {
            field("HISSub-Project Manager"; "Sub-Project Manager")
            {
            }
            field("HISDiffer. Budget Calculation"; "Differ. Budget Calculation")
            {
                Description = 'HIS New';
            }
        }
    }
}

