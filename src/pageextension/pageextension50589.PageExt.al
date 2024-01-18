pageextension 50589 HISpageextension50589 extends "Day Object List Select/T"
{
    Caption = 'Day Object List';

    //Unsupported feature: Property Insertion (ApplicationArea) on ""Day Object List Select/T"(Page 5056818)".


    //Unsupported feature: Property Insertion (InsertAllowed) on ""Day Object List Select/T"(Page 5056818)".


    //Unsupported feature: Property Insertion (DeleteAllowed) on ""Day Object List Select/T"(Page 5056818)".


    //Unsupported feature: Property Insertion (ModifyAllowed) on ""Day Object List Select/T"(Page 5056818)".


    //Unsupported feature: Property Insertion (UsageCategory) on ""Day Object List Select/T"(Page 5056818)".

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
                    Enabled = GbPermissionEnabled;
                    Image = AddContacts;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                }
                action("<Action1113500108>")
                {
                    ApplicationArea = All;
                    Caption = 'Without Hided';
                    Enabled = GbPermissionEnabled;
                    Image = CancelledEntries;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                }
                action("<Action1113500107>")
                {
                    ApplicationArea = All;
                    Caption = 'Hided reactivate';
                    Enabled = GbPermissionEnabled;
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
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;
        TgError999: Label 'Modifying not allowed for this user';


        //Unsupported feature: Code Insertion on "OnDeleteRecord".

        //trigger OnDeleteRecord(): Boolean
        //begin
        /*
        if GoPermissionType = GoPermissionType::read then begin
          Error(TgError999);
        end;
        */
        //end;


        //Unsupported feature: Code Insertion on "OnModifyRecord".

        //trigger OnModifyRecord(): Boolean
        //begin
        /*
        if GoPermissionType = GoPermissionType::read then begin
          Error(TgError999);
        end;
        */
        //end;


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GuStdServices.TvUserAccessCheck('F5056338');

        FilterGroup(4);
        if UpperCase(UserId) <> '' then begin
        #5..10
          end;
        end;
        FilterGroup(0);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        GuStdServices.TvUserPermissionCheckPage(CurrPage.ObjectId(false),GoPermissionType);
        if GoPermissionType = GoPermissionType::read then begin
          CurrPage.Editable(false);
          GbPermissionEnabled := false;
        end else begin
          GbPermissionEnabled := true;
        end;
        #2..13

        Rec.SetRange(Rec.Hide,false);
        */
        //end;
}

