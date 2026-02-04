page 50043 HISGroupAccounts
{
    ApplicationArea = All;
    Caption = 'GroupAccounts';
    PageType = List;
    SourceTable = HISGroupAccount;
    UsageCategory = Lists;
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                }
                field(Name; Rec.Name)
                {
                }
                field(Description; Rec.Description)
                {
                }
                field(SystemModifiedAt; Rec.SystemModifiedAt)
                {
                }
            }
        }
    }
}
