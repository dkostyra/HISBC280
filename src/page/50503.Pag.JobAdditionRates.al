#pragma implicitwith disable
page 50503 "HISJob Addition Rates"
{
    ApplicationArea = All;
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-29  stw     112          created
    //                         156          Add Resp. Center

    Caption = 'Job Addition Rates';
    PageType = List;
    SourceTable = "HISAddition Rate";
    SourceTableView = where("Job No." = filter(<> ''));

    layout
    {
        area(Content)
        {
            repeater(Control50001)
            {
                ShowCaption = false;
                field("Job No."; Rec."Job No.")
                {
                    Editable = false;
                }
                field("Responsibility Center"; Rec."Responsibility Center")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Addition Code"; Rec."Addition Code") { }
                field("Gen. Product Posting Group"; Rec."Gen. Product Posting Group") { }
                field("Starting Date"; Rec."Starting Date") { }
                field("Ending Date"; Rec."Ending Date") { }
                field("Addition %"; Rec."Addition %") { }
                field("Default Addition %"; Rec."Default Addition %") { }
            }
        }
        area(FactBoxes)
        {
            systempart(Control50008; Links)
            {
            }
            systempart(Control50009; Notes)
            {
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(CreateJobSpecLines)
            {
                Caption = 'Create Job Specific Additions';
                Image = SuggestLines;
                Promoted = true;
                PromotedCategory = New;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    AdditionMgt.InsertJobSpecificRates(Rec."Job No.");
                end;
            }
            action("Update Additions")
            {
                Caption = 'Update Additions';
                Image = ExecuteBatch;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = report "HISUpdate Addition";
            }
        }
    }

    trigger OnOpenPage()
    var
        JobNoCodeLoc: Text;
    begin
        JobNoCodeLoc := Rec.GetFilter("Job No.");
        Rec.FilterGroup(2);
        Rec.SetFilter("Job No.", JobNoCodeLoc);
        Rec.FilterGroup(0);
    end;

    var
        AdditionMgt: Codeunit "HISAddition Mgt.";
}

#pragma implicitwith restore
