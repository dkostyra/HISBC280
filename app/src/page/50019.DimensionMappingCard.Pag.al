page 50019 "HISDimension Mapping Card"
{
    ApplicationArea = All;
    UsageCategory = Administration;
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
                    Caption = 'Dimension Value Name';
                    Editable = false;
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
                    Caption = 'Job Description';
                    Editable = false;
                }
                field("Job Cost Center"; Rec."Job Cost Center")
                {
                    Caption = 'Job COst Center';
                    Editable = false;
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
                    Caption = 'Responible Name';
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
                Image = MapSetup;
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
#pragma warning disable AA0139
        Rec."Dimension Code" := Rec.GetFilter("Dimension Code");
        Rec."Dimension Value Code" := Rec.GetFilter("Dimension Value Code");
#pragma warning restore AA0139
    end;
}
