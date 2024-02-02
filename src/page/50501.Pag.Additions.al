#pragma implicitwith disable
page 50501 HISAdditions
{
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
        area(content)
        {
            repeater(Control50001)
            {
                ShowCaption = false;
                field("Code"; Rec.Code) { }
                field(Description; Rec.Description) { }
                field(Level; Rec.Level) { }
            }
        }
        area(factboxes)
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
        area(navigation)
        {
            action(Rates)
            {
                Caption = 'Rates';
                Image = SetupLines;
                Promoted = true;
                PromotedIsBig = true;
                RunObject = Page "HISAddition Rates";
                RunPageLink = "Addition Code" = FIELD(Code);
                RunPageView = SORTING("Addition Code", "Gen. Product Posting Group", "Starting Date");
            }
        }
        area(processing)
        {
            action("Update Additions")
            {
                Caption = 'Update Additions';
                Image = ExecuteBatch;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Report "HISUpdate Addition";
            }
        }
    }
}

#pragma implicitwith restore

