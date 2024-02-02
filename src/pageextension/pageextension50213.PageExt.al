#pragma implicitwith disable
pageextension 50213 HISpageextension50213 extends KVSPSAPostedJobEvalTemplatList
{
    // #1..18
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-26  stw     187          show fields "Job Description", "Value Type 1 - 10" and "Value 1 - 10"
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS104  2020-08-25  DAKO    100057732    New Field "Responsibility Center"
    layout
    {
        addafter(JobNo)
        {
            field("HISJob Description"; Rec."HISJob Description")
            {
                DrillDown = false;
            }
            field("HISResponsibility Center"; Rec."HISResponsibility Center")
            {
                Description = 'HIS New';
            }
        }
        addafter(PostingPeriod)
        {
            field("HISValue Type 1"; Rec."HISValue Type 1")
            {
                Description = 'KVS New';
            }
            field("HISValue 1"; Rec."HISValue 1")
            {
                Description = 'KVS New';
            }
            field("HISValue Type 2"; Rec."HISValue Type 2")
            {
                Description = 'KVS New';
            }
            field("HISValue 2"; Rec."HISValue 2")
            {
                Description = 'KVS New';
            }
            field("HISValue Type 3"; Rec."HISValue Type 3")
            {
                Description = 'KVS New';
            }
            field("HISValue 3"; Rec."HISValue 3")
            {
                Description = 'KVS New';
            }
            field("HISValue Type 4"; Rec."HISValue Type 4")
            {
                Description = 'KVS New';
            }
            field("HISValue 4"; Rec."HISValue 4")
            {
                Description = 'KVS New';
            }
            field("HISValue Type 5"; Rec."HISValue Type 5")
            {
                Description = 'KVS New';
            }
            field("HISValue 5"; Rec."HISValue 5")
            {
                Description = 'KVS New';
            }
            field("HISValue Type 6"; Rec."HISValue Type 6")
            {
                Description = 'KVS New';
            }
            field("HISValue 6"; Rec."HISValue 6")
            {
                Description = 'KVS New';
            }
            field("HISValue Type 7"; Rec."HISValue Type 7")
            {
                Description = 'KVS New';
            }
            field("HISValue 7"; Rec."HISValue 7")
            {
                Description = 'KVS New';
            }
            field("HISValue Type 8"; Rec."HISValue Type 8")
            {
                Description = 'KVS New';
            }
            field("HISValue 8"; Rec."HISValue 8")
            {
                Description = 'KVS New';
            }
            field("HISValue Type 9"; Rec."HISValue Type 9")
            {
                Description = 'KVS New';
            }
            field("HISValue 9"; Rec."HISValue 9")
            {
                Description = 'KVS New';
            }
            field("HISValue Type 10"; Rec."HISValue Type 10")
            {
                Description = 'KVS New';
            }
            field("HISValue 10"; Rec."HISValue 10")
            {
                Description = 'KVS New';
            }
        }
    }
}

#pragma implicitwith restore

