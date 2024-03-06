#pragma implicitwith disable
pageextension 50108 "HISDataExchFieldMappingPart" extends "Data Exch Field Mapping Part"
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
                ApplicationArea = All;
                Description = 'HIS New';
            }
            field("HISDefault Value"; Rec."Default Value")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
        }
    }
}

#pragma implicitwith restore
