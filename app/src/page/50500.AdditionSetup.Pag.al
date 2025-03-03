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
                field("Commit after every"; Rec."Commit after every") { }
                field("Last committed EntryNo"; Rec."Last committed EntryNo") { }
                field("Last committed Job No"; Rec."Last committed Job No") { }
            }
        }
        area(FactBoxes)
        {
            systempart(Links; Links) { }
            systempart(Notes; Notes) { }
        }
    }

    actions
    {
        area(Reporting)
        {
            action(UpdateAdditions)
            {
                Caption = 'Update Additions';
                Image = ExecuteBatch;
                RunObject = report HISUpdateAddition;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                actionref(UpdateAdditions_Promoted; UpdateAdditions)
                {
                }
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
