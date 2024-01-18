pageextension 50404 HISpageextension50404 extends "Rounding Object List/T"
{

    //Unsupported feature: Property Modification (ModifyAllowed) on ""Rounding Object List/T"(Page 5056351)".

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
        modify("Terminal Key")
        {
            ApplicationArea = All;
        }
        modify(Relation)
        {
            ApplicationArea = All;
        }
        modify("Rounding up")
        {
            ApplicationArea = All;
        }
        modify("Tolerance on Rounding up")
        {
            ApplicationArea = All;
        }
        modify("Rounding off")
        {
            ApplicationArea = All;
        }
        modify("Tolerance on Rounding off")
        {
            ApplicationArea = All;
        }
        modify("Begin Rounding Clocking")
        {
            ApplicationArea = All;
        }
        modify("Begin Rounding Reference")
        {
            ApplicationArea = All;
        }
        modify("End Rounding Clocking")
        {
            ApplicationArea = All;
        }
        modify("End Rounding Reference")
        {
            ApplicationArea = All;
        }
        modify("Result Clocking")
        {
            ApplicationArea = All;
        }
        modify("Result Reference")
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
        addafter("Result Reference")
        {
            field("HISProtected at Deactivation"; "Protected at Deactivation")
            {
                ApplicationArea = All;
                Caption = 'Protected at Deactivation';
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


    //Unsupported feature: Property Modification (Subtype) on "GrUserLine(Variable 1113500000)".

    //var
    //>>>> ORIGINAL VALUE:
    //GrUserLine : "User Line/T";
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GrUserLine : "User Line Vol.1/T";
    //Variable type has not been exported.

    var
        GrRoundObj: Record "Rounding Object/T";


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        FilterGroup(4);
        if UpperCase(UserId) <> '' then begin
          GrUserLine.Reset;
        #4..8
          end;
        end;
        FilterGroup(0);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..11

        Rec.SetRange(Rec.Hide,false);
        */
        //end;
}

