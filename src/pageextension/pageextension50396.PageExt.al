pageextension 50396 HISpageextension50396 extends "Break Object List/T"
{

    //Unsupported feature: Property Modification (ModifyAllowed) on ""Break Object List/T"(Page 5056343)".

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
        modify("Break Begin Clocking")
        {
            ApplicationArea = All;
        }
        modify("Break Begin Reference")
        {
            ApplicationArea = All;
        }
        modify("Break End Clocking")
        {
            ApplicationArea = All;
        }
        modify("Break End Reference")
        {
            ApplicationArea = All;
        }
        modify("Break Hours")
        {
            ApplicationArea = All;
        }
        modify("Break Minutes")
        {
            ApplicationArea = All;
        }
        modify("Present from (Minutes) 1")
        {
            ApplicationArea = All;
        }
        modify("Present to (Minutes) 1")
        {
            ApplicationArea = All;
        }
        modify("Break Target Value (Minutes)1")
        {
            ApplicationArea = All;
        }
        modify("Present from (Minutes) 2")
        {
            ApplicationArea = All;
        }
        modify("Present to (Minutes) 2")
        {
            ApplicationArea = All;
        }
        modify("Break Target Value (Minutes)2")
        {
            ApplicationArea = All;
        }
        modify("Present from (Minutes) 3")
        {
            ApplicationArea = All;
        }
        modify("Present to (Minutes) 3")
        {
            ApplicationArea = All;
        }
        modify("Break Target Value (Minutes)3")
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


    //Unsupported feature: Property Modification (Subtype) on "GrUserLine(Variable 1113500000)".

    //var
    //>>>> ORIGINAL VALUE:
    //GrUserLine : "User Line/T";
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GrUserLine : "User Line Vol.1/T";
    //Variable type has not been exported.

    var
        GrBreakObj: Record "Break Object/T";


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

