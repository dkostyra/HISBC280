pageextension 50623 "HISaWFDecOptionSetSubform" extends "aWF - Dec. Option Set Subform"
{
    layout
    {
        addafter(Value)
        {
            field("HISMandatory Comment"; Rec."HISMandatory Comment")
            {
                ApplicationArea = All;
            }
        }
    }
}