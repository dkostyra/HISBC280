pageextension 50496 HISpageextension50496 extends "EmployeeApplicationLineList/TM"
{
    layout
    {
        modify(Applicant)
        {
            ApplicationArea = All;
        }
        modify("Line No.")
        {
            ApplicationArea = All;
        }
        modify(EmployeeGroupNoSender)
        {
            ApplicationArea = All;
        }
        modify(SenderEmplNo)
        {
            ApplicationArea = All;
        }
        modify(SenderEmplName)
        {
            ApplicationArea = All;
        }
        modify(EmployeeGroupNoRecipient)
        {
            ApplicationArea = All;
        }
        modify(RecipientEmplNo)
        {
            ApplicationArea = All;
        }
        modify(RecipientEmplName)
        {
            ApplicationArea = All;
        }
        modify(ActionDescription)
        {
            ApplicationArea = All;
        }
        modify(TechnicalCommunicationDescr)
        {
            ApplicationArea = All;
        }
        modify(StatusEngagement)
        {
            ApplicationArea = All;
        }
        modify(StatusRejection)
        {
            ApplicationArea = All;
        }
        modify(StatusReminder)
        {
            ApplicationArea = All;
        }
        modify(Comment)
        {
            ApplicationArea = All;
        }
        modify(DateExpectedFeedback)
        {
            ApplicationArea = All;
        }
        modify(AssessmentLevelNo)
        {
            ApplicationArea = All;
        }
        modify(AssessmentLevelLineNo)
        {
            ApplicationArea = All;
        }
        modify(AssessmentLevelDescr)
        {
            ApplicationArea = All;
        }
        modify(ProcessingDate)
        {
            ApplicationArea = All;
        }
        modify(ProcessingTime)
        {
            ApplicationArea = All;
        }

        //Unsupported feature: Code Insertion (VariableCollection) on "RecipientEmplNo(Control 1000000011).OnLookup".

        //trigger (Variable: LtFilter)()
        //Parameters and return type have not been exported.
        //begin
        /*
        */
        //end;


        //Unsupported feature: Code Modification on "RecipientEmplNo(Control 1000000011).OnLookup".

        //trigger OnLookup(var Text: Text): Boolean
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if Rec.EmployeeGroupNoRecipient <> '' then begin
          GrEmplGroupLine.Reset;
          GrEmplGroupLine.SetRange(GrEmplGroupLine.EmployeeGroupNo,Rec.EmployeeGroupNoRecipient);
          Clear(GfEmplGrpApplLineList);
          GfEmplGrpApplLineList.SetTableView(GrEmplGroupLine);
          GfEmplGrpApplLineList.LookupMode(true);
          if GfEmplGrpApplLineList.RunModal = ACTION::LookupOK then begin
            GfEmplGrpApplLineList.GetRecord(GrEmplGroupLine);
            Rec.RecipientEmplNo := GrEmplGroupLine.EmployeeNo;
            Rec.CalcFields(Rec.RecipientEmplName);
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..5
          GfEmplGrpApplLineList.Def(Rec.RecipientEmplFilter,Rec.EmployeeGroupNoRecipient,Rec.RecipientEmplNo);
          GfEmplGrpApplLineList.LookupMode(true);
          if GfEmplGrpApplLineList.RunModal = ACTION::LookupOK then begin
            GfEmplGrpApplLineList.SelectionBack(LtFilter,LiCount);
            if LiCount = 0 then begin
              Rec.RecipientEmplNo := '';
              Rec.RecipientEmplFilter := '';
              Rec.CalcFields(Rec.RecipientEmplName);
            end else begin
              if LiCount = 1 then begin
                Rec.RecipientEmplNo := LtFilter;
                Rec.RecipientEmplFilter := '';
                Rec.CalcFields(Rec.RecipientEmplName);
              end else begin
                if LiCount > 1 then begin
                  Rec.RecipientEmplNo := '';
                  Rec.RecipientEmplFilter := LtFilter;
                  Rec.CalcFields(Rec.RecipientEmplName);
                end;
              end;
            end;
          end;
        end;
        */
        //end;


        //Unsupported feature: Code Modification on "ActionDescription(Control 1000000001).OnAssistEdit".

        //trigger OnAssistEdit()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GiFilterMode := 1;

        GrUserLineTM.Reset;
        #4..17
            Rec.EmployeeGroupNoSender := GrProperty.GeneralInfoEmplGroupNoSend;
          end;
          if Rec.SenderEmplNo = '' then begin
            Rec.SenderEmplNo := GrProperty.GeneralInfoSendEmplNo;
          end;
          if Rec.EmployeeGroupNoRecipient = '' then begin
            Rec.EmployeeGroupNoRecipient := GrProperty.GeneralInfoEmplGroupNoRecip;
          end;
          if Rec.RecipientEmplNo = '' then begin
            Rec.RecipientEmplNo := GrProperty.GeneralInfoRecipEmplNo;
        #28..39
          end;
          FillRecCurrentStatus;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..20
            if GrProperty.GeneralInfoSendEmplNo <> '' then begin
              Rec.SenderEmplNo := GrProperty.GeneralInfoSendEmplNo;
            end else begin
              GrEmployee.Reset;
              GrEmployee.SetRange(GrEmployee."Employee User ID",UpperCase(UserId));
              if GrEmployee.Find('-') then begin
                Rec.SenderEmplNo := GrEmployee."No.";
              end;
            end;
          end;
          if Rec.EmployeeGroupNoRecipient = '' then begin
            if GrProperty.GeneralInfoEmplGroupNoRecip <> '' then begin
              Rec.EmployeeGroupNoRecipient := GrProperty.GeneralInfoEmplGroupNoRecip;
            end;
        #25..42
        */
        //end;


        //Unsupported feature: Code Modification on "ActionDescription(Control 1000000001).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if Rec.ActionDescr = '' then begin
          Rec.ActionNo := '';
          Rec.ActionLineNo := 0;
          Rec.TechnicalCommunicationNo := '';
          Rec.TechnicalCommunicationLineNo := 0;
          Rec.TechnicalCommunicationDescr := '';
          Rec.StatusEngagement := '';
          Rec.StatusRejection := '';
          Rec.StatusReminder := '';
          Rec.AssessmentScale1 := false;
          Rec.AssessmentScale2 := true;
          Rec.AssessmentScale3 := false;
          Rec.AssessmentScale4 := false;
          Rec.AssessmentScale5 := false;
          Rec.AssessmentScale6 := false;
          Rec.AssessmentScale7 := false;
          Rec.AssessmentScale8 := false;
          Rec.AssessmentScale9 := false;
          Rec.AssessmentScale10 := false;
          Rec.AssessmentLevelNo := '';
          Rec.AssessmentLevelLineNo := 0;
          Rec.CalcFields(Rec.AssessmentLevelDescr);
        end else begin
          Error(TgError001);
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..9
        #20..25
        */
        //end;
        modify(AssessmentScale1)
        {
            Visible = false;
        }
        modify(AssessmentScale2)
        {
            Visible = false;
        }
        modify(AssessmentScale3)
        {
            Visible = false;
        }
        modify(AssessmentScale4)
        {
            Visible = false;
        }
        modify(AssessmentScale5)
        {
            Visible = false;
        }
        modify(AssessmentScale6)
        {
            Visible = false;
        }
        modify(AssessmentScale7)
        {
            Visible = false;
        }
        modify(AssessmentScale8)
        {
            Visible = false;
        }
        modify(AssessmentScale9)
        {
            Visible = false;
        }
        modify(AssessmentScale10)
        {
            Visible = false;
        }
        addafter(RecipientEmplName)
        {
            field(HISRecipientEmplFilter; RecipientEmplFilter)
            {
                ApplicationArea = All;
                Caption = 'RecipientEmplFilter';
                Editable = false;
                Enabled = false;
            }
        }
    }
    actions
    {
        modify("<Action16>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action21>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action66>")
        {

            //Unsupported feature: Property Modification (Name) on ""<Action66>"(Action 1000000019)".

            Caption = 'Word-Template';
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action681>")
        {
            Caption = 'Outlook-Template';
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action682>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }


        //Unsupported feature: Code Modification on ""<Action21>"(Action 1000000010).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if (Rec."Employee No." <> '') and (Rec."Application Line No." > 0) and (Rec."Line No." > 0) then begin
          GrEmplApplLine.Init;
          GrEmplApplLine."Employee No." := Rec."Employee No.";
          GrEmplApplLine."Application Line No." := Rec."Application Line No.";
          GrEmplApplLine.ProcessingType := Rec.ProcessingType;
          GrEmplApplLine.Insert(true);
          GrEmplApplLine.ProcessingDate := Rec.ProcessingDate;
          GrEmplApplLine.ProcessingTime := Rec.ProcessingTime;
          GrEmplApplLine.StatusEngagement := Rec.StatusEngagement;
          GrEmplApplLine.StatusRejection := Rec.StatusRejection;
          GrEmplApplLine.StatusReminder := Rec.StatusReminder;
          GrEmplApplLine.EmployeeGroupNoSender := Rec.EmployeeGroupNoSender;
          GrEmplApplLine.SenderEmplNo := Rec.SenderEmplNo;
          GrEmplApplLine.EmployeeGroupNoRecipient := Rec.EmployeeGroupNoRecipient;
          GrEmplApplLine.RecipientEmplNo := Rec.RecipientEmplNo;
          GrEmplApplLine.ActionNo := Rec.ActionNo;
          GrEmplApplLine.ActionLineNo := Rec.ActionLineNo;
          GrEmplApplLine.ActionDescr := Rec.ActionDescr;
          GrEmplApplLine.FeedbackExpectedToDate := Rec.FeedbackExpectedToDate;
          GrEmplApplLine.TechnicalCommunicationNo := Rec.TechnicalCommunicationNo;
          GrEmplApplLine.TechnicalCommunicationLineNo := Rec.TechnicalCommunicationLineNo;
          GrEmplApplLine.TechnicalCommunicationDescr := Rec.TechnicalCommunicationDescr;
          GrEmplApplLine.AssessmentLevelNo := Rec.AssessmentLevelNo;
          GrEmplApplLine.AssessmentLevelLineNo := Rec.AssessmentLevelLineNo;
          GrEmplApplLine.AssessmentScale1 := Rec.AssessmentScale1;
          GrEmplApplLine.AssessmentScale2 := Rec.AssessmentScale2;
          GrEmplApplLine.AssessmentScale3 := Rec.AssessmentScale3;
          GrEmplApplLine.AssessmentScale4 := Rec.AssessmentScale4;
          GrEmplApplLine.AssessmentScale5 := Rec.AssessmentScale5;
          GrEmplApplLine.AssessmentScale6 := Rec.AssessmentScale6;
          GrEmplApplLine.AssessmentScale7 := Rec.AssessmentScale7;
          GrEmplApplLine.AssessmentScale8 := Rec.AssessmentScale8;
          GrEmplApplLine.AssessmentScale9 := Rec.AssessmentScale9;
          GrEmplApplLine.AssessmentScale10 := Rec.AssessmentScale10;
          GrEmplApplLine.Comment := Rec.Comment;
          GrEmplApplLine.Modify(true);
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..24
        #35..37
        */
        //end;


        //Unsupported feature: Code Modification on ""<Action66>"(Action 1000000019).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GoRelatedInformation1 := GoRelatedInformation1::Template;
        Clear(GfPropertyList);
        GfPropertyList.Def('',0,GoRelatedInformation1,0,'ApplyWordTemplate','',false);
        GfPropertyList.LookupMode(true);
        if GfPropertyList.RunModal = ACTION::LookupOK then begin
          GfPropertyList.GetRecord(GrProperty);
          ApplyWordTemplate;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        Clear(GfReportSelect);
        GrReportSelect.Reset;
        GrReportSelect.SetRange(GrReportSelect."Report ID",5056415);
        GfReportSelect.SetTableView(GrReportSelect);
        GfReportSelect.RunModal;
        */
        //end;


        //Unsupported feature: Code Modification on ""<Action682>"(Action 1000000022).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GrSetup2.Get('1');

        GvEmplApplLine.DeleteAll;
        CurrPage.SetSelectionFilter(GrEmplApplLine);
        if GrEmplApplLine.Find('-') then begin
          repeat
            if GrEmplApplLine.RecipientEmplNo <> '' then begin
              GvEmplApplLine := GrEmplApplLine;
              GvEmplApplLine.Insert;
            end;
          until GrEmplApplLine.Next = 0;
        end;

        GrTextProc.Reset;
        Clear(GfTextProcList);
        GfTextProcList.SetTableView(GrTextProc);
        GfTextProcList.LookupMode(true);
        if GfTextProcList.RunModal = ACTION::LookupOK then begin
          GfTextProcList.GetRecord(GrTextProc);
          GvEmplApplLine.Reset;
          if GvEmplApplLine.Find('-') then begin
            repeat
              if GrEmployee.Get(GvEmplApplLine.RecipientEmplNo) then begin
                LiLine := 1;
                GrMailEntry.Reset;
                if GrMailEntry.Find('+') then begin
                  LiLine := GrMailEntry."Mail No." + 1;
                end;
                GrMailEntry.Reset;
                GrMailEntry.Init;
                GrMailEntry."Mail No." := LiLine;
                GrMailEntry.Type := 2;

                GrEmployee1.Reset;
                GrEmployee1.SetRange(GrEmployee1."Employee User ID",UpperCase(UserId));
                if GrEmployee1.Find('-') then begin
                  GrMailEntry."Sender Employee No." := GrEmployee1."No.";
                  GrMailEntry."Sender Mail" := GrEmployee1."E-Mail";
                end;
                if GrMailEntry."Sender Mail" = '' then begin
                  GrMailEntry."Sender Mail" := GrSetup2."GE/AT-Workflow E-Mail Address";
                end;

                GrMailEntry."Recipient Employee No." := GrEmployee."No.";
                GrMailEntry."Recipient Mail" := GrEmployee."E-Mail";
                GrMailEntry.Reference := '';
                GrMailEntry.RecordDateModify := Today;
                GrMailEntry.RecordTimeModify := Time;
                GrMailEntry.RecordUserNoModify := UpperCase(UserId);
                GrMailEntry.Insert;

                GrTextProcLine.Reset;
                GrTextProcLine.SetRange(GrTextProcLine."Text Processing No.",GrTextProc."No.");
                if GrTextProcLine.Find('-') then begin
                  LtSubject := GrTextProcLine.TextLine;
                  if GrTextProcLine.Next <> 0 then begin
                    repeat
                      GuExpServices.CreateEMailBody(LiLine, GrTextProcLine.TextLine);
                    until GrTextProcLine.Next = 0;
                  end;
                end;

                GrMailEntry.Subject := LtSubject;
                GrMailEntry.Modify;
              end;
            until GvEmplApplLine.Next = 0;

            Message(TgText100);
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        GrSetup2.Get('1');

        GrEmplApplLine.Reset;
        #4..6
            if (GrEmplApplLine.EmployeeGroupNoRecipient <> '') and (GrEmplApplLine.RecipientEmplNo = '') and (GrEmplApplLine.RecipientEmplFilter <> '') then begin
              GrEmplGroupLine.Reset;
              GrEmplGroupLine.SetRange(GrEmplGroupLine.EmployeeGroupNo,GrEmplApplLine.EmployeeGroupNoRecipient);
              GrEmplGroupLine.SetFilter(GrEmplGroupLine.EmployeeNo,GrEmplApplLine.RecipientEmplFilter);
              if GrEmplGroupLine.Find('-') then begin
                repeat
                  if GrEmployee.Get(GrEmplGroupLine.EmployeeNo) then begin
                    LtMailAddress := LtMailAddress + ';' + GrEmployee."E-Mail";
                  end;
                until GrEmplGroupLine.Next = 0;
              end;
            end else begin
              if (GrEmplApplLine.EmployeeGroupNoRecipient <> '') and (GrEmplApplLine.RecipientEmplNo <> '') then begin
                GrEmployee.Reset;
                GrEmployee.SetRange(GrEmployee."No.",GrEmplApplLine.RecipientEmplNo);
                if GrEmployee.Find('-') then begin
                  LtMailAddress := GrEmployee."E-Mail";
                end;
              end;
        #10..13
        Clear(GuMail);

        LtNo := '';
        LtNo[1] := 13;
        LtNo[2] := 10;

        GrTextProcLine.Reset;
        GrTextProcLine.SetRange(GrTextProcLine."Text Processing No.",'TX001000');
        if GrTextProcLine.Find('-') then begin
          LtSubject := GrTextProcLine.TextLine;
          if GrTextProcLine.Next <> 0 then begin
            repeat
              LtText := GrTextProcLine.TextLine;
              GuMail.AddBodyline('<p style="font-family:arial;color:#000000;font-size:14.5px;margin:0px">' + LtText);
            until GrTextProcLine.Next = 0;
          end;
        end;

        GrEmplAppl.Reset;
        GrEmplAppl.SetRange(GrEmplAppl."Employee No.",GrEmplApplLine."Employee No.");
        GrEmplAppl.SetRange(GrEmplAppl."Line No.",GrEmplApplLine."Application Line No.");
        if GrEmplAppl.Find('-') then begin
          LtURL := '<a href=' + GetUrl(CLIENTTYPE::Windows,CompanyName,OBJECTTYPE::Page, 5056429, GrEmplAppl) + '>Zur Bewerberkarte</a>';
        end;

        GuMail.AddBodyline('<p style="font-family:arial;color:#000000;font-size:14.5px;margin-top:25px">' + LtURL);

        GuMail.NewMessage(LtMailAddress,'','',LtSubject,'','',true);
        //XXX NAV2013R2 GuMail.NewMessage(LtMailAddress,'',LtSubject,'','',TRUE);
        */
        //end;
    }


    //Unsupported feature: Property Modification (Length) on ""<Action682>"(Action 1000000022).OnAction.LtSubject(Variable 1000000001)".

    //var
    //>>>> ORIGINAL VALUE:
    //"<Action682>" : 260;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //"<Action682>" : 250;
    //Variable type has not been exported.

    var
        LiLineNo: Integer;
        LiApplLineNo: Integer;
        LtMailAddress: Text[250];
        LtText: Text[250];
        LtURL: Text[250];
        LtNo: Text[2];

    var
        LtFilter: Text[1024];
        LiCount: Integer;

    var
        GfReportSelect: Page "Custom Report Layouts";

    var
        GrReportSelect: Record "Custom Report Layout";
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


        //Unsupported feature: Code Modification on "OnInsertRecord".

        //trigger OnInsertRecord(BelowxRec: Boolean): Boolean
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if Rec.ProcessingType = 0 then begin
          Rec.ProcessingType := Rec.ProcessingType::Action;
        end;
        Rec.ProcessingDate := Today;
        Rec.ProcessingTime := Time;
        if Rec.EmployeeGroupNoSender <> '' then begin
          if Rec.SenderEmplNo = '' then begin
            GrEmplGroupLine.Reset;
            GrEmplGroupLine.SetRange(GrEmplGroupLine.EmployeeGroupNo,Rec.EmployeeGroupNoSender);
            if GrEmplGroupLine.Find('-') then begin
              Rec.SenderEmplNo := GrEmplGroupLine.EmployeeNo;
              Rec.CalcFields(Rec.SenderEmplName);
            end;
          end;
        end;
        if Rec.EmployeeGroupNoRecipient <> '' then begin
          if Rec.RecipientEmplNo = '' then begin
            GrEmplGroupLine.Reset;
            GrEmplGroupLine.SetRange(GrEmplGroupLine.EmployeeGroupNo,Rec.EmployeeGroupNoRecipient);
            if GrEmplGroupLine.Find('-') then begin
              Rec.RecipientEmplNo := GrEmplGroupLine.EmployeeNo;
              Rec.CalcFields(Rec.RecipientEmplName);
            end;
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..5
        */
        //end;


        //Unsupported feature: Code Modification on "OnModifyRecord".

        //trigger OnModifyRecord(): Boolean
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if Rec.ProcessingType = 0 then begin
          Rec.ProcessingType := Rec.ProcessingType::Action;
        end;
        Rec.ProcessingDate := Today;
        Rec.ProcessingTime := Time;
        if Rec.EmployeeGroupNoSender <> '' then begin
          if Rec.SenderEmplNo = '' then begin
            GrEmplGroupLine.Reset;
            GrEmplGroupLine.SetRange(GrEmplGroupLine.EmployeeGroupNo,Rec.EmployeeGroupNoSender);
            if GrEmplGroupLine.Find('-') then begin
              Rec.SenderEmplNo := GrEmplGroupLine.EmployeeNo;
            end;
          end;
        end;
        if Rec.EmployeeGroupNoRecipient <> '' then begin
          if Rec.RecipientEmplNo = '' then begin
            GrEmplGroupLine.Reset;
            GrEmplGroupLine.SetRange(GrEmplGroupLine.EmployeeGroupNo,Rec.EmployeeGroupNoRecipient);
            if GrEmplGroupLine.Find('-') then begin
              Rec.RecipientEmplNo := GrEmplGroupLine.EmployeeNo;
            end;
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if GoPermissionType = GoPermissionType::read then begin
          Error(TgError999);
        end;

        #1..5
        */
        //end;


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GuApplServices.TMUserAccessCheck('P5056725');

        GrSetupTM.Get('1');

        #5..132
          Rec.SetRange(Rec."Application Line No.",GiApplLineNo);
        end;
        Rec.FilterGroup(0);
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
        #2..135
        */
        //end;


        //Unsupported feature: Code Modification on "FillGlobalCurrentStatus(PROCEDURE 1000000002)".

        //procedure FillGlobalCurrentStatus();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GrEmplAppl.Reset;
        GrEmplAppl.SetRange(GrEmplAppl."Employee No.",Rec."Employee No.");
        GrEmplAppl.SetRange(GrEmplAppl."Line No.",Rec."Application Line No.");
        if GrEmplAppl.Find('-') then begin
          GrEmplAppl.CurrentProcessingStatus := 0;
          GrEmplAppl.CurrentProcessingStatusPerDate := 0D;
          GrEmplAppl.WhereIsTheProcessEmplGrpNo := '';
          GrEmplAppl.WhereIsTheProcessFromWhen := 0D;
          GrEmplApplLine.Reset;
          GrEmplApplLine.SetRange(GrEmplApplLine."Employee No.",Rec."Employee No.");
        #11..82
          GrEmplApplLine.SetRange(GrEmplApplLine."Employee No.",Rec."Employee No.");
          GrEmplApplLine.SetRange(GrEmplApplLine."Application Line No.",Rec."Application Line No.");
          GrEmplApplLine.SetRange(GrEmplApplLine.ProcessingType,GrEmplApplLine.ProcessingType::Action);
          if GrEmplApplLine.Find('+') then begin
            repeat
              if GrEmplAppl.WhereIsTheProcessEmplGrpNo = '' then begin
                if GrEmplApplLine.EmployeeGroupNoRecipient <> '' then begin
                  GrEmplAppl.WhereIsTheProcessEmplGrpNo := GrEmplApplLine.EmployeeGroupNoRecipient;
                  GrEmplAppl.WhereIsTheProcessFromWhen := GrEmplApplLine.ProcessingDate;
                end else begin
                  if GrEmplApplLine.EmployeeGroupNoSender <> '' then begin
                    GrEmplAppl.WhereIsTheProcessEmplGrpNo := GrEmplApplLine.EmployeeGroupNoSender;
        #95..99
          end;
          GrEmplAppl.Modify(true);
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..7
          GrEmplAppl.WhereIsTheProcessEmplName := '';
        #8..85
          if GrEmplApplLine.FindLast then begin
        #87..91
                  if GrEmplApplLine.RecipientEmplNo <> '' then begin
                    GrEmplApplLine.CalcFields(GrEmplApplLine.RecipientEmplName);
                    GrEmplAppl.WhereIsTheProcessEmplName := GrEmplApplLine.RecipientEmplName;
                  end;
        #92..102
        */
        //end;


        //Unsupported feature: Code Modification on "FillAssessmentScale(PROCEDURE 1000000000)".

        //procedure FillAssessmentScale();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if (Rec.AssessmentLevelNo <> '') and (Rec.AssessmentLevelLineNo > 0) then begin
          LiI := 0;
          LiPos := 0;
          LbExit := false;
          GrProperty.Reset;
          GrProperty.SetRange(GrProperty.PropertyType,GrProperty.PropertyType::"Assessment Level");
          GrProperty.SetRange(GrProperty.AssessmentLevelSource,GrProperty.AssessmentLevelSource::"Application Aptitude Degree");
          LiCount := GrProperty.Count;
          if LiCount > 0 then begin
            GrProperty.Reset;
            GrProperty.SetRange(GrProperty.PropertyType,GrProperty.PropertyType::"Assessment Level");
            GrProperty.SetRange(GrProperty.AssessmentLevelSource,GrProperty.AssessmentLevelSource::"Application Aptitude Degree");
            if GrProperty.Find('-') then begin
              repeat
                LiI := LiI + 1;
                if (GrProperty."No." = Rec.AssessmentLevelNo) and (GrProperty."Line No." = Rec.AssessmentLevelLineNo) then begin
                  LiPos := LiI;
                  LbExit := true;
                end;
              until (LbExit = true) or (GrProperty.Next = 0);
            end;
          end else begin
            GrProperty.Reset;
            GrProperty.SetRange(GrProperty.PropertyType,GrProperty.PropertyType::"Assessment Level");
            GrProperty.SetRange(GrProperty.AssessmentLevelSource,GrProperty.AssessmentLevelSource::Standard);
            LiCount := GrProperty.Count;
            if LiCount > 0 then begin
              GrProperty.Reset;
              GrProperty.SetRange(GrProperty.PropertyType,GrProperty.PropertyType::"Assessment Level");
              GrProperty.SetRange(GrProperty.AssessmentLevelSource,GrProperty.AssessmentLevelSource::Standard);
              if GrProperty.Find('-') then begin
                repeat
                  LiI := LiI + 1;
                  if (GrProperty."No." = Rec.AssessmentLevelNo) and (GrProperty."Line No." = Rec.AssessmentLevelLineNo) then begin
                    LiPos := LiI;
                    LbExit := true;
                  end;
                until (LbExit = true) or (GrProperty.Next = 0);
              end;
            end;
          end;
          if LiPos > 0 then begin
            case LiPos of
              1:
                begin
                  Rec.AssessmentScale1 := true;
                  Rec.AssessmentScale2 := false;
                  Rec.AssessmentScale3 := false;
                  Rec.AssessmentScale4 := false;
                  Rec.AssessmentScale5 := false;
                  Rec.AssessmentScale6 := false;
                  Rec.AssessmentScale7 := false;
                  Rec.AssessmentScale8 := false;
                  Rec.AssessmentScale9 := false;
                  Rec.AssessmentScale10 := false;
                end;
              2:
                begin
                  Rec.AssessmentScale1 := false;
                  Rec.AssessmentScale2 := true;
                  Rec.AssessmentScale3 := false;
                  Rec.AssessmentScale4 := false;
                  Rec.AssessmentScale5 := false;
                  Rec.AssessmentScale6 := false;
                  Rec.AssessmentScale7 := false;
                  Rec.AssessmentScale8 := false;
                  Rec.AssessmentScale9 := false;
                  Rec.AssessmentScale10 := false;
                end;
              3:
                begin
                  Rec.AssessmentScale1 := false;
                  Rec.AssessmentScale2 := false;
                  Rec.AssessmentScale3 := true;
                  Rec.AssessmentScale4 := false;
                  Rec.AssessmentScale5 := false;
                  Rec.AssessmentScale6 := false;
                  Rec.AssessmentScale7 := false;
                  Rec.AssessmentScale8 := false;
                  Rec.AssessmentScale9 := false;
                  Rec.AssessmentScale10 := false;
                end;
              4:
                begin
                  Rec.AssessmentScale1 := false;
                  Rec.AssessmentScale2 := false;
                  Rec.AssessmentScale3 := false;
                  Rec.AssessmentScale4 := true;
                  Rec.AssessmentScale5 := false;
                  Rec.AssessmentScale6 := false;
                  Rec.AssessmentScale7 := false;
                  Rec.AssessmentScale8 := false;
                  Rec.AssessmentScale9 := false;
                  Rec.AssessmentScale10 := false;
                end;
              5:
                begin
                  Rec.AssessmentScale1 := false;
                  Rec.AssessmentScale2 := false;
                  Rec.AssessmentScale3 := false;
                  Rec.AssessmentScale4 := false;
                  Rec.AssessmentScale5 := true;
                  Rec.AssessmentScale6 := false;
                  Rec.AssessmentScale7 := false;
                  Rec.AssessmentScale8 := false;
                  Rec.AssessmentScale9 := false;
                  Rec.AssessmentScale10 := false;
                end;
              6:
                begin
                  Rec.AssessmentScale1 := false;
                  Rec.AssessmentScale2 := false;
                  Rec.AssessmentScale3 := false;
                  Rec.AssessmentScale4 := false;
                  Rec.AssessmentScale5 := false;
                  Rec.AssessmentScale6 := true;
                  Rec.AssessmentScale7 := false;
                  Rec.AssessmentScale8 := false;
                  Rec.AssessmentScale9 := false;
                  Rec.AssessmentScale10 := false;
                end;
              7:
                begin
                  Rec.AssessmentScale1 := false;
                  Rec.AssessmentScale2 := false;
                  Rec.AssessmentScale3 := false;
                  Rec.AssessmentScale4 := false;
                  Rec.AssessmentScale5 := false;
                  Rec.AssessmentScale6 := false;
                  Rec.AssessmentScale7 := true;
                  Rec.AssessmentScale8 := false;
                  Rec.AssessmentScale9 := false;
                  Rec.AssessmentScale10 := false;
                end;
              8:
                begin
                  Rec.AssessmentScale1 := false;
                  Rec.AssessmentScale2 := false;
                  Rec.AssessmentScale3 := false;
                  Rec.AssessmentScale4 := false;
                  Rec.AssessmentScale5 := false;
                  Rec.AssessmentScale6 := false;
                  Rec.AssessmentScale7 := false;
                  Rec.AssessmentScale8 := true;
                  Rec.AssessmentScale9 := false;
                  Rec.AssessmentScale10 := false;
                end;
              9:
                begin
                  Rec.AssessmentScale1 := false;
                  Rec.AssessmentScale2 := false;
                  Rec.AssessmentScale3 := false;
                  Rec.AssessmentScale4 := false;
                  Rec.AssessmentScale5 := false;
                  Rec.AssessmentScale6 := false;
                  Rec.AssessmentScale7 := false;
                  Rec.AssessmentScale8 := false;
                  Rec.AssessmentScale9 := true;
                  Rec.AssessmentScale10 := false;
                end;
              10:
                begin
                  Rec.AssessmentScale1 := false;
                  Rec.AssessmentScale2 := false;
                  Rec.AssessmentScale3 := false;
                  Rec.AssessmentScale4 := false;
                  Rec.AssessmentScale5 := false;
                  Rec.AssessmentScale6 := false;
                  Rec.AssessmentScale7 := false;
                  Rec.AssessmentScale8 := false;
                  Rec.AssessmentScale9 := false;
                  Rec.AssessmentScale10 := true;
                end;
            end;
          end;
        end;
        FillRecCurrentStatus;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if (Rec.AssessmentLevelNo <> '') and (Rec.AssessmentLevelLineNo > 0) then begin
          LiI := 0;
        #4..16
        #18..34
        #36..41
        end;
        FillRecCurrentStatus;
        */
        //end;

        //Unsupported feature: Deletion (VariableCollection) on "FillAssessmentScale(PROCEDURE 1000000000).LiPos(Variable 1000000004)".

}

