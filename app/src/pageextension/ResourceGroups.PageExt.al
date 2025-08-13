pageextension 50034 HISResourceGroups extends "Resource Groups"
{
    layout
    {
        addafter(Name)
        {
            field(HISEffortTypeCode; Rec.HISEffortTypeCode)
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }
}
