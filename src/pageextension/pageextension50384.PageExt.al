pageextension 50384 HISpageextension50384 extends "Time Type List/T"
{

    //Unsupported feature: Property Insertion (ApplicationArea) on ""Time Type List/T"(Page 5056331)".


    //Unsupported feature: Property Insertion (InsertAllowed) on ""Time Type List/T"(Page 5056331)".


    //Unsupported feature: Property Insertion (DeleteAllowed) on ""Time Type List/T"(Page 5056331)".


    //Unsupported feature: Property Insertion (UsageCategory) on ""Time Type List/T"(Page 5056331)".

    layout
    {
        modify("No.")
        {
            ApplicationArea = All;
        }
        modify("Record Type")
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
        modify("If Time Account No.")
        {
            ApplicationArea = All;
        }
        modify("Then Pay Type")
        {
            ApplicationArea = All;
        }
        modify("Then TA No.Value Car. Fwd.")
        {
            ApplicationArea = All;
        }
        modify("If Department No.")
        {
            ApplicationArea = All;
        }
        modify("If Order No.")
        {
            ApplicationArea = All;
        }
        modify("If Task No.")
        {
            ApplicationArea = All;
        }
        modify("If Dimension 1")
        {
            ApplicationArea = All;
        }
        modify("If Dimension 2")
        {
            ApplicationArea = All;
        }
        modify("If Dimension 3")
        {
            ApplicationArea = All;
        }
        modify("If Dimension 4")
        {
            ApplicationArea = All;
        }
        addafter("Record Type")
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

    var
        GrTimeType: Record "Time Type/T";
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
        GuStdServices.TvUserAccessCheck('F5056330');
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

        Rec.SetRange(Rec.Hide,false);
        */
        //end;
}

