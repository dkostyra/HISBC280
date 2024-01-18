pageextension 50471 HISpageextension50471 extends "Create Absences Appl. List/T"
{
    layout
    {
        modify("Status Appl. Management")
        {
            ApplicationArea = All;
        }
        modify("Employee No.")
        {
            ApplicationArea = All;
        }
        modify(Name)
        {
            ApplicationArea = All;
        }
        modify("From Date")
        {
            ApplicationArea = All;
        }
        modify("To Date")
        {
            ApplicationArea = All;
        }
        modify("TA No. Absent Day 1")
        {
            ApplicationArea = All;
        }
        modify("TA Descr. Absent Day 1")
        {
            ApplicationArea = All;
        }
        modify("TA No. Absent Day 2")
        {
            ApplicationArea = All;
        }
        modify("TA Descr. Absent Day 2")
        {
            ApplicationArea = All;
        }
        modify("TA No. Workflow")
        {
            ApplicationArea = All;
        }
        modify("TA Desc. Workflow")
        {
            ApplicationArea = All;
        }
        modify("TA Value Workflow")
        {
            ApplicationArea = All;
        }
        modify(Comment)
        {
            ApplicationArea = All;
        }
        modify("Entry Date")
        {
            ApplicationArea = All;
        }
        modify("Entry Time")
        {
            ApplicationArea = All;
        }
        modify("Created by User No.")
        {
            ApplicationArea = All;
        }
        modify(MyMatrix)
        {
            ApplicationArea = All;
        }

        //Unsupported feature: Property Deletion (SubPageLink) on "MyMatrix(Control 1000000001)".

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

        //Unsupported feature: Code Modification on ""<Action1113500005>"(Action 1113500005).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if Confirm(TgText001,false) then begin
          LbFlag := false;
          if "Status Appl. Management" = "Status Appl. Management"::Open then begin
        #4..63
                  until GrEmplFieldLine.Next = 0;
                end;
              end else begin
                GuSoftTermServices.AntragStornieren("Employee No.","Process No.",GbError,GtError);

                if GtError <> '' then begin
                  if GbError then begin
        #71..84
            Message(TgText007);
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..66
                GuSoftTermServices.VacApplicationCancel("Employee No.","Process No.",GbError,GtError);
        #68..87
        */
        //end;
    }


    //Unsupported feature: Property Modification (Subtype) on "GrUserLine(Variable 1000000005)".

    //var
    //>>>> ORIGINAL VALUE:
    //GrUserLine : "User Line/T";
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GrUserLine : "User Line Vol.1/T";
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Id) on "GfApplMake(Variable 1113500004)".

    //var
    //>>>> ORIGINAL VALUE:
    //GfApplMake : 1113500004;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GfApplMake : 1000000013;
    //Variable type has not been exported.

    var
        TgError999: Label 'Modifying not allowed for this user';

    var
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;


        //Unsupported feature: Code Modification on "OnAfterGetCurrRecord".

        //trigger OnAfterGetCurrRecord()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if "From Date" = 20010101D then begin
          CurrPage.MyMatrix.PAGE.SetDateFilter(GrSetup."GE/Begin of Current Period");
        end else begin
          CurrPage.MyMatrix.PAGE.SetDateFilter("From Date");
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if "From Date" = 20010101D then begin
          CurrPage.MyMatrix.PAGE.SetDateFilter("Division No.",GrSetup."GE/Begin of Current Period");
        end else begin
          CurrPage.MyMatrix.PAGE.SetDateFilter("Division No.","From Date");
        end;
        */
        //end;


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
        GrSetup.Get('1');
        GrSetup2.Get('1');

        #4..42
              LiProcNr := 1;
              GrATAppl.Reset;
              GrATAppl.SetCurrentKey(GrATAppl."Process No.");
              if GrATAppl.Find('+') then begin
                LiProcNr := GrATAppl."Process No." + 1;
              end;
              LiLineNo := 10000;
              GrATAppl.Reset;
              GrATAppl.SetRange(GrATAppl."Employee No.",GrEmployee."No.");
              GrATAppl.SetRange(GrATAppl."From Date",20010101D);
              GrATAppl.SetRange(GrATAppl."To Date",20010101D);
              if GrATAppl.Find('+') then begin
                LiLineNo := GrATAppl."Line No." + 10000;
              end;
              GrATAppl.Init;
        #58..91

        GbMatrixVisible := not GrSetup2."GE/AT-Workflow wo. Matrix";

        SetRange("Status Appl. Management",1);
        if not Find('-') then begin
          SetFilter("Status Appl. Management",'%1|%2',1,5);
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

        #1..45
              if GrATAppl.FindLast then begin
        #47..53
              if GrATAppl.FindLast then begin
        #55..94
        GrUserLine.Reset;
        GrUserLine.SetRange(GrUserLine."User No.",UpperCase(UserId));
        if not GrUserLine.Find('-') then begin
          if GrSetup2."GE/TV-Access only for TV-User" then begin
            GbMatrixVisible := false;
          end;
        end;

        #95..98
        */
        //end;
}

