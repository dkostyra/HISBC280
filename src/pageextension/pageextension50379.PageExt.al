pageextension 50379 HISpageextension50379 extends "CASE-List/T"
{

    //Unsupported feature: Property Modification (Name) on ""CASE-List/T"(Page 5056326)".

    Caption = 'CASE List';

    //Unsupported feature: Property Modification (ModifyAllowed) on ""CASE-List/T"(Page 5056326)".

    layout
    {
        modify("No.")
        {
            ApplicationArea = All;
        }
        modify(Description)
        {
            ApplicationArea = All;
        }
        modify("Description 2")
        {
            ApplicationArea = All;
        }
        modify("Time Processing Inactive")
        {
            ApplicationArea = All;
        }
        modify("Period Evaluation Inactive")
        {
            ApplicationArea = All;
        }
        modify("Back Calculation Inactive")
        {
            ApplicationArea = All;
        }
        modify("Org-Form 1")
        {
            ApplicationArea = All;
        }
        modify("Org-Value from 1")
        {
            ApplicationArea = All;
        }
        modify("Org-Value to 1")
        {
            ApplicationArea = All;
        }
        modify("Org-Group No. 1")
        {
            ApplicationArea = All;
        }
        modify("Org-Form NOT 1")
        {
            ApplicationArea = All;
        }
        modify("Org-Form 2")
        {
            ApplicationArea = All;
        }
        modify("Org-Value from 2")
        {
            ApplicationArea = All;
        }
        modify("Org-Value to 2")
        {
            ApplicationArea = All;
        }
        modify("Org-Group No. 2")
        {
            ApplicationArea = All;
        }
        modify("Org-Form NOT 2")
        {
            ApplicationArea = All;
        }
        modify("All Days")
        {
            ApplicationArea = All;
        }
        modify("Period Evaluation")
        {
            ApplicationArea = All;
        }
        modify(Monday)
        {
            ApplicationArea = All;
        }
        modify(Tuesday)
        {
            ApplicationArea = All;
        }
        modify(Wednesday)
        {
            ApplicationArea = All;
        }
        modify(Thursday)
        {
            ApplicationArea = All;
        }
        modify(Friday)
        {
            ApplicationArea = All;
        }
        modify(Saturday)
        {
            ApplicationArea = All;
        }
        modify(Sunday)
        {
            ApplicationArea = All;
        }
        modify("TA Group No. Pub. Holiday")
        {
            ApplicationArea = All;
        }
        modify("TA Group No. Pub. Holiday NOT")
        {
            ApplicationArea = All;
        }
        modify("TA Group No. Special Day NOT")
        {
            ApplicationArea = All;
        }
        modify("TA Group No. Special Day")
        {
            ApplicationArea = All;
        }
        addafter("Description 2")
        {
            field(HISHide; Hide)
            {
                ApplicationArea = All;
                Caption = 'Hide';
            }
        }
    }
    actions
    {

        addfirst(processing)
        {
            group("<Action9>")
            {
                Caption = 'F&unctions';
                action("<Action1113500106>")
                {
                    ApplicationArea = All;
                    Caption = 'With Hided';
                    Image = AddContacts;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                }
                action("<Action1113500108>")
                {
                    ApplicationArea = All;
                    Caption = 'Without Hided';
                    Image = CancelledEntries;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                }
                action("<Action1113500107>")
                {
                    ApplicationArea = All;
                    Caption = 'Hided reactivate';
                    Image = DefaultFault;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                }
            }
        }
    }

    var
        GrCASE: Record "CASE/T";


        //Unsupported feature: Code Insertion on "OnOpenPage".

        //trigger OnOpenPage()
        //begin
        /*
        Rec.SetRange(Rec.Hide,false);
        */
        //end;
}

