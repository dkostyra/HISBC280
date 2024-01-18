pageextension 50590 HISpageextension50590 extends "Break Object List Select/T"
{
    Caption = 'Break Object List';

    //Unsupported feature: Property Insertion (ApplicationArea) on ""Break Object List Select/T"(Page 5056819)".


    //Unsupported feature: Property Insertion (InsertAllowed) on ""Break Object List Select/T"(Page 5056819)".


    //Unsupported feature: Property Insertion (DeleteAllowed) on ""Break Object List Select/T"(Page 5056819)".


    //Unsupported feature: Property Insertion (ModifyAllowed) on ""Break Object List Select/T"(Page 5056819)".


    //Unsupported feature: Property Insertion (UsageCategory) on ""Break Object List Select/T"(Page 5056819)".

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
        GrBreakObj: Record "Break Object/T";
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
        GuStdServices.TvUserAccessCheck('F5056342');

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

