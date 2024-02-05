#pragma implicitwith disable
pageextension 50108 HISpageextension50108 extends "Data Exch Field Mapping Part"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS037  2019-12-10  DAKO    KVS996       Fields inserted: Default Value, Use default Value
    layout
    {
        addafter(Priority)
        {
            field("HISUse Default Value"; Rec."Use Default Value")
            {
                Description = 'HIS New';
                ApplicationArea = All;
            }
            field("HISDefault Value"; Rec."Default Value")
            {
                Description = 'HIS New';
                ApplicationArea = All;
            }
        }
    }
}

#pragma implicitwith restore

