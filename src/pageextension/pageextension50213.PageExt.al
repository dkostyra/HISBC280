pageextension 50213 HISpageextension50213 extends "Posted Job Eval. Template List"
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
        addafter("Job No.")
        {
            field("HISJob Description"; "Job Description")
            {
                DrillDown = false;
            }
            field("HISResponsibility Center"; "Responsibility Center")
            {
                Description = 'HIS New';
            }
        }
        addafter("Posting Period")
        {
            field("HISValue Type 1"; "Value Type 1")
            {
                Description = 'KVS New';
            }
            field("HISValue 1"; "Value 1")
            {
                Description = 'KVS New';
            }
            field("HISValue Type 2"; "Value Type 2")
            {
                Description = 'KVS New';
            }
            field("HISValue 2"; "Value 2")
            {
                Description = 'KVS New';
            }
            field("HISValue Type 3"; "Value Type 3")
            {
                Description = 'KVS New';
            }
            field("HISValue 3"; "Value 3")
            {
                Description = 'KVS New';
            }
            field("HISValue Type 4"; "Value Type 4")
            {
                Description = 'KVS New';
            }
            field("HISValue 4"; "Value 4")
            {
                Description = 'KVS New';
            }
            field("HISValue Type 5"; "Value Type 5")
            {
                Description = 'KVS New';
            }
            field("HISValue 5"; "Value 5")
            {
                Description = 'KVS New';
            }
            field("HISValue Type 6"; "Value Type 6")
            {
                Description = 'KVS New';
            }
            field("HISValue 6"; "Value 6")
            {
                Description = 'KVS New';
            }
            field("HISValue Type 7"; "Value Type 7")
            {
                Description = 'KVS New';
            }
            field("HISValue 7"; "Value 7")
            {
                Description = 'KVS New';
            }
            field("HISValue Type 8"; "Value Type 8")
            {
                Description = 'KVS New';
            }
            field("HISValue 8"; "Value 8")
            {
                Description = 'KVS New';
            }
            field("HISValue Type 9"; "Value Type 9")
            {
                Description = 'KVS New';
            }
            field("HISValue 9"; "Value 9")
            {
                Description = 'KVS New';
            }
            field("HISValue Type 10"; "Value Type 10")
            {
                Description = 'KVS New';
            }
            field("HISValue 10"; "Value 10")
            {
                Description = 'KVS New';
            }
        }
    }
}

