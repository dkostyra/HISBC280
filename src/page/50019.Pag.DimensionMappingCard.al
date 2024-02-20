page 50019 "HISDimension Mapping Card"
{
    ApplicationArea = All;
    Caption = 'Dimensionsmapping Karte';
    PageType = Card;
    SourceTable = "HISDimension Mapping";
    SourceTableView = sorting("Dimension Code", "Dimension Value Code")
                      order(ascending);

    layout
    {
        area(Content)
        {
            group(Allgemein)
            {
                field(Number; Rec.Number)
                {
                    Caption = 'Kennung';
                }
                field(Description; Rec.Description) { }
                field("Dimension Code"; Rec."Dimension Code") { }
                field("Dimension Value Code"; Rec."Dimension Value Code") { }
                field("Dimension Value Name"; Rec."Dimension Value Name")
                {
                    Editable = false;
                }
            }
            group(Zuordnung)
            {
                field("Job No."; Rec."Job No.") { }
                field("Job Description"; Rec."Job Description")
                {
                    Editable = false;
                }
                field("Job Cost Center"; Rec."Job Cost Center")
                {
                    Editable = false;
                }
                field("Responsible Type"; Rec."Responsible Type") { }
                field("Responsible Code"; Rec."Responsible Code") { }
                field("Responsible Name"; Rec."Responsible Name")
                {
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(Creation)
        {
            action(List)
            {
                Caption = 'Übersicht';
                RunObject = page "HISDimension Mapping List";
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Dimension Code" := Rec.GetFilter("Dimension Code");
        Rec."Dimension Value Code" := Rec.GetFilter("Dimension Value Code");
    end;
}
