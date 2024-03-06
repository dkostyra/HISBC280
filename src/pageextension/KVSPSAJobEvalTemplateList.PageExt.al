#pragma implicitwith disable
pageextension 50212 "HISKVSPSAJobEvalTemplateList" extends "KVSPSAJob Eval. Template List"
{
    // #1..15
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-26  stw     187          show fields "Job Description" and "Value 1 - 10"
    //                         214          Action added: Delete Delete Job Eval. Templates
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS104  2020-07-31  DAKO    100057732    New Field "Responsibility Center"
    // 003 HIS086  2020-06-15  stw     1223         Implement KT1223 (HIS086)
    layout
    {
        addafter(JobNo)
        {
            field("HISJob Description"; Rec."HISJob Description")
            {
                ApplicationArea = All;
                Description = 'KVS New';
                DrillDown = false;
            }
        }
        addafter(PostingPeriod)
        {
            field("HISResponsibility Center"; Rec."HISResponsibility Center")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
            field("HISValue 1"; Rec."HISValue 1")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISValue 2"; Rec."HISValue 2")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISValue 3"; Rec."HISValue 3")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISValue 4"; Rec."HISValue 4")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISValue 5"; Rec."HISValue 5")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISValue 6"; Rec."HISValue 6")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISValue 7"; Rec."HISValue 7")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISValue 8"; Rec."HISValue 8")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISValue 9"; Rec."HISValue 9")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISValue 10"; Rec."HISValue 10")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("ColumnValuesDisplayed[1,1]"; ColumnValuesDisplayed[1, 1])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[1, 1];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[2,1]"; ColumnValuesDisplayed[2, 1])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[2, 1];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[3,1]"; ColumnValuesDisplayed[3, 1])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[3, 1];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[4,1]"; ColumnValuesDisplayed[4, 1])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[4, 1];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[5,1]"; ColumnValuesDisplayed[5, 1])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[5, 1];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[6,1]"; ColumnValuesDisplayed[6, 1])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[6, 1];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[7,1]"; ColumnValuesDisplayed[7, 1])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[7, 1];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[8,1]"; ColumnValuesDisplayed[8, 1])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[8, 1];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[9,1]"; ColumnValuesDisplayed[9, 1])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[9, 1];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[10,1]"; ColumnValuesDisplayed[10, 1])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[10, 1];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[1,2]"; ColumnValuesDisplayed[1, 2])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[1, 2];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[2,2]"; ColumnValuesDisplayed[2, 2])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[2, 2];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[3,2]"; ColumnValuesDisplayed[3, 2])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[3, 2];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[4,2]"; ColumnValuesDisplayed[4, 2])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[4, 2];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[5,2]"; ColumnValuesDisplayed[5, 2])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[5, 2];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[6,2]"; ColumnValuesDisplayed[6, 2])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[6, 2];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[7,2]"; ColumnValuesDisplayed[7, 2])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[7, 2];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[8,2]"; ColumnValuesDisplayed[8, 2])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[8, 2];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[9,2]"; ColumnValuesDisplayed[9, 2])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[9, 2];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[10,2]"; ColumnValuesDisplayed[10, 2])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[10, 2];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[1,3]"; ColumnValuesDisplayed[1, 3])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[1, 3];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[2,3]"; ColumnValuesDisplayed[2, 3])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[2, 3];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[3,3]"; ColumnValuesDisplayed[3, 3])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[3, 3];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[4,3]"; ColumnValuesDisplayed[4, 3])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[4, 3];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[5,3]"; ColumnValuesDisplayed[5, 3])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[5, 3];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[6,3]"; ColumnValuesDisplayed[6, 3])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[6, 3];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[7,3]"; ColumnValuesDisplayed[7, 3])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[7, 3];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[8,3]"; ColumnValuesDisplayed[8, 3])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[8, 3];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[9,3]"; ColumnValuesDisplayed[9, 3])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[9, 3];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[10,3]"; ColumnValuesDisplayed[10, 3])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[10, 3];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[1,4]"; ColumnValuesDisplayed[1, 4])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[1, 4];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[2,4]"; ColumnValuesDisplayed[2, 4])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[2, 4];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[3,4]"; ColumnValuesDisplayed[3, 4])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[3, 4];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[4,4]"; ColumnValuesDisplayed[4, 4])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[4, 4];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[5,4]"; ColumnValuesDisplayed[5, 4])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[5, 4];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[6,4]"; ColumnValuesDisplayed[6, 4])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[6, 4];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[7,4]"; ColumnValuesDisplayed[7, 4])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[7, 4];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[8,4]"; ColumnValuesDisplayed[8, 4])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[8, 4];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[9,4]"; ColumnValuesDisplayed[9, 4])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[9, 4];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[10,4]"; ColumnValuesDisplayed[10, 4])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[10, 4];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[1,5]"; ColumnValuesDisplayed[1, 5])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[1, 5];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[2,5]"; ColumnValuesDisplayed[2, 5])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[2, 5];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[3,5]"; ColumnValuesDisplayed[3, 5])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[3, 5];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[4,5]"; ColumnValuesDisplayed[4, 5])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[4, 5];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[5,5]"; ColumnValuesDisplayed[5, 5])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[5, 5];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[6,5]"; ColumnValuesDisplayed[6, 5])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[6, 5];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[7,5]"; ColumnValuesDisplayed[7, 5])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[7, 5];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[8,5]"; ColumnValuesDisplayed[8, 5])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[8, 5];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[9,5]"; ColumnValuesDisplayed[9, 5])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[9, 5];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[10,5]"; ColumnValuesDisplayed[10, 5])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[10, 5];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[1,6]"; ColumnValuesDisplayed[1, 6])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[1, 6];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[2,6]"; ColumnValuesDisplayed[2, 6])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[2, 6];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[3,6]"; ColumnValuesDisplayed[3, 6])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[3, 6];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[4,6]"; ColumnValuesDisplayed[4, 6])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[4, 6];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[5,6]"; ColumnValuesDisplayed[5, 6])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[5, 6];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[6,6]"; ColumnValuesDisplayed[6, 6])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[6, 6];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[7,6]"; ColumnValuesDisplayed[7, 6])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[7, 6];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[8,6]"; ColumnValuesDisplayed[8, 6])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[8, 6];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[9,6]"; ColumnValuesDisplayed[9, 6])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[9, 6];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[10,6]"; ColumnValuesDisplayed[10, 6])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[10, 6];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[1,7]"; ColumnValuesDisplayed[1, 7])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[1, 7];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[2,7]"; ColumnValuesDisplayed[2, 7])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[2, 7];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[3,7]"; ColumnValuesDisplayed[3, 7])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[3, 7];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[4,7]"; ColumnValuesDisplayed[4, 7])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[4, 7];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[5,7]"; ColumnValuesDisplayed[5, 7])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[5, 7];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[6,7]"; ColumnValuesDisplayed[6, 7])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[6, 7];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[7,7]"; ColumnValuesDisplayed[7, 7])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[7, 7];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[8,7]"; ColumnValuesDisplayed[8, 7])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[8, 7];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[9,7]"; ColumnValuesDisplayed[9, 7])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[9, 7];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[10,7]"; ColumnValuesDisplayed[10, 7])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[10, 7];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[1,8]"; ColumnValuesDisplayed[1, 8])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[1, 8];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[2,8]"; ColumnValuesDisplayed[2, 8])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[2, 8];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[3,8]"; ColumnValuesDisplayed[3, 8])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[3, 8];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[4,8]"; ColumnValuesDisplayed[4, 8])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[4, 8];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[5,8]"; ColumnValuesDisplayed[5, 8])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[5, 8];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[6,8]"; ColumnValuesDisplayed[6, 8])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[6, 8];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[7,8]"; ColumnValuesDisplayed[7, 8])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[7, 8];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[8,8]"; ColumnValuesDisplayed[8, 8])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[8, 8];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[9,8]"; ColumnValuesDisplayed[9, 8])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[9, 8];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[10,8]"; ColumnValuesDisplayed[10, 8])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[10, 8];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[1,9]"; ColumnValuesDisplayed[1, 9])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[1, 9];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[2,9]"; ColumnValuesDisplayed[2, 9])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[2, 9];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[3,9]"; ColumnValuesDisplayed[3, 9])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[3, 9];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[4,9]"; ColumnValuesDisplayed[4, 9])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[4, 9];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[5,9]"; ColumnValuesDisplayed[5, 9])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[5, 9];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[6,9]"; ColumnValuesDisplayed[6, 9])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[6, 9];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[7,9]"; ColumnValuesDisplayed[7, 9])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[7, 9];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[8,9]"; ColumnValuesDisplayed[8, 9])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[8, 9];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[9,9]"; ColumnValuesDisplayed[9, 9])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[9, 9];
                Description = 'HIS New';
            }
            field("ColumnValuesDisplayed[10,9]"; ColumnValuesDisplayed[10, 9])
            {
                ApplicationArea = All;
                BlankZero = true;
                CaptionClass = '1,5,,' + ColumnTextDisplayed[10, 9];
                Description = 'HIS New';
            }
        }
    }
    actions
    {
        addfirst(Processing)
        {
            group(HISAction50093)
            {
                Caption = '&Job-Template';
                Description = 'KVS New';
                Image = Template;
            }
            action("HISDelete Job Eval. Templates")
            {
                ApplicationArea = All;
                Caption = 'Delete Job Eval. Templates';
                Description = 'KVS New';
                Image = Delete;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = report "HISDelete Job Eval. Templates";
            }
            action("HISExcel Export")
            {
                ApplicationArea = All;
                Caption = 'Excel Export';
                Description = 'KVS New';
                Image = Excel;
                RunObject = report "HISJob Evaluation 2 Excel";
            }
        }
    }

    var
        EvalTemplate: Record "KVSPSAEvaluation Template";
        EvalTemplateCode: Code[20];
        ColumnValuesDisplayed: array[10, 10] of Decimal;
        ColumnTextDisplayed: array[10, 10] of Text;

    //Unsupported feature: Code Insertion on "OnAfterGetRecord".

    //trigger OnAfterGetRecord()
    //begin
    /*
    // START KVS001.stw
    CalcJobEvalFields(Rec);
    // STOP KVS001.stw
    */
    //end;

    //Unsupported feature: Code Insertion on "OnOpenPage".

    //trigger OnOpenPage()
    //begin
    /*
    // START KVS001.stw
    GetEvalBook;
    SetHeadlines;
    // STOP KVS001.stw
    */
    //end;

    local procedure GetEvalBook()
    begin
        // START KVS001.stw
        EvalTemplate.SetRange("HISShow in Job Evaluation", true);
        if EvalTemplate.FindFirst() then
            EvalTemplateCode := EvalTemplate."Evaluation Book Code";
        // STOP KVS001.stw
    end;

    local procedure SetHeadlines()
    var
        JobEvalTemplLine: Record KVSPSAJobEvaluationTemplateLi;
        i: Integer;
        j: Integer;
        k: Integer;
    begin
        // START KVS001.stw
        EvalTemplate.SetRange("Evaluation Book Code", EvalTemplateCode);
        EvalTemplate.SetRange("HISShow in Job Evaluation", true);

        if EvalTemplate.FindSet() then begin
            i := 1;
            j := 1;
            repeat
                for k := 1 to 4 do begin
                    if k = 1 then
                        ColumnTextDisplayed[i, j] := JobEvalTemplLine.FieldCaption("Input Amount") + ' ' + EvalTemplate.Description;
                    if k = 2 then
                        ColumnTextDisplayed[i, j] := JobEvalTemplLine.FieldCaption("Evaluation Amount") + ' ' + EvalTemplate.Description;
                    if k = 3 then
                        ColumnTextDisplayed[i, j] := JobEvalTemplLine.FieldCaption("Amount to Post") + ' ' + EvalTemplate.Description;
                    if k = 4 then
                        ColumnTextDisplayed[i, j] := JobEvalTemplLine.FieldCaption("Amount Posted Previous") + ' ' + EvalTemplate.Description;

                    if i = 10 then begin
                        i := 1;
                        j := j + 1;
                    end else
                        i := i + 1;
                end;
            until EvalTemplate.Next() = 0;
        end;
        // STOP KVS001.stw
    end;

    local procedure CalcJobEvalFields(pJobEvalHeader: Record KVSPSAJobEvaluationTemplateHdr)
    var
        JobEvalTemplLine: Record KVSPSAJobEvaluationTemplateLi;
        i: Integer;
        j: Integer;
        k: Integer;
    begin
        // START KVS001.stw
        EvalTemplate.Reset();
        EvalTemplate.SetRange("Evaluation Book Code", EvalTemplateCode);
        EvalTemplate.SetRange("HISShow in Job Evaluation", true);

        if EvalTemplate.FindSet() then begin
            i := 1;
            j := 1;

            repeat
                JobEvalTemplLine.SetRange("Job No.", pJobEvalHeader."Job No.");
                JobEvalTemplLine.SetRange("Evaluation Book Code", EvalTemplateCode);
                JobEvalTemplLine.SetRange("Row No.", EvalTemplate."Row No.");
                for k := 1 to 4 do begin
                    if k = 1 then
                        if JobEvalTemplLine.FindFirst() then
                            ColumnValuesDisplayed[i, j] := JobEvalTemplLine."Input Amount"
                        else
                            ColumnValuesDisplayed[i, j] := 0;
                    if k = 2 then
                        if JobEvalTemplLine.FindFirst() then
                            ColumnValuesDisplayed[i, j] := JobEvalTemplLine."Evaluation Amount"
                        else
                            ColumnValuesDisplayed[i, j] := 0;
                    if k = 3 then
                        if JobEvalTemplLine.FindFirst() then
                            ColumnValuesDisplayed[i, j] := JobEvalTemplLine."Amount to Post"
                        else
                            ColumnValuesDisplayed[i, j] := 0;
                    if k = 4 then
                        if JobEvalTemplLine.FindFirst() then
                            ColumnValuesDisplayed[i, j] := JobEvalTemplLine."Amount Posted Previous"
                        else
                            ColumnValuesDisplayed[i, j] := 0;

                    if i = 10 then begin
                        i := 1;
                        j := j + 1;
                    end else
                        i := i + 1;
                end;
            until EvalTemplate.Next() = 0;
        end;
        // STOP KVS001.stw
    end;
}

#pragma implicitwith restore
