pageextension 50526 HISpageextension50526 extends "CockpitReminderEmployeeList/TM"
{
    layout
    {

        //Unsupported feature: Property Modification (Name) on "Control1900000001(Control 1900000001)".

        modify(GeneralDeleted)
        {
            ApplicationArea = All;
        }
        modify(UserOnlyDeleted)
        {
            ApplicationArea = All;
        }
        modify(ProcessingEmployeeNo1)
        {
            ApplicationArea = All;
        }
        modify(ProcessingEmployeeName1)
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
        modify(ProcessingEmployeeNo2)
        {
            ApplicationArea = All;
        }
        modify(ProcessingEmployeeName2)
        {
            ApplicationArea = All;
        }

        //Unsupported feature: Property Deletion (Level) on "Control1900000001(Control 1900000001)".

        modify(EmployeeDatePriority)
        {
            Visible = false;
        }

        //Unsupported feature: Code Modification on "EmployeeDateComment(Control 1113500005).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if (Rec.EmployeeDateComment <> '') and (Rec.EmployeeDateComment <> xRec.EmployeeDateComment) then begin
          if Rec.Recipient1EmployeeNo <> '' then begin
            ModifyCockMessageOtherFields(Rec.Recipient1EmployeeNo);
          end;
          if Rec.Recipient2EmployeeNo <> '' then begin
            ModifyCockMessageOtherFields(Rec.Recipient2EmployeeNo);
          end;
        end;
        FillCockRemLogComment('SYSTEM_COCK_USER');
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        FillCockRemLogComment('SYSTEM_COCK_USER');
        */
        //end;


        //Unsupported feature: Code Modification on "CockpitToDoNo(Control 1113500004).OnLookup".

        //trigger OnLookup(var Text: Text): Boolean
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if Rec.CockpitToDoNo = '' then begin
          GrCockToDo.Reset;
          Clear(GfCockToDoList);
          GfCockToDoList.SetTableView(GrCockToDo);
          GfCockToDoList.LookupMode(true);
          if GfCockToDoList.RunModal = ACTION::LookupOK then begin
            GfCockToDoList.GetRecord(GrCockToDo);
            Rec.CockpitToDoNo := GrCockToDo."No.";
            if (Rec.CockpitToDoNo <> '') and (Rec.CockpitToDoNo <> xRec.CockpitToDoNo) then begin
              if Rec.Recipient1EmployeeNo <> '' then begin
                ModifyCockMessageOtherFields(Rec.Recipient1EmployeeNo);
              end;
              if Rec.Recipient2EmployeeNo <> '' then begin
                ModifyCockMessageOtherFields(Rec.Recipient2EmployeeNo);
              end;
            end;
            if (Rec.ProcessingEmployeeNo <> '') and (Rec.CockpitToDoNo <> '') then begin
              GrEmplToDo.Reset;
              GrEmplToDo.SetRange(GrEmplToDo."Employee No.",Rec.ProcessingEmployeeNo);
        #20..30
                    LiLineNumber := 1;
                    GrEmplToDo.Reset;
                    GrEmplToDo.SetRange(GrEmplToDo."Employee No.",Rec.ProcessingEmployeeNo);
                    if GrEmplToDo.Find('+') then begin
                      LiLineNumber := GrEmplToDo."Line No." + 1;
                    end;
                    GrEmplToDo.Reset;
        #38..100
                      LiLineNumber := 1;
                      GrEmplToDo.Reset;
                      GrEmplToDo.SetRange(GrEmplToDo."Employee No.",Rec.ProcessingEmployeeNo);
                      if GrEmplToDo.Find('+') then begin
                        LiLineNumber := GrEmplToDo."Line No." + 1;
                      end;
                      GrEmplToDo.Reset;
        #108..127
          end;
        end;
        FillCockRemLogCockpitToDo('SYSTEM_COCK_USER');
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..8
        #17..33
                    if GrEmplToDo.FindLast then begin
        #35..103
                      if GrEmplToDo.FindLast then begin
        #105..130
        */
        //end;


        //Unsupported feature: Code Modification on "CockpitToDoNo(Control 1113500004).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if (Rec.CockpitToDoNo <> '') and (Rec.CockpitToDoNo <> xRec.CockpitToDoNo) then begin
          if Rec.Recipient1EmployeeNo <> '' then begin
            ModifyCockMessageOtherFields(Rec.Recipient1EmployeeNo);
          end;
          if Rec.Recipient2EmployeeNo <> '' then begin
            ModifyCockMessageOtherFields(Rec.Recipient2EmployeeNo);
          end;
          if (Rec.ProcessingEmployeeNo <> '') and (Rec.CockpitToDoNo <> '') then begin
            GrEmplToDo.Reset;
            GrEmplToDo.SetRange(GrEmplToDo."Employee No.",Rec.ProcessingEmployeeNo);
        #11..21
                  LiLineNumber := 1;
                  GrEmplToDo.Reset;
                  GrEmplToDo.SetRange(GrEmplToDo."Employee No.",Rec.ProcessingEmployeeNo);
                  if GrEmplToDo.Find('+') then begin
                    LiLineNumber := GrEmplToDo."Line No." + 1;
                  end;
                  GrEmplToDo.Reset;
        #29..46
          end;
        end;
        FillCockRemLogCockpitToDo('SYSTEM_COCK_USER');
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if (Rec.CockpitToDoNo <> '') and (Rec.CockpitToDoNo <> xRec.CockpitToDoNo) then begin
        #8..24
                  if GrEmplToDo.FindLast then begin
        #26..49
        */
        //end;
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
        modify(SenderToFinishToDate)
        {
            Visible = false;
        }
        modify(SenderToFinishToTime)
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
        GuApplServices.TMUserAccessCheck('P5056755');

        GrSetupTM.Get('1');

        #5..27

        VarSetupUser;
        RecDeleteSetKeys;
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
        #2..30
        */
        //end;


        //Unsupported feature: Code Modification on "FillCockRemLogComment(PROCEDURE 1000000001)".

        //procedure FillCockRemLogComment();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GrCockRemLog.Reset;
        GrCockRemLog.SetRange(GrCockRemLog."User No.",PcUserNo);
        GrCockRemLog.SetRange(GrCockRemLog.CockpitPageType,GrCockRemLog.CockpitPageType::Employee);
        GrCockRemLog.SetRange(GrCockRemLog.ProcessingType,GrCockRemLog.ProcessingType::Comment);
        GrCockRemLog.SetRange(GrCockRemLog.ProcessingEmployeeNo,Rec.ProcessingEmployeeNo);
        GrCockRemLog.SetRange(GrCockRemLog.Recipient1EmployeeNo,Rec.Recipient1EmployeeNo);
        GrCockRemLog.SetRange(GrCockRemLog.Recipient2EmployeeNo,Rec.Recipient2EmployeeNo);
        GrCockRemLog.SetRange(GrCockRemLog.RecipientAutoCreateMessage,Rec.RecipientAutoCreateMessage);
        GrCockRemLog.SetRange(GrCockRemLog.SenderToFinishToDate,Rec.SenderToFinishToDate);
        GrCockRemLog.SetRange(GrCockRemLog.SenderToFinishToTime,Rec.SenderToFinishToTime);
        GrCockRemLog.SetRange(GrCockRemLog.CockpitToDoNo,Rec.CockpitToDoNo);
        GrCockRemLog.SetRange(GrCockRemLog.EmployeeDateType,Rec.EmployeeDateType);
        GrCockRemLog.SetRange(GrCockRemLog.EmployeeDatePriority,Rec.EmployeeDatePriority);
        #14..16
          LiLineNumber := 1;
          GrCockRemLog.Reset;
          GrCockRemLog.SetRange(GrCockRemLog."User No.",PcUserNo);
          if GrCockRemLog.Find('+') then begin
            LiLineNumber := GrCockRemLog."Line No." + 1;
          end;
          GrCockRemLog.Init;
        #24..26
          GrCockRemLog.CockpitPageType := GrCockRemLog.CockpitPageType::Employee;
          GrCockRemLog.ProcessingType := GrCockRemLog.ProcessingType::Comment;
          GrCockRemLog.ProcessingEmployeeNo := Rec.ProcessingEmployeeNo;
          GrCockRemLog.Recipient1EmployeeNo := Rec.Recipient1EmployeeNo;
          GrCockRemLog.Recipient2EmployeeNo := Rec.Recipient2EmployeeNo;
          GrCockRemLog.RecipientAutoCreateMessage := Rec.RecipientAutoCreateMessage;
          GrCockRemLog.SenderToFinishToDate := Rec.SenderToFinishToDate;
          GrCockRemLog.SenderToFinishToTime := Rec.SenderToFinishToTime;
          GrCockRemLog.PropertyType := 0;
          GrCockRemLog.PropertySubType := 0;
          GrCockRemLog.PropertyPriority := 0;
        #38..50
          GrCockRemLog.EmployeeDateComment := Rec.EmployeeDateComment;
          GrCockRemLog.Modify(true);
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..5
        #11..19
          if GrCockRemLog.FindLast then begin
        #21..29
        #35..53
        */
        //end;


        //Unsupported feature: Code Modification on "FillCockRemLogCockpitToDo(PROCEDURE 1000000003)".

        //procedure FillCockRemLogCockpitToDo();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GrCockRemLog.Reset;
        GrCockRemLog.SetRange(GrCockRemLog."User No.",PcUserNo);
        GrCockRemLog.SetRange(GrCockRemLog.CockpitPageType,GrCockRemLog.CockpitPageType::Employee);
        GrCockRemLog.SetRange(GrCockRemLog.ProcessingType,GrCockRemLog.ProcessingType::"Cockpit ToDo");
        GrCockRemLog.SetRange(GrCockRemLog.ProcessingEmployeeNo,Rec.ProcessingEmployeeNo);
        GrCockRemLog.SetRange(GrCockRemLog.Recipient1EmployeeNo,Rec.Recipient1EmployeeNo);
        GrCockRemLog.SetRange(GrCockRemLog.Recipient2EmployeeNo,Rec.Recipient2EmployeeNo);
        GrCockRemLog.SetRange(GrCockRemLog.RecipientAutoCreateMessage,Rec.RecipientAutoCreateMessage);
        GrCockRemLog.SetRange(GrCockRemLog.SenderToFinishToDate,Rec.SenderToFinishToDate);
        GrCockRemLog.SetRange(GrCockRemLog.SenderToFinishToTime,Rec.SenderToFinishToTime);
        GrCockRemLog.SetRange(GrCockRemLog.CockpitToDoNo,Rec.CockpitToDoNo);
        GrCockRemLog.SetRange(GrCockRemLog.EmployeeDateType,Rec.EmployeeDateType);
        GrCockRemLog.SetRange(GrCockRemLog.EmployeeDatePriority,Rec.EmployeeDatePriority);
        #14..16
          LiLineNumber := 1;
          GrCockRemLog.Reset;
          GrCockRemLog.SetRange(GrCockRemLog."User No.",PcUserNo);
          if GrCockRemLog.Find('+') then begin
            LiLineNumber := GrCockRemLog."Line No." + 1;
          end;
          GrCockRemLog.Init;
        #24..26
          GrCockRemLog.CockpitPageType := GrCockRemLog.CockpitPageType::Employee;
          GrCockRemLog.ProcessingType := GrCockRemLog.ProcessingType::"Cockpit ToDo";
          GrCockRemLog.ProcessingEmployeeNo := Rec.ProcessingEmployeeNo;
          GrCockRemLog.Recipient1EmployeeNo := Rec.Recipient1EmployeeNo;
          GrCockRemLog.Recipient2EmployeeNo := Rec.Recipient2EmployeeNo;
          GrCockRemLog.RecipientAutoCreateMessage := Rec.RecipientAutoCreateMessage;
          GrCockRemLog.SenderToFinishToDate := Rec.SenderToFinishToDate;
          GrCockRemLog.SenderToFinishToTime := Rec.SenderToFinishToTime;
          GrCockRemLog.PropertyType := 0;
          GrCockRemLog.PropertySubType := 0;
          GrCockRemLog.PropertyPriority := 0;
        #38..50
          GrCockRemLog.CockpitToDoNo := Rec.CockpitToDoNo;
          GrCockRemLog.Modify(true);
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..5
        #11..19
          if GrCockRemLog.FindLast then begin
        #21..29
        #35..53
        */
        //end;


        //Unsupported feature: Code Modification on "FillCockRemLog(PROCEDURE 1000000000)".

        //procedure FillCockRemLog();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GrCockRemLog.Reset;
        GrCockRemLog.SetRange(GrCockRemLog."User No.",PcUserNo);
        GrCockRemLog.SetRange(GrCockRemLog.CockpitPageType,GrCockRemLog.CockpitPageType::Employee);
        GrCockRemLog.SetRange(GrCockRemLog."Employee No.",Rec."Employee No.");
        GrCockRemLog.SetRange(GrCockRemLog.ProcessingEmployeeNo,Rec.ProcessingEmployeeNo);
        GrCockRemLog.SetRange(GrCockRemLog.Recipient1EmployeeNo,Rec.Recipient1EmployeeNo);
        GrCockRemLog.SetRange(GrCockRemLog.Recipient2EmployeeNo,Rec.Recipient2EmployeeNo);
        GrCockRemLog.SetRange(GrCockRemLog.RecipientAutoCreateMessage,Rec.RecipientAutoCreateMessage);
        GrCockRemLog.SetRange(GrCockRemLog.SenderToFinishToDate,Rec.SenderToFinishToDate);
        GrCockRemLog.SetRange(GrCockRemLog.SenderToFinishToTime,Rec.SenderToFinishToTime);
        GrCockRemLog.SetRange(GrCockRemLog.CockpitToDoNo,Rec.CockpitToDoNo);
        GrCockRemLog.SetRange(GrCockRemLog.EmployeeDateType,Rec.EmployeeDateType);
        GrCockRemLog.SetRange(GrCockRemLog.EmployeeDatePriority,Rec.EmployeeDatePriority);
        #14..16
          LiLineNumber := 1;
          GrCockRemLog.Reset;
          GrCockRemLog.SetRange(GrCockRemLog."User No.",PcUserNo);
          if GrCockRemLog.Find('+') then begin
            LiLineNumber := GrCockRemLog."Line No." + 1;
          end;
          GrCockRemLog.Init;
        #24..31
          end;
          GrCockRemLog."Employee No." := Rec."Employee No.";
          GrCockRemLog.ProcessingEmployeeNo := Rec.ProcessingEmployeeNo;
          GrCockRemLog.Recipient1EmployeeNo := Rec.Recipient1EmployeeNo;
          GrCockRemLog.Recipient2EmployeeNo := Rec.Recipient2EmployeeNo;
          GrCockRemLog.RecipientAutoCreateMessage := Rec.RecipientAutoCreateMessage;
          GrCockRemLog.SenderToFinishToDate := Rec.SenderToFinishToDate;
          GrCockRemLog.SenderToFinishToTime := Rec.SenderToFinishToTime;
          GrCockRemLog.PropertyType := 0;
          GrCockRemLog.PropertySubType := 0;
          GrCockRemLog.PropertyPriority := 0;
        #43..59
          end;
          GrCockRemLog.Modify(true);
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..5
        #11..19
          if GrCockRemLog.FindLast then begin
        #21..34
        #40..62
        */
        //end;
}

