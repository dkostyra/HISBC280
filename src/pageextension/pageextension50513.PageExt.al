pageextension 50513 HISpageextension50513 extends "CockpitReminderProperty/TM"
{
    layout
    {
        modify(PropertyType)
        {
            ApplicationArea = All;
        }
        modify(PropertySubType)
        {
            ApplicationArea = All;
        }
        modify(PropertyPriority)
        {
            ApplicationArea = All;
        }
        modify(PropertyNo)
        {
            ApplicationArea = All;
        }
        modify(PropertyLineNo)
        {
            ApplicationArea = All;
        }
        modify(PropertyDescr)
        {
            ApplicationArea = All;
        }
        modify(ClassPropertyNo)
        {
            ApplicationArea = All;
        }
        modify(ClassPropertyLineNo)
        {
            ApplicationArea = All;
        }
        modify(ClassPropertyDescr)
        {
            ApplicationArea = All;
        }
        modify(PropertyDateCheck)
        {
            ApplicationArea = All;
        }
        modify(PropertyComment)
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
        TgConstINDIVIDUAL: Label 'INDIVIDUAL';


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
        GuApplServices.TMUserAccessCheck('P5056742');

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
        #10..64
        if not GbRPCockpitToDoNo then begin
          GbToDo := false;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..3
          GvCockControl.DeleteAll;
        #7..67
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
        if (GdFrDatePastInt3 <> 0D) and (GdToDatePastInt3 <> 0D) and
           (GdFrDatePastInt3 <= GdToDatePastInt3) then begin
        #7..86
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
        #4..89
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
        GrCockRemLog.SetRange(GrCockRemLog.CockpitPageType,GrCockRemLog.CockpitPageType::Property);
        GrCockRemLog.SetRange(GrCockRemLog.ProcessingType,GrCockRemLog.ProcessingType::Delete);
        GrCockRemLog.SetRange(GrCockRemLog."Employee No.",GcEmplNo);
        GrCockRemLog.SetRange(GrCockRemLog.Recipient1EmployeeNo,GvCockControl.Recipient1EmployeeNo);
        GrCockRemLog.SetRange(GrCockRemLog.Recipient2EmployeeNo,GvCockControl.Recipient2EmployeeNo);
        GrCockRemLog.SetRange(GrCockRemLog.RecipientAutoCreateMessage,GvCockControl.RecipientAutoCreateMessage);
        GrCockRemLog.SetRange(GrCockRemLog.PropertyType,GoPropertyType);
        GrCockRemLog.SetRange(GrCockRemLog.PropertySubType,GoPropertySubType);
        GrCockRemLog.SetRange(GrCockRemLog.PropertyPriority,GvCockControl.PropertyPriority);
        GrCockRemLog.SetRange(GrCockRemLog.PropertyNo,GrProperty."No.");
        GrCockRemLog.SetRange(GrCockRemLog.PropertyLineNo,GrProperty."Line No.");
        GrCockRemLog.SetRange(GrCockRemLog.PropertyDateCheck,GdCheckDate);
        GrCockRemLog.SetRange(GrCockRemLog.CockpitToDoNo,GvCockControl.CockpitToDoNo);
        if GrCockRemLog.Find('-') then begin
          LbFlag := false;
        end;
        GrCockRemLog.Reset;
        GrCockRemLog.SetRange(GrCockRemLog."User No.",'SYSTEM_COCK_USER');
        GrCockRemLog.SetRange(GrCockRemLog.CockpitPageType,GrCockRemLog.CockpitPageType::Property);
        GrCockRemLog.SetRange(GrCockRemLog.ProcessingType,GrCockRemLog.ProcessingType::Comment);
        GrCockRemLog.SetRange(GrCockRemLog.Recipient1EmployeeNo,GvCockControl.Recipient1EmployeeNo);
        GrCockRemLog.SetRange(GrCockRemLog.Recipient2EmployeeNo,GvCockControl.Recipient2EmployeeNo);
        GrCockRemLog.SetRange(GrCockRemLog.RecipientAutoCreateMessage,GvCockControl.RecipientAutoCreateMessage);
        GrCockRemLog.SetRange(GrCockRemLog.PropertyType,GoPropertyType);
        GrCockRemLog.SetRange(GrCockRemLog.PropertySubType,GoPropertySubType);
        GrCockRemLog.SetRange(GrCockRemLog.PropertyPriority,GvCockControl.PropertyPriority);
        GrCockRemLog.SetRange(GrCockRemLog.PropertyNo,GrProperty."No.");
        GrCockRemLog.SetRange(GrCockRemLog.PropertyLineNo,GrProperty."Line No.");
        GrCockRemLog.SetRange(GrCockRemLog.PropertyDateCheck,GdCheckDate);
        if GrCockRemLog.Find('-') then begin
          repeat
            if GrCockRemLog.PropertyComment <> '' then begin
              LtComment := GrCockRemLog.PropertyComment;
            end;
          until GrCockRemLog.Next = 0;
        end;
        GrCockRemLog.Reset;
        GrCockRemLog.SetRange(GrCockRemLog."User No.",'SYSTEM_COCK_USER');
        GrCockRemLog.SetRange(GrCockRemLog.CockpitPageType,GrCockRemLog.CockpitPageType::Property);
        GrCockRemLog.SetRange(GrCockRemLog.ProcessingType,GrCockRemLog.ProcessingType::"Cockpit ToDo");
        GrCockRemLog.SetRange(GrCockRemLog.Recipient1EmployeeNo,GvCockControl.Recipient1EmployeeNo);
        GrCockRemLog.SetRange(GrCockRemLog.Recipient2EmployeeNo,GvCockControl.Recipient2EmployeeNo);
        GrCockRemLog.SetRange(GrCockRemLog.RecipientAutoCreateMessage,GvCockControl.RecipientAutoCreateMessage);
        GrCockRemLog.SetRange(GrCockRemLog.PropertyType,GoPropertyType);
        GrCockRemLog.SetRange(GrCockRemLog.PropertySubType,GoPropertySubType);
        GrCockRemLog.SetRange(GrCockRemLog.PropertyPriority,GvCockControl.PropertyPriority);
        GrCockRemLog.SetRange(GrCockRemLog.PropertyNo,GrProperty."No.");
        GrCockRemLog.SetRange(GrCockRemLog.PropertyLineNo,GrProperty."Line No.");
        GrCockRemLog.SetRange(GrCockRemLog.PropertyDateCheck,GdCheckDate);
        if GrCockRemLog.Find('-') then begin
          repeat
            if GrCockRemLog.CockpitToDoNo <> '' then begin
              LcCockpitToDo := GrCockRemLog.CockpitToDoNo;
            end;
          until GrCockRemLog.Next = 0;
        end;
        GrCockRemLog.Reset;
        GrCockRemLog.SetRange(GrCockRemLog."User No.",UpperCase(UserId));
        GrCockRemLog.SetRange(GrCockRemLog.CockpitPageType,GrCockRemLog.CockpitPageType::Property);
        GrCockRemLog.SetRange(GrCockRemLog.ProcessingType,GrCockRemLog.ProcessingType::Delete);
        GrCockRemLog.SetRange(GrCockRemLog."Employee No.",GcEmplNo);
        GrCockRemLog.SetRange(GrCockRemLog.Recipient1EmployeeNo,GvCockControl.Recipient1EmployeeNo);
        GrCockRemLog.SetRange(GrCockRemLog.Recipient2EmployeeNo,GvCockControl.Recipient2EmployeeNo);
        GrCockRemLog.SetRange(GrCockRemLog.RecipientAutoCreateMessage,GvCockControl.RecipientAutoCreateMessage);
        GrCockRemLog.SetRange(GrCockRemLog.PropertyType,GoPropertyType);
        GrCockRemLog.SetRange(GrCockRemLog.PropertySubType,GoPropertySubType);
        GrCockRemLog.SetRange(GrCockRemLog.PropertyPriority,GvCockControl.PropertyPriority);
        GrCockRemLog.SetRange(GrCockRemLog.PropertyNo,GrProperty."No.");
        GrCockRemLog.SetRange(GrCockRemLog.PropertyLineNo,GrProperty."Line No.");
        GrCockRemLog.SetRange(GrCockRemLog.PropertyDateCheck,GdCheckDate);
        GrCockRemLog.SetRange(GrCockRemLog.CockpitToDoNo,GvCockControl.CockpitToDoNo);
        if GrCockRemLog.Find('-') then begin
          LbFlag := false;
        end;

        if LbFlag then begin
          if not GbWorkIndi then begin
            LiLineNumber := 1;
            GrCockRemProp.Reset;
            GrCockRemProp.SetRange(GrCockRemProp."Employee No.",GcEmplNo);
            if GrCockRemProp.Find('+') then begin
              LiLineNumber := GrCockRemProp."Line No." + 1;
            end;
            Rec.Init;
            Rec."Employee No." := GcEmplNo;
            Rec."Line No." := LiLineNumber;
            Rec.Insert;
            Rec.PropertyType := GoPropertyType;
            Rec.PropertySubType := GoPropertySubType;
            Rec.PropertyPriority := GvCockControl.PropertyPriority;
            Rec.PropertyNo := GrProperty."No.";
            Rec.PropertyLineNo := GrProperty."Line No.";
            Rec.ClassPropertyNo := GcClassPropertyNo;
            Rec.ClassPropertyLineNo := GiClassPropertyLineNo;
            Rec.PropertyDateCheck := GdCheckDate;
            if LtComment <> '' then begin
              Rec.PropertyComment := LtComment;
            end else begin
              Rec.PropertyComment := GtCheckComment;
            end;
            Rec.Recipient1EmployeeNo := GvCockControl.Recipient1EmployeeNo;
            Rec.Recipient2EmployeeNo := GvCockControl.Recipient2EmployeeNo;
            if LcCockpitToDo <> '' then begin
              Rec.CockpitToDoNo := LcCockpitToDo;
            end else begin
              Rec.CockpitToDoNo := GvCockControl.CockpitToDoNo;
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
          end else begin
            LiLineNumber := 1;
            GrCockRemProp.Reset;
            GrCockRemProp.SetRange(GrCockRemProp."Employee No.",GcEmplNo);
            if GrCockRemProp.Find('+') then begin
              LiLineNumber := GrCockRemProp."Line No." + 1;
            end;
            Rec.Init;
            Rec."Employee No." := GcEmplNo;
            Rec."Line No." := LiLineNumber;
            Rec.Insert;
            Rec.PropertyNo := 'INDIVIDUAL';
            Rec.PropertyDateCheck := GdCheckDate;
            if LtComment <> '' then begin
              Rec.PropertyComment := LtComment;
            end else begin
              Rec.PropertyComment := GtCheckComment;
            end;
            Rec.Recipient1EmployeeNo := GvCockControl.Recipient1EmployeeNo;
            Rec.Recipient2EmployeeNo := GvCockControl.Recipient2EmployeeNo;
            if LcCockpitToDo <> '' then begin
              Rec.CockpitToDoNo := LcCockpitToDo;
            end else begin
              Rec.CockpitToDoNo := GvCockControl.CockpitToDoNo;
            end;
            Rec.ShowToday := GtShowToday;
            Rec.ShowPastInterval3 := GtShowPastInterval3;
            Rec.ShowPastInterval2 := GtShowPastInterval2;
            Rec.ShowPastInterval1 := GtShowPastInterval1;
            Rec.ShowFutureInterval1 := GtShowFutureInterval1;
            Rec.ShowFutureInterval2 := GtShowFutureInterval2;
            Rec.ShowFutureInterval3 := GtShowFutureInterval3;
            Rec.Modify;
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..9
        #13..26
        #30..46
        #50..67
        #71..86
            if GrCockRemProp.FindLast then begin
        #88..106
        #109..120
            Rec.Modify;
        #132..135
            if GrCockRemProp.FindLast then begin
        #137..142
            Rec.PropertyNo := TgConstINDIVIDUAL;
        #144..149
        #152..166
        */
        //end;
}

