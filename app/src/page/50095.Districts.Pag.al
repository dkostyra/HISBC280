page 50095 HISDistricts
{
    ApplicationArea = All;
    Caption = 'Districts';
    PageType = List;
    SourceTable = HISDistrict;
    UsageCategory = Administration;
    Editable = true;


    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Code"; Rec."Code")
                {
                    ApplicationArea = All;
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                }
                field(County; Rec.County)
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
