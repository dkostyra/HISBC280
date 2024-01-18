pageextension 50601 HISpageextension50601 extends "Approve TC Appl. List/T"
{

    //Unsupported feature: Property Modification (ModifyAllowed) on ""Approve TC Appl. List/T"(Page 5056830)".

    layout
    {
        modify("W/Status Appl. Management")
        {
            ApplicationArea = All;
        }
        modify("W/Employee No.")
        {
            ApplicationArea = All;
        }
        modify("W/Name")
        {
            ApplicationArea = All;
        }
        modify("W/From Date")
        {
            ApplicationArea = All;
        }
        modify("W/Clocking Type")
        {
            ApplicationArea = All;
        }
        modify("W/Clocking Function")
        {
            ApplicationArea = All;
        }
        modify("W/Old Clocking")
        {
            ApplicationArea = All;
        }
        modify("W/Old Clocking Ref.")
        {
            ApplicationArea = All;
        }
        modify("W/New Clocking")
        {
            ApplicationArea = All;
        }
        modify("W/New Clocking Ref.")
        {
            ApplicationArea = All;
        }
        modify("W/Comment")
        {
            ApplicationArea = All;
        }
        modify("W/Entry Date")
        {
            ApplicationArea = All;
        }
        modify("W/Entry Time")
        {
            ApplicationArea = All;
        }
        modify("W/Entered by User No.")
        {
            ApplicationArea = All;
        }
    }
    actions
    {
        modify(Details)
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action1113500005>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("Approve with remark")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action1113500007>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action1113500008>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("Open Applications")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("Approved Applications")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action1113500019>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("Canceled Applications")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
    }

    //Unsupported feature: Property Modification (Subtype) on "GrUserLine(Variable 1000000004)".

    //var
    //>>>> ORIGINAL VALUE:
    //GrUserLine : "User Line/T";
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GrUserLine : "User Line Vol.1/T";
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Id) on "GfTCApplApprove(Variable 1113500004)".

    //var
    //>>>> ORIGINAL VALUE:
    //GfTCApplApprove : 1113500004;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GfTCApplApprove : 1000000014;
    //Variable type has not been exported.

    var
        TgError999: Label 'Modifying not allowed for this user';

    var
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;


        //Unsupported feature: Code Insertion on "OnDeleteRecord".

        //trigger OnDeleteRecord(): Boolean
        //begin
        /*
        if GoPermissionType = GoPermissionType::read then begin
          Error(TgError999);
        end;
        */
        //end;


        //Unsupported feature: Code Modification on "OnModifyRecord".

        //trigger OnModifyRecord(): Boolean
        //>>>> ORIGINAL CODE:
        //begin
        /*
        */
        //end;
        //>>>> MODIFIED CODE:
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
        GrSetup.Get('1');

        if GcDefEmplNo <> '' then begin
        #4..39
        FilterGroup(0);

        SetRange("W/Status Appl. Management",1);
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

        #1..42
        */
        //end;


        //Unsupported feature: Code Modification on "WorkFlowLineNew(PROCEDURE 5)".

        //procedure WorkFlowLineNew();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GoLicenseType = GoLicenseType::"Full User" then begin
          if not Rec.IsEmpty then begin
            LiLineNo := 10000;
            GrEmplFieldLine1.Reset;
            GrEmplFieldLine1.SetRange(GrEmplFieldLine1."Employee No.",PcEmplNo);
            GrEmplFieldLine1.SetRange(GrEmplFieldLine1."Empl. Field No.",'TIMECORRECTIONLINE');
            if GrEmplFieldLine1.Find('+') then begin
              LiLineNo := GrEmplFieldLine1."Line No." + 10000;
            end;
            GrEmplFieldLine1.Init;
        #11..96
            end;
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..6
            if GrEmplFieldLine1.FindLast then begin
        #8..99
        */
        //end;


        //Unsupported feature: Code Modification on "ApproveApplication(PROCEDURE 1000000003)".

        //procedure ApproveApplication();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if not Rec.IsEmpty then begin
          if "W/Status Appl. Management" <> "W/Status Appl. Management"::Open then begin
            Error(TgError003);
        #4..57
                  CurrPage.Update;
                  GrEmplFieldLine.ApplicationHasBeenApprovedOrRejected(false);
                end else begin
                  GuSoftTermServices.AntragGenehmigenZK(GrEmplFieldLine."W/Process No.",GrEmployee."No.",GtRemark,true,UpperCase(UserId),GbError,GtError);

                  if GtError <> '' then begin
                    if GbError then begin
        #65..78
            end;
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..60
                  GuSoftTermServices.TCApplicationApprove(GrEmplFieldLine."W/Process No.",GrEmployee."No.",GtRemark,true,UpperCase(UserId),GbError,GtError);
        #62..81
        */
        //end;


        //Unsupported feature: Code Modification on "RejectApplication(PROCEDURE 1000000006)".

        //procedure RejectApplication();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if not Rec.IsEmpty then begin
          if "W/Status Appl. Management" <> "W/Status Appl. Management"::Open then begin
            Error(TgError003);
        #4..57
                  CurrPage.Update;
                  GrEmplFieldLine.ApplicationHasBeenApprovedOrRejected(false);
                end else begin
                  GuSoftTermServices.AntragGenehmigenZK(GrEmplFieldLine."W/Process No.",GrEmployee."No.",GtRemark,false,UpperCase(UserId),GbError,GtError);

                  if GtError <> '' then begin
                    if GbError then begin
        #65..78
            end;
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..60
                  GuSoftTermServices.TCApplicationApprove(GrEmplFieldLine."W/Process No.",GrEmployee."No.",GtRemark,false,UpperCase(UserId),GbError,GtError);
        #62..81
        */
        //end;
}

