pageextension 50354 HISpageextension50354 extends "Employee List Info 2/T"
{

    //Unsupported feature: Property Modification (ModifyAllowed) on ""Employee List Info 2/T"(Page 5056291)".

    layout
    {
        modify(GID1)
        {
            ApplicationArea = All;
        }
        modify(GID2)
        {
            ApplicationArea = All;
        }
        modify(GID3)
        {
            ApplicationArea = All;
        }
        modify(GIDPLANCONT)
        {
            ApplicationArea = All;
        }
        modify(GID4)
        {
            ApplicationArea = All;
        }
        modify(GID5)
        {
            ApplicationArea = All;
        }
        modify(GID6)
        {
            ApplicationArea = All;
        }
        modify(GID7)
        {
            ApplicationArea = All;
        }
        modify(GID8)
        {
            ApplicationArea = All;
        }
        modify(GID9)
        {
            ApplicationArea = All;
        }
        modify(GID10)
        {
            ApplicationArea = All;
        }
        modify(GID11)
        {
            ApplicationArea = All;
        }
        modify(GID12)
        {
            ApplicationArea = All;
        }
        modify(GID13)
        {
            ApplicationArea = All;
        }
        modify(GID14)
        {
            ApplicationArea = All;
        }
        modify(GID15)
        {
            ApplicationArea = All;
        }
        modify(GID16)
        {
            ApplicationArea = All;
        }
        modify(GID17)
        {
            ApplicationArea = All;
        }
        modify(GID18)
        {
            ApplicationArea = All;
        }
        modify(GID19)
        {
            ApplicationArea = All;
        }
        modify(GID20)
        {
            ApplicationArea = All;
        }
        modify(GID21)
        {
            ApplicationArea = All;
        }
        modify(GID22)
        {
            ApplicationArea = All;
        }
        modify(GID23)
        {
            ApplicationArea = All;
        }
        modify(GID37)
        {
            ApplicationArea = All;
        }
        modify(GID38)
        {
            ApplicationArea = All;
        }
        modify(GID24)
        {
            ApplicationArea = All;
        }
        modify(GID25)
        {
            ApplicationArea = All;
        }
        modify(GID26)
        {
            Caption = 'Std. Vac. Entitlem. Days';
            ApplicationArea = All;
        }
        modify(GID27)
        {
            ApplicationArea = All;
        }
        modify(GID28)
        {
            ApplicationArea = All;
        }
        modify(GID29)
        {
            ApplicationArea = All;
        }
        modify(GID30)
        {
            ApplicationArea = All;
        }
        modify(GID31)
        {
            ApplicationArea = All;
        }
        modify(GID32)
        {
            ApplicationArea = All;
        }
        modify(GID33)
        {
            ApplicationArea = All;
        }
        modify(GID34)
        {
            ApplicationArea = All;
        }
        modify(GID35)
        {
            ApplicationArea = All;
        }
        modify(GID36)
        {
            ApplicationArea = All;
        }
    }

    //Unsupported feature: Property Modification (Subtype) on "GrUserLine(Variable 1113500001)".

    //var
    //>>>> ORIGINAL VALUE:
    //GrUserLine : "User Line/T";
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GrUserLine : "User Line Vol.1/T";
    //Variable type has not been exported.

    var
        GuStdServices: Codeunit "StandardServices/T";

    var
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;

    var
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
        FilterGroup(2);
        SetRange(Number,1,GiCount);

        #4..87
          GID37Visible := true;
          GID38Visible := true;
        end;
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

        #1..90
        */
        //end;
}

