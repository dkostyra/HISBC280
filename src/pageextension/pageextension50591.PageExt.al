#pragma implicitwith disable
pageextension 50591 HISpageextension50591 extends TimeGridListSelectTVX
{
    Caption = 'Time Grid List';

    //Unsupported feature: Property Insertion (ApplicationArea) on ""Time Grid List Select/T"(Page 5056820)".


    //Unsupported feature: Property Insertion (InsertAllowed) on ""Time Grid List Select/T"(Page 5056820)".


    //Unsupported feature: Property Insertion (DeleteAllowed) on ""Time Grid List Select/T"(Page 5056820)".


    //Unsupported feature: Property Insertion (ModifyAllowed) on ""Time Grid List Select/T"(Page 5056820)".


    //Unsupported feature: Property Insertion (UsageCategory) on ""Time Grid List Select/T"(Page 5056820)".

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
            field(HISHide; Rec.Hide)
            {
                ApplicationArea = All;
                Caption = 'Hide';
            }
        }
    }

    var
        GrTimeGrid: Record TimeGridTVX;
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
    GuStdServices.TvUserAccessCheck('F5056344');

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
    GuStdServices.TvUserPermissionCheckPage(CurrPage.ObjectId(false),GoPermissionType);
    if GoPermissionType = GoPermissionType::read then begin
      CurrPage.Editable(false);
      GbPermissionEnabled := false;
    end else begin
      GbPermissionEnabled := true;
    end;
    #2..8

    Rec.SetRange(Rec.Hide,false);
    */
    //end;
}

#pragma implicitwith restore

