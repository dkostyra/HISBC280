page 50019 "HISDimension Mapping Card"
{
    ApplicationArea = All;
    Caption = 'Dimension Mapping Card';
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
                    Caption = 'Number';
                }
                field(Description; Rec.Description)
                {
                    Caption = 'Description';
                }
                field("Dimension Code"; Rec."Dimension Code")
                {
                    Caption = 'Dimension Code';
                }
                field("Dimension Value Code"; Rec."Dimension Value Code")
                {
                    Caption = 'Dimension Value Code';
                }
                field("Dimension Value Name"; Rec."Dimension Value Name")
                {
                    Editable = false;
                    Caption = 'Dimension Value Name';
                }
            }
            group(Assignment)
            {
                field("Job No."; Rec."Job No.")
                {
                    Caption = 'Job No.';
                }
                field("Job Description"; Rec."Job Description")
                {
                    Editable = false;
                    Caption = 'Job Description';
                }
                field("Job Cost Center"; Rec."Job Cost Center")
                {
                    Editable = false;
                    Caption = 'Job COst Center';
                }
                field("Responsible Type"; Rec."Responsible Type")
                {
                    Caption = 'Responsible Type';
                }
                field("Responsible Code"; Rec."Responsible Code")
                {
                    Caption = 'Responsible Code';
                }
                field("Responsible Name"; Rec."Responsible Name")
                {
                    Editable = false;
                    Caption = 'Responible Name';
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
