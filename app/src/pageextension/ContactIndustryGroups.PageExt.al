pageextension 50112 HISContactIndustryGroups extends "Contact Industry Groups"
{
    layout
    {
        addafter("Industry Group Description")
        {
            field(HISDescription; Rec.HISDescription)
            {
                ApplicationArea = All;
            }
        }
    }
}
