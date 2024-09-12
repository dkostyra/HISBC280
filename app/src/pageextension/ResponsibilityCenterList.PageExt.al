pageextension 50130 "HISResponsibility Center List" extends "Responsibility Center List"
{
    layout
    {
        addafter("Location Code")
        {
            field("HISName 2"; Rec."Name 2")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISGlobal Dimension 1 Code"; Rec."Global Dimension 1 Code")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISGlobal Dimension 2 Code"; Rec."Global Dimension 2 Code")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }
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
