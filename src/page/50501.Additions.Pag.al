#pragma implicitwith disable
page 50501 HISAdditions
{
    ApplicationArea = All;
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-29  stw     54           created

    Caption = 'Additions';
    PageType = List;
    SourceTable = HISAddition;

    layout
    {
        area(Content)
        {
            repeater(Control50001)
            {
                ShowCaption = false;
                field("Code"; Rec.Code) { }
                field(Description; Rec.Description) { }
                field(Level; Rec.Level) { }
            }
        }
        area(FactBoxes)
        {
            systempart(Control50006; Links)
            {
            }
            systempart(Control50007; Notes)
            {
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action(Rates)
            {
                Caption = 'Rates';
                Image = SetupLines;
                Promoted = true;
                PromotedIsBig = true;
                RunObject = page "HISAddition Rates";
                RunPageLink = "Addition Code" = field(Code);
                RunPageView = sorting("Addition Code", "Gen. Product Posting Group", "Starting Date");
            }
        }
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
