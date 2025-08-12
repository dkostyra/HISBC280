pageextension 50006 HISGLAccountList extends "G/L Account List"
{
    layout
    {
        addafter("Default Deferral Template Code")
        {
            field(HISEffortTypeCode; Rec.HISEffortTypeCode)
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }
}
