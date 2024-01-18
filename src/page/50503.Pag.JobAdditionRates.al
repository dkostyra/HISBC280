page 50503 "HISJob Addition Rates"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-29  stw     112          created
    //                         156          Add Resp. Center

    Caption = 'Job Addition Rates';
    PageType = List;
    SourceTable = "Addition Rate";
    SourceTableView = WHERE ("Job No." = FILTER (<> ''));

    layout
    {
        area(content)
        {
            repeater(Control50001)
            {
                ShowCaption = false;
                field("Job No."; "Job No.")
                {
                    Editable = false;
                }
                field("Responsibility Center"; "Responsibility Center")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Addition Code"; "Addition Code")
                {
                }
                field("Gen. Product Posting Group"; "Gen. Product Posting Group")
                {
                }
                field("Starting Date"; "Starting Date")
                {
                }
                field("Ending Date"; "Ending Date")
                {
                }
                field("Addition %"; "Addition %")
                {
                }
                field("Default Addition %"; "Default Addition %")
                {
                }
            }
        }
        area(factboxes)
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
        area(processing)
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
                    AdditionMgt.InsertJobSpecificRates("Job No.");
                end;
            }
            action("Update Additions")
            {
                Caption = 'Update Additions';
                Image = ExecuteBatch;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Report "Update Addition";
            }
        }
    }

    trigger OnOpenPage()
    var
        JobNoCodeLoc: Text;
    begin
        JobNoCodeLoc := GetFilter("Job No.");
        FilterGroup(2);
        SetFilter("Job No.", JobNoCodeLoc);
        FilterGroup(0);
    end;

    var
        AdditionMgt: Codeunit "Addition Mgt.";
}

