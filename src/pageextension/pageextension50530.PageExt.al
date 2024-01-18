pageextension 50530 HISpageextension50530 extends "CockpitReminderEmplPropList/TM"
{
    layout
    {
        modify(GeneralDeleted)
        {
            ApplicationArea = All;
        }
        modify(UserOnlyDeleted)
        {
            ApplicationArea = All;
        }
        modify(ProcessingEmployeeNo)
        {
            ApplicationArea = All;
        }
        modify(ProcessingEmployeeName)
        {
            ApplicationArea = All;
        }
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
        modify(PropertyPriority)
        {
            Visible = false;
        }

        //Unsupported feature: Code Modification on "PropertyComment(Control 1113500016).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if (Rec.PropertyComment <> '') and (Rec.PropertyComment <> xRec.PropertyComment) then begin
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


        //Unsupported feature: Code Modification on "CockpitToDoNo(Control 1113500041).OnLookup".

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
        #20..32
                    LiLineNumber := 1;
                    GrEmplToDo.Reset;
                    GrEmplToDo.SetRange(GrEmplToDo."Employee No.",Rec.ProcessingEmployeeNo);
                    if GrEmplToDo.Find('+') then begin
                      LiLineNumber := GrEmplToDo."Line No." + 1;
                    end;
                    GrEmplToDo.Reset;
        #40..109
                      LiLineNumber := 1;
                      GrEmplToDo.Reset;
                      GrEmplToDo.SetRange(GrEmplToDo."Employee No.",Rec.ProcessingEmployeeNo);
                      if GrEmplToDo.Find('+') then begin
                        LiLineNumber := GrEmplToDo."Line No." + 1;
                      end;
                      GrEmplToDo.Reset;
        #117..137
          end;
        end;
        FillCockRemLogCockpitToDo('SYSTEM_COCK_USER');
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..8
        #17..35
                    if GrEmplToDo.FindLast then begin
        #37..112
                      if GrEmplToDo.FindLast then begin
        #114..140
        */
        //end;


        //Unsupported feature: Code Modification on "CockpitToDoNo(Control 1113500041).OnValidate".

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
        #11..23
                  LiLineNumber := 1;
                  GrEmplToDo.Reset;
                  GrEmplToDo.SetRange(GrEmplToDo."Employee No.",Rec.ProcessingEmployeeNo);
                  if GrEmplToDo.Find('+') then begin
                    LiLineNumber := GrEmplToDo."Line No." + 1;
                  end;
                  GrEmplToDo.Reset;
        #31..49
          end;
        end;
        FillCockRemLogCockpitToDo('SYSTEM_COCK_USER');
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if (Rec.CockpitToDoNo <> '') and (Rec.CockpitToDoNo <> xRec.CockpitToDoNo) then begin
        #8..26
                  if GrEmplToDo.FindLast then begin
        #28..52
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
        GuApplServices.TMUserAccessCheck('P5056759');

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


        //Unsupported feature: Code Modification on "FillCockRemLogComment(PROCEDURE 1000000000)".

        //procedure FillCockRemLogComment();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GrCockRemLog.Reset;
        GrCockRemLog.SetRange(GrCockRemLog."User No.",PcUserNo);
        GrCockRemLog.SetRange(GrCockRemLog.CockpitPageType,GrCockRemLog.CockpitPageType::"Employee/Property");
        GrCockRemLog.SetRange(GrCockRemLog.ProcessingType,GrCockRemLog.ProcessingType::Comment);
        GrCockRemLog.SetRange(GrCockRemLog.ProcessingEmployeeNo,Rec.ProcessingEmployeeNo);
        GrCockRemLog.SetRange(GrCockRemLog.Recipient1EmployeeNo,Rec.Recipient1EmployeeNo);
        GrCockRemLog.SetRange(GrCockRemLog.Recipient2EmployeeNo,Rec.Recipient2EmployeeNo);
        GrCockRemLog.SetRange(GrCockRemLog.RecipientAutoCreateMessage,Rec.RecipientAutoCreateMessage);
        GrCockRemLog.SetRange(GrCockRemLog.SenderToFinishToDate,Rec.SenderToFinishToDate);
        GrCockRemLog.SetRange(GrCockRemLog.SenderToFinishToTime,Rec.SenderToFinishToTime);
        GrCockRemLog.SetRange(GrCockRemLog.PropertyType,Rec.PropertyType);
        GrCockRemLog.SetRange(GrCockRemLog.PropertySubType,Rec.PropertySubType);
        GrCockRemLog.SetRange(GrCockRemLog.PropertyPriority,Rec.PropertyPriority);
        #14..18
          LiLineNumber := 1;
          GrCockRemLog.Reset;
          GrCockRemLog.SetRange(GrCockRemLog."User No.",PcUserNo);
          if GrCockRemLog.Find('+') then begin
            LiLineNumber := GrCockRemLog."Line No." + 1;
          end;
          GrCockRemLog.Init;
        #26..28
          GrCockRemLog.CockpitPageType := GrCockRemLog.CockpitPageType::"Employee/Property";
          GrCockRemLog.ProcessingType := GrCockRemLog.ProcessingType::Comment;
          GrCockRemLog.ProcessingEmployeeNo := Rec.ProcessingEmployeeNo;
          GrCockRemLog.Recipient1EmployeeNo := Rec.Recipient1EmployeeNo;
          GrCockRemLog.Recipient2EmployeeNo := Rec.Recipient2EmployeeNo;
          GrCockRemLog.RecipientAutoCreateMessage := Rec.RecipientAutoCreateMessage;
          GrCockRemLog.SenderToFinishToDate := Rec.SenderToFinishToDate;
          GrCockRemLog.SenderToFinishToTime := Rec.SenderToFinishToTime;
          GrCockRemLog.PropertyType := Rec.PropertyType;
          GrCockRemLog.PropertySubType := Rec.PropertySubType;
          GrCockRemLog.PropertyPriority := Rec.PropertyPriority;
        #40..52
          GrCockRemLog.PropertyComment := Rec.PropertyComment;
          GrCockRemLog.Modify(true);
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..5
        #11..21
          if GrCockRemLog.FindLast then begin
        #23..31
        #37..55
        */
        //end;


        //Unsupported feature: Code Modification on "FillCockRemLogCockpitToDo(PROCEDURE 1000000002)".

        //procedure FillCockRemLogCockpitToDo();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GrCockRemLog.Reset;
        GrCockRemLog.SetRange(GrCockRemLog."User No.",PcUserNo);
        GrCockRemLog.SetRange(GrCockRemLog.CockpitPageType,GrCockRemLog.CockpitPageType::"Employee/Property");
        GrCockRemLog.SetRange(GrCockRemLog.ProcessingType,GrCockRemLog.ProcessingType::"Cockpit ToDo");
        GrCockRemLog.SetRange(GrCockRemLog.ProcessingEmployeeNo,Rec.ProcessingEmployeeNo);
        GrCockRemLog.SetRange(GrCockRemLog.Recipient1EmployeeNo,Rec.Recipient1EmployeeNo);
        GrCockRemLog.SetRange(GrCockRemLog.Recipient2EmployeeNo,Rec.Recipient2EmployeeNo);
        GrCockRemLog.SetRange(GrCockRemLog.RecipientAutoCreateMessage,Rec.RecipientAutoCreateMessage);
        GrCockRemLog.SetRange(GrCockRemLog.SenderToFinishToDate,Rec.SenderToFinishToDate);
        GrCockRemLog.SetRange(GrCockRemLog.SenderToFinishToTime,Rec.SenderToFinishToTime);
        GrCockRemLog.SetRange(GrCockRemLog.PropertyType,Rec.PropertyType);
        GrCockRemLog.SetRange(GrCockRemLog.PropertySubType,Rec.PropertySubType);
        GrCockRemLog.SetRange(GrCockRemLog.PropertyPriority,Rec.PropertyPriority);
        #14..18
          LiLineNumber := 1;
          GrCockRemLog.Reset;
          GrCockRemLog.SetRange(GrCockRemLog."User No.",PcUserNo);
          if GrCockRemLog.Find('+') then begin
            LiLineNumber := GrCockRemLog."Line No." + 1;
          end;
          GrCockRemLog.Init;
        #26..28
          GrCockRemLog.CockpitPageType := GrCockRemLog.CockpitPageType::"Employee/Property";
          GrCockRemLog.ProcessingType := GrCockRemLog.ProcessingType::"Cockpit ToDo";
          GrCockRemLog.ProcessingEmployeeNo := Rec.ProcessingEmployeeNo;
          GrCockRemLog.Recipient1EmployeeNo := Rec.Recipient1EmployeeNo;
          GrCockRemLog.Recipient2EmployeeNo := Rec.Recipient2EmployeeNo;
          GrCockRemLog.RecipientAutoCreateMessage := Rec.RecipientAutoCreateMessage;
          GrCockRemLog.SenderToFinishToDate := Rec.SenderToFinishToDate;
          GrCockRemLog.SenderToFinishToTime := Rec.SenderToFinishToTime;
          GrCockRemLog.PropertyType := Rec.PropertyType;
          GrCockRemLog.PropertySubType := Rec.PropertySubType;
          GrCockRemLog.PropertyPriority := Rec.PropertyPriority;
        #40..52
          GrCockRemLog.CockpitToDoNo := Rec.CockpitToDoNo;
          GrCockRemLog.Modify(true);
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..5
        #11..21
          if GrCockRemLog.FindLast then begin
        #23..31
        #37..55
        */
        //end;


        //Unsupported feature: Code Modification on "FillCockRemLog(PROCEDURE 1000000001)".

        //procedure FillCockRemLog();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GrCockRemLog.Reset;
        GrCockRemLog.SetRange(GrCockRemLog."User No.",PcUserNo);
        GrCockRemLog.SetRange(GrCockRemLog.CockpitPageType,GrCockRemLog.CockpitPageType::"Employee/Property");
        GrCockRemLog.SetRange(GrCockRemLog."Employee No.",Rec."Employee No.");
        GrCockRemLog.SetRange(GrCockRemLog.ProcessingEmployeeNo,Rec.ProcessingEmployeeNo);
        GrCockRemLog.SetRange(GrCockRemLog.Recipient1EmployeeNo,Rec.Recipient1EmployeeNo);
        GrCockRemLog.SetRange(GrCockRemLog.Recipient2EmployeeNo,Rec.Recipient2EmployeeNo);
        GrCockRemLog.SetRange(GrCockRemLog.RecipientAutoCreateMessage,Rec.RecipientAutoCreateMessage);
        GrCockRemLog.SetRange(GrCockRemLog.SenderToFinishToDate,Rec.SenderToFinishToDate);
        GrCockRemLog.SetRange(GrCockRemLog.SenderToFinishToTime,Rec.SenderToFinishToTime);
        GrCockRemLog.SetRange(GrCockRemLog.PropertyType,Rec.PropertyType);
        GrCockRemLog.SetRange(GrCockRemLog.PropertySubType,Rec.PropertySubType);
        GrCockRemLog.SetRange(GrCockRemLog.PropertyPriority,Rec.PropertyPriority);
        #14..18
          LiLineNumber := 1;
          GrCockRemLog.Reset;
          GrCockRemLog.SetRange(GrCockRemLog."User No.",PcUserNo);
          if GrCockRemLog.Find('+') then begin
            LiLineNumber := GrCockRemLog."Line No." + 1;
          end;
          GrCockRemLog.Init;
        #26..33
          end;
          GrCockRemLog."Employee No." := Rec."Employee No.";
          GrCockRemLog.ProcessingEmployeeNo := Rec.ProcessingEmployeeNo;
          GrCockRemLog.Recipient1EmployeeNo := Rec.Recipient1EmployeeNo;
          GrCockRemLog.Recipient2EmployeeNo := Rec.Recipient2EmployeeNo;
          GrCockRemLog.RecipientAutoCreateMessage := Rec.RecipientAutoCreateMessage;
          GrCockRemLog.SenderToFinishToDate := Rec.SenderToFinishToDate;
          GrCockRemLog.SenderToFinishToTime := Rec.SenderToFinishToTime;
          GrCockRemLog.PropertyType := Rec.PropertyType;
          GrCockRemLog.PropertySubType := Rec.PropertySubType;
          GrCockRemLog.PropertyPriority := Rec.PropertyPriority;
        #45..61
          end;
          GrCockRemLog.Modify(true);
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..5
        #11..21
          if GrCockRemLog.FindLast then begin
        #23..36
        #42..64
        */
        //end;
}

