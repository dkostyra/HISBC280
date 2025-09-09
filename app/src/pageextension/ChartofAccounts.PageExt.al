pageextension 50004 HISChartOfAccounts extends "Chart of Accounts"
{
    layout
    {
        addafter("Default IC Partner G/L Acc. No")
        {
            field(HISEffortTypeCode; Rec.HISEffortTypeCode)
            {
                ApplicationArea = All;
                Caption = 'Effort Type Code';
                Visible = false;
            }
            field("HISSearch Name"; Rec."Search Name")
            {
                ApplicationArea = All;
                Caption = 'Search Name';
            }
            field(HISBlocked; Rec.Blocked)
            {
                ApplicationArea = All;
                Caption = 'Blocked';
            }
        }
    }
}
