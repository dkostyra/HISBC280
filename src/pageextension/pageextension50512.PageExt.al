pageextension 50512 HISpageextension50512 extends "CockpitReminderEmployee/TM"
{
    layout
    {
        modify(ProcessingEmployeeNo)
        {
            ApplicationArea = All;
        }
        modify(ProcessingEmployeeName)
        {
            ApplicationArea = All;
        }
        modify(EmployeeDatePriority)
        {
            ApplicationArea = All;
        }
        modify(EmployeeDateType)
        {
            ApplicationArea = All;
        }
        modify(EmployeeDateCheck)
        {
            ApplicationArea = All;
        }
        modify(EmployeeDateYears)
        {
            ApplicationArea = All;
        }
        modify(EmployeeDateComment)
        {
            ApplicationArea = All;
        }
        modify(CockpitToDoNo)
        {
            ApplicationArea = All;
        }
        modify(ShowPastInterval3)
        {
            ApplicationArea = All;
        }
        modify(ShowPastInterval2)
        {
            ApplicationArea = All;
        }
        modify(ShowPastInterval1)
        {
            ApplicationArea = All;
        }
        modify(Today)
        {
            ApplicationArea = All;
        }
        modify(ShowFutureInterval1)
        {
            ApplicationArea = All;
        }
        modify(ShowFutureInterval2)
        {
            ApplicationArea = All;
        }
        modify(ShowFutureInterval3)
        {
            ApplicationArea = All;
        }
        modify(Recipient1EmployeeNo)
        {
            Visible = false;
        }
        modify(Recipient1EmployeeName)
        {
            Visible = false;
        }
        modify(Recipient2EmployeeNo)
        {
            Visible = false;
        }
        modify(Recipient2EmployeeName)
        {
            Visible = false;
        }
        modify(RecipientAutoCreateMessage)
        {
            Visible = false;
        }
    }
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
        GuApplServices.TMUserAccessCheck('P5056741');

        GrSetupTM.Get('1');

        #5..26
        RecDeleteSetKeys;
        ReadCockControl;
        RecProcessing;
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
        #2..29
        */
        //end;


        //Unsupported feature: Code Modification on "RecDeleteSetKeys(PROCEDURE 1113500001)".

        //procedure RecDeleteSetKeys();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        Rec.Reset;
        Rec.SetRange(Rec."Employee No.",GcEmplNo);
        if Rec.Find('-') then begin
          repeat
            Rec.DeleteAll;
          until Rec.Next = 0;
        end;
        case GoRemSortingEmplProperty of
          GoRemSortingEmplProperty::"Type/No/Prio/Date":
        #10..129
        FilterGroup(4);
        Rec.SetRange(Rec."Employee No.",GcEmplNo);
        FilterGroup(0);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..3
          Rec.DeleteAll;
        #7..132
        */
        //end;


        //Unsupported feature: Code Modification on "ReadCockControl(PROCEDURE 1113500003)".

        //procedure ReadCockControl();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GbToDo := false;
        GvCockControl.Reset;
        if GvCockControl.Find('-') then begin
          repeat
            GvCockControl.DeleteAll;
          until GvCockControl.Next = 0;
        end;
        GrUserCockLine.Reset;
        GrUserCockLine.SetRange(GrUserCockLine."User No.",UpperCase(UserId));
        #10..42
        if not GbRECockpitToDoNo then begin
          GbToDo := false;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..3
          GvCockControl.DeleteAll;
        #7..45
        */
        //end;


        //Unsupported feature: Code Modification on "EvaluateDate(PROCEDURE 1113500007)".

        //procedure EvaluateDate();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if PdDate = GdToday then begin
          GtShowToday := '||||||||||';
          GdCheckDate := GdToday;
        end;
        if (GdFrDatePastInt3 <> 0D) and (GdToDatePastInt3 <> 0D) and (GdFrDatePastInt3 <= GdToDatePastInt3) then begin
          LbExit := false;
        #7..80
            CreateRec;
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if GvCockControl.ProcessingToday then begin
          if PdDate = GdToday then begin
            GtShowToday := '||||||||||';
            GdCheckDate := GdToday;
          end;
        #4..83
        */
        //end;


        //Unsupported feature: Code Modification on "CreateRec(PROCEDURE 1113500005)".

        //procedure CreateRec();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        LbFlag := true;
        LtComment := '';
        LcCockpitToDo := '';

        GrCockRemLog.Reset;
        GrCockRemLog.SetRange(GrCockRemLog."User No.",'SYSTEM_COCK_USER');
        GrCockRemLog.SetRange(GrCockRemLog.CockpitPageType,GrCockRemLog.CockpitPageType::Employee);
        GrCockRemLog.SetRange(GrCockRemLog.ProcessingType,GrCockRemLog.ProcessingType::Delete);
        GrCockRemLog.SetRange(GrCockRemLog."Employee No.",GcEmplNo);
        GrCockRemLog.SetRange(GrCockRemLog.ProcessingEmployeeNo,GrEmployee."No.");
        GrCockRemLog.SetRange(GrCockRemLog.Recipient1EmployeeNo,GvCockControl.Recipient1EmployeeNo);
        GrCockRemLog.SetRange(GrCockRemLog.Recipient2EmployeeNo,GvCockControl.Recipient2EmployeeNo);
        GrCockRemLog.SetRange(GrCockRemLog.RecipientAutoCreateMessage,GvCockControl.RecipientAutoCreateMessage);
        GrCockRemLog.SetRange(GrCockRemLog.CockpitToDoNo,GvCockControl.CockpitToDoNo);
        GrCockRemLog.SetRange(GrCockRemLog.EmployeeDateType,GvCockControl.EmployeeDateType);
        GrCockRemLog.SetRange(GrCockRemLog.EmployeeDatePriority,GvCockControl.EmployeeDatePriority);
        GrCockRemLog.SetRange(GrCockRemLog.EmployeeDateCheck,GdCheckDate);
        GrCockRemLog.SetRange(GrCockRemLog.EmployeeDateYears,GiCheckYear);
        if GrCockRemLog.Find('-') then begin
          LbFlag := false;
        end;
        GrCockRemLog.Reset;
        GrCockRemLog.SetRange(GrCockRemLog."User No.",'SYSTEM_COCK_USER');
        GrCockRemLog.SetRange(GrCockRemLog.CockpitPageType,GrCockRemLog.CockpitPageType::Employee);
        GrCockRemLog.SetRange(GrCockRemLog.ProcessingType,GrCockRemLog.ProcessingType::Comment);
        GrCockRemLog.SetRange(GrCockRemLog.ProcessingEmployeeNo,GrEmployee."No.");
        GrCockRemLog.SetRange(GrCockRemLog.Recipient1EmployeeNo,GvCockControl.Recipient1EmployeeNo);
        GrCockRemLog.SetRange(GrCockRemLog.Recipient2EmployeeNo,GvCockControl.Recipient2EmployeeNo);
        GrCockRemLog.SetRange(GrCockRemLog.RecipientAutoCreateMessage,GvCockControl.RecipientAutoCreateMessage);
        GrCockRemLog.SetRange(GrCockRemLog.EmployeeDateType,GvCockControl.EmployeeDateType);
        GrCockRemLog.SetRange(GrCockRemLog.EmployeeDatePriority,GvCockControl.EmployeeDatePriority);
        GrCockRemLog.SetRange(GrCockRemLog.EmployeeDateCheck,GdCheckDate);
        GrCockRemLog.SetRange(GrCockRemLog.EmployeeDateYears,GiCheckYear);
        if GrCockRemLog.Find('-') then begin
          repeat
            if GrCockRemLog.EmployeeDateComment <> '' then begin
              LtComment := GrCockRemLog.EmployeeDateComment;
            end;
          until GrCockRemLog.Next = 0;
        end;
        GrCockRemLog.Reset;
        GrCockRemLog.SetRange(GrCockRemLog."User No.",'SYSTEM_COCK_USER');
        GrCockRemLog.SetRange(GrCockRemLog.CockpitPageType,GrCockRemLog.CockpitPageType::Employee);
        GrCockRemLog.SetRange(GrCockRemLog.ProcessingType,GrCockRemLog.ProcessingType::"Cockpit ToDo");
        GrCockRemLog.SetRange(GrCockRemLog.ProcessingEmployeeNo,GrEmployee."No.");
        GrCockRemLog.SetRange(GrCockRemLog.Recipient1EmployeeNo,GvCockControl.Recipient1EmployeeNo);
        GrCockRemLog.SetRange(GrCockRemLog.Recipient2EmployeeNo,GvCockControl.Recipient2EmployeeNo);
        GrCockRemLog.SetRange(GrCockRemLog.RecipientAutoCreateMessage,GvCockControl.RecipientAutoCreateMessage);
        GrCockRemLog.SetRange(GrCockRemLog.EmployeeDateType,GvCockControl.EmployeeDateType);
        GrCockRemLog.SetRange(GrCockRemLog.EmployeeDatePriority,GvCockControl.EmployeeDatePriority);
        GrCockRemLog.SetRange(GrCockRemLog.EmployeeDateCheck,GdCheckDate);
        GrCockRemLog.SetRange(GrCockRemLog.EmployeeDateYears,GiCheckYear);
        if GrCockRemLog.Find('-') then begin
          repeat
            if GrCockRemLog.CockpitToDoNo <> '' then begin
              LcCockpitToDo := GrCockRemLog.CockpitToDoNo;
            end;
          until GrCockRemLog.Next = 0;
        end;
        GrCockRemLog.Reset;
        GrCockRemLog.SetRange(GrCockRemLog."User No.",UpperCase(UserId));
        GrCockRemLog.SetRange(GrCockRemLog.CockpitPageType,GrCockRemLog.CockpitPageType::Employee);
        GrCockRemLog.SetRange(GrCockRemLog.ProcessingType,GrCockRemLog.ProcessingType::Delete);
        GrCockRemLog.SetRange(GrCockRemLog."Employee No.",GcEmplNo);
        GrCockRemLog.SetRange(GrCockRemLog.ProcessingEmployeeNo,GrEmployee."No.");
        GrCockRemLog.SetRange(GrCockRemLog.Recipient1EmployeeNo,GvCockControl.Recipient1EmployeeNo);
        GrCockRemLog.SetRange(GrCockRemLog.Recipient2EmployeeNo,GvCockControl.Recipient2EmployeeNo);
        GrCockRemLog.SetRange(GrCockRemLog.RecipientAutoCreateMessage,GvCockControl.RecipientAutoCreateMessage);
        GrCockRemLog.SetRange(GrCockRemLog.CockpitToDoNo,GvCockControl.CockpitToDoNo);
        GrCockRemLog.SetRange(GrCockRemLog.EmployeeDateType,GvCockControl.EmployeeDateType);
        GrCockRemLog.SetRange(GrCockRemLog.EmployeeDatePriority,GvCockControl.EmployeeDatePriority);
        GrCockRemLog.SetRange(GrCockRemLog.EmployeeDateCheck,GdCheckDate);
        GrCockRemLog.SetRange(GrCockRemLog.EmployeeDateYears,GiCheckYear);
        if GrCockRemLog.Find('-') then begin
          LbFlag := false;
        end;

        if LbFlag then begin
          LiLineNumber := 1;
          GrCockRemEmpl.Reset;
          GrCockRemEmpl.SetRange(GrCockRemEmpl."Employee No.",GcEmplNo);
          if GrCockRemEmpl.Find('+') then begin
            LiLineNumber := GrCockRemEmpl."Line No." + 1;
          end;
          Rec.Init;
          Rec."Employee No." := GcEmplNo;
          Rec."Line No." := LiLineNumber;
          Rec.Insert;
          Rec.ProcessingEmployeeNo := GrEmployee."No.";
          Rec.EmployeeDateType := GvCockControl.EmployeeDateType;
          Rec.EmployeeDatePriority := GvCockControl.EmployeeDatePriority;
          Rec.EmployeeDateCheck := GdCheckDate;
          Rec.EmployeeDateYears := GiCheckYear;
          Rec.EmployeeDateComment := LtComment;
          Rec.Recipient1EmployeeNo := GvCockControl.Recipient1EmployeeNo;
          Rec.Recipient2EmployeeNo := GvCockControl.Recipient2EmployeeNo;
          if LcCockpitToDo <> '' then begin
            Rec.CockpitToDoNo := LcCockpitToDo;
          end else begin
            Rec.CockpitToDoNo := GvCockControl.CockpitToDoNo;
          end;
          if (Rec.ProcessingEmployeeNo <> '') and (Rec.CockpitToDoNo <> '') then begin
            GrEmplToDo.Reset;
            GrEmplToDo.SetRange(GrEmplToDo."Employee No.",Rec.ProcessingEmployeeNo);
            GrEmplToDo.SetRange(GrEmplToDo.ProcessingType,GrEmplToDo.ProcessingType::"Role Center");
            GrEmplToDo.SetRange(GrEmplToDo.CockpitToDoNo,Rec.CockpitToDoNo);
            GrEmplToDo.SetRange(GrEmplToDo.RCEmployeeDateType,Rec.EmployeeDateType);
            GrEmplToDo.SetRange(GrEmplToDo.RCEmployeeDatePriority,Rec.EmployeeDatePriority);
            GrEmplToDo.SetRange(GrEmplToDo.RCEmployeeDateCheck,Rec.EmployeeDateCheck);
            GrEmplToDo.SetRange(GrEmplToDo.RCEmployeeDateYears,Rec.EmployeeDateYears);
            if not GrEmplToDo.Find('-') then begin
              GrCockToDoLine.Reset;
              GrCockToDoLine.SetRange(GrCockToDoLine.CockpitToDoNo,Rec.CockpitToDoNo);
              if GrCockToDoLine.Find('-') then begin
                repeat
                  LiLineNumber := 1;
                  GrEmplToDo.Reset;
                  GrEmplToDo.SetRange(GrEmplToDo."Employee No.",Rec.ProcessingEmployeeNo);
                  if GrEmplToDo.Find('+') then begin
                    LiLineNumber := GrEmplToDo."Line No." + 1;
                  end;
                  GrEmplToDo.Reset;
                  GrEmplToDo.Init;
                  GrEmplToDo."Employee No." := Rec.ProcessingEmployeeNo;
                  GrEmplToDo."Line No." := LiLineNumber;
                  GrEmplToDo.Insert;
                  GrEmplToDo.ProcessingType := GrEmplToDo.ProcessingType::"Role Center";
                  GrEmplToDo.CockpitToDoNo := GrCockToDoLine.CockpitToDoNo;
                  GrEmplToDo.RCCockpitToDoLineNo := GrCockToDoLine.LineNo;
                  GrEmplToDo.RCCockpitToDoLineDescription := GrCockToDoLine.Description;
                  GrEmplToDo.RCCockpitToDoLineDescription2 := GrCockToDoLine.Description2;
                  GrEmplToDo.RCEmployeeDateType := Rec.EmployeeDateType;
                  GrEmplToDo.RCEmployeeDatePriority := Rec.EmployeeDatePriority;
                  GrEmplToDo.RCEmployeeDateCheck := Rec.EmployeeDateCheck;
                  GrEmplToDo.RCEmployeeDateYears := Rec.EmployeeDateYears;
                  GrEmplToDo.RCEmployeeDateComment := Rec.EmployeeDateComment;
                  GrEmplToDo.Modify(true);
                until GrCockToDoLine.Next = 0;
              end;
            end;
          end;
          Rec.ShowToday := GtShowToday;
          Rec.ShowPastInterval3 := GtShowPastInterval3;
          Rec.ShowPastInterval2 := GtShowPastInterval2;
          Rec.ShowPastInterval1 := GtShowPastInterval1;
          Rec.ShowFutureInterval1 := GtShowFutureInterval1;
          Rec.ShowFutureInterval2 := GtShowFutureInterval2;
          Rec.ShowFutureInterval3 := GtShowFutureInterval3;
          Rec.RecipientAutoCreateMessage := GvCockControl.RecipientAutoCreateMessage;
          Rec.Modify;

          if GvCockControl.RecipientAutoCreateMessage then begin
            if GvCockControl.Recipient1EmployeeNo <> '' then begin
              CreateMessage(GvCockControl.Recipient1EmployeeNo);
            end;
            if GvCockControl.Recipient2EmployeeNo <> '' then begin
              CreateMessage(GvCockControl.Recipient2EmployeeNo);
            end;
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..10
        #14..26
        #30..45
        #49..65
        #69..81
          if GrCockRemEmpl.FindLast then begin
        #83..94
        #97..118
                  if GrEmplToDo.FindLast then begin
        #120..148
          Rec.Modify;
        end;
        */
        //end;
}

