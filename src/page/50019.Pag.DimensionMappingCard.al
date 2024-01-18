page 50019 "HISDimension Mapping Card"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2020-03-19  stw     1085         Import Customer Changes 001/002, Add Captions, Editable No

    Caption = 'Dimensionsmapping Karte';
    PageType = Card;
    SourceTable = "Dimension Mapping";
    SourceTableView = SORTING ("Dimension Code", "Dimension Value Code")
                      ORDER(Ascending);

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                field(Number; Number)
                {
                    Caption = 'Kennung';
                }
                field(Description; Description)
                {
                }
                field("Dimension Code"; "Dimension Code")
                {
                }
                field("Dimension Value Code"; "Dimension Value Code")
                {
                }
                field("Dimension Value Name"; "Dimension Value Name")
                {
                    Editable = false;
                }
            }
            group(Zuordnung)
            {
                field("Job No."; "Job No.")
                {
                }
                field("Job Description"; "Job Description")
                {
                    Editable = false;
                }
                field("Job Cost Center"; "Job Cost Center")
                {
                    Editable = false;
                }
                field("Responsible Type"; "Responsible Type")
                {
                }
                field("Responsible Code"; "Responsible Code")
                {
                }
                field("Responsible Name"; "Responsible Name")
                {
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(creation)
        {
            action(List)
            {
                Caption = 'Übersicht';
                RunObject = Page "Dimension Mapping List";
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        "Dimension Code" := GetFilter("Dimension Code");
        "Dimension Value Code" := GetFilter("Dimension Value Code");
    end;
}

