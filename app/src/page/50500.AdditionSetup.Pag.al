page 50500 HISAdditionSetup
{
    ApplicationArea = All;
    Caption = 'Addition Setup';
    DeleteAllowed = false;
    InsertAllowed = false;
    SourceTable = HISAdditionSetup;
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field(SalesOverheadAddition; Rec.SalesOverheadAddition) { }
                field(AdministrOverheadAddition; Rec.AdministrOverheadAddition) { }
                field(RiskOverheadAddition; Rec.RiskOverheadAddition) { }
                field(InterestOverheadAddition; Rec.InterestOverheadAddition) { }
                field(OverheadLevel1NotInUnitCost; Rec.OverheadLevel1NotInUnitCost) { }
            }
        }
        area(FactBoxes)
        {
            systempart(Links; Links)
            {
            }
            systempart(Notes; Notes)
            {
            }
        }
    }

    actions
    {
        area(Reporting)
        {
            action("UpdateAdditions")
            {
                Caption = 'Update Additions';
                Image = ExecuteBatch;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = report HISUpdateAddition;
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;
    end;
}

