pageextension 50129 "HISResponsibility Center Card" extends "Responsibility Center Card"
{
    actions
    {
        addafter("&Resp. Ctr.")
        {
            group("Hörmann")
            {
                Caption = 'Hörmann', Locked = true;
                action(HISJobAdditionRates)
                {
                    ApplicationArea = All;
                    Caption = 'Job Addition Rates';
                    Image = LineDiscount;
                    RunObject = page HISAdditionRates;
                    RunPageLink = ResponsibilityCenter = field(Code);
                    RunPageView = sorting(ResponsibilityCenter, JobNo, AdditionCode, GeneralProductPostingGroup, StartingDate);
                }
            }
        }
        addlast(Category_Process)
        {
            actionref(HISJobAdditionRates_Promoted; HISJobAdditionRates)
            {
            }
        }
    }
}
