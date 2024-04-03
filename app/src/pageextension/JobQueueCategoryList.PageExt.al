pageextension 50099 "HISJobQueueCategoryList" extends "Job Queue Category List"
{
    layout
    {
        addlast(Group)
        {
            field(HISMonitoring; Rec.HISMonitoring)
            {
                ApplicationArea = All;
            }
            field("HISSend Alert to E-Mail"; Rec."HISSend Alert to E-Mail")
            {
                ApplicationArea = All;
            }
        }
    }
}

