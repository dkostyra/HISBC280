pageextension 50462 HISpageextension50462 extends "User List/T"
{

    //Unsupported feature: Property Modification (Name) on ""User List/T"(Page 5056506)".

    Caption = 'User List Vol.1';

    //Unsupported feature: Property Modification (SourceTable) on ""User List/T"(Page 5056506)".


    //Unsupported feature: Property Modification (CardPageID) on ""User List/T"(Page 5056506)".


    //Unsupported feature: Property Insertion (ApplicationArea) on ""User List/T"(Page 5056506)".


    //Unsupported feature: Property Insertion (UsageCategory) on ""User List/T"(Page 5056506)".

    layout
    {
        modify("User No.")
        {
            ApplicationArea = All;
        }
        modify("Line No.")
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
        addafter("Line No.")
        {
            field("HISDefined as Template"; "Defined as Template")
            {
                ApplicationArea = All;
                Caption = 'Defined as Template';
            }
            field("HISTransfer from Template"; "Transfer from Template")
            {
                ApplicationArea = All;
                Caption = 'Transfer from Template';
            }
            field("HISTransfer from Permission Role"; "Transfer from Permission Role")
            {
                ApplicationArea = All;
                Caption = 'Transfer from Permission Role';
            }
        }
    }
    actions
    {
        modify("<Action1113500161>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
    }

    var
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
        GuStdServices.TvUserAccessCheck('F5056261');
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

        Rec.SetCurrentKey(Rec."Defined as Template",Rec."User No.");
        */
        //end;
}

