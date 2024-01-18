pageextension 50398 HISpageextension50398 extends "Time Grid List/T"
{

    //Unsupported feature: Property Modification (ModifyAllowed) on ""Time Grid List/T"(Page 5056345)".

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
        modify("Dynamic Status")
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
        GrTimeGrid: Record "Time Grid/T";


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GcGridNo <> '' then begin
          Rec.Reset;
          Rec.SetRange(Rec."No.",GcGridNo);
          if Rec.Find('-') then;
          Reset;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..6

        Rec.SetRange(Rec.Hide,false);
        */
        //end;
}

