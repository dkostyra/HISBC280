pageextension 50392 HISpageextension50392 extends "Day Object List/T"
{

    //Unsupported feature: Property Modification (ModifyAllowed) on ""Day Object List/T"(Page 5056339)".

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
        modify(Symbol)
        {
            ApplicationArea = All;
        }
        modify("Target Object No. 1")
        {
            ApplicationArea = All;
        }
        modify("Target Object No. 2")
        {
            ApplicationArea = All;
        }
        modify("Break Object No. 1")
        {
            ApplicationArea = All;
        }
        modify("Break Object No. 2")
        {
            ApplicationArea = All;
        }
        modify("Break Object No. 3")
        {
            ApplicationArea = All;
        }
        modify("Break Object No. 4")
        {
            ApplicationArea = All;
        }
        modify("Rounding Group No.")
        {
            ApplicationArea = All;
        }
        modify("Supplement Object No.")
        {
            ApplicationArea = All;
        }
        modify("Special Object No.")
        {
            ApplicationArea = All;
        }
        modify("Target Obj. No. Bus. College")
        {
            ApplicationArea = All;
        }
        modify("Color Duty Scheduling")
        {
            ApplicationArea = All;
        }
        modify("Color Value Duty Scheduling")
        {
            ApplicationArea = All;
        }
        addafter(Symbol)
        {
            field(HISHide; Hide)
            {
                ApplicationArea = All;
                Caption = 'Hide';
            }
        }
        addafter("Target Obj. No. Bus. College")
        {
            field("HISKey Reference No."; "Key Reference No.")
            {
                ApplicationArea = All;
                Caption = 'Key Reference No.';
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
        GrDayObj: Record "Day Object/T";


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

