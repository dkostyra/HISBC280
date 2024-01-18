page 50502 "HISAddition Rates"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-29  stw     54           created
    //                         112          Add Job No.
    //                         156          Replace Job No. by Responsibility Center (Job No. is filtered..)

    Caption = 'Addition Rates';
    PageType = List;
    SourceTable = "Addition Rate";
    SourceTableView = WHERE ("Job No." = FILTER (''));

    layout
    {
        area(content)
        {
            repeater(Control50001)
            {
                ShowCaption = false;
                field("Responsibility Center"; "Responsibility Center")
                {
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
}

