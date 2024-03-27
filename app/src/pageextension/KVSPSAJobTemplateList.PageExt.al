pageextension 50227 HISKVSPSAJobTemplateList extends "KVSPSAJob Template List"
{
    layout
    {
        addafter(NoSeries)
        {
            field("HISOutline Agreement No."; Rec."HISOutline Agreement No.")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }
}

