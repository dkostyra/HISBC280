pageextension 50108 "HISDataExchFieldMappingPart" extends "Data Exch Field Mapping Part"
{
    layout
    {
        addafter(Priority)
        {
            field("HISUse Default Value"; Rec."Use Default Value")
            {
                ApplicationArea = All;
            }
            field("HISDefault Value"; Rec."Default Value")
            {
                ApplicationArea = All;
            }
        }
    }
}

