#pragma implicitwith disable
page 50502 "HISAddition Rates"
{
    ApplicationArea = All;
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
    SourceTable = "HISAddition Rate";
    SourceTableView = where("Job No." = filter(''));

    layout
    {
        area(Content)
        {
            repeater(Control50001)
            {
                ShowCaption = false;
                field("Responsibility Center"; Rec."Responsibility Center") { }
                field("Addition Code"; Rec."Addition Code") { }
                field("Gen. Product Posting Group"; Rec."Gen. Product Posting Group") { }
                field("Starting Date"; Rec."Starting Date") { }
                field("Ending Date"; Rec."Ending Date") { }
                field("Addition %"; Rec."Addition %") { }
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
}

#pragma implicitwith restore
