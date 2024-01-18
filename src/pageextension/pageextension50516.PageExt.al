pageextension 50516 HISpageextension50516 extends "CockpitApplication/TM"
{
    layout
    {
        modify(ProcessingType)
        {
            ApplicationArea = All;
        }
        modify(DateReminder)
        {
            ApplicationArea = All;
        }
        modify(FeedbackExpectedToDate)
        {
            ApplicationArea = All;
        }
        modify(ApplicationDateCheck)
        {
            ApplicationArea = All;
        }
        modify(ApplicationEmployeeNo)
        {
            ApplicationArea = All;
        }
        modify(ApplicationLineNo)
        {
            ApplicationArea = All;
        }
        modify(ApplicationEmployeeName)
        {
            ApplicationArea = All;
        }
        modify(EntryDate)
        {
            ApplicationArea = All;
        }
        modify(Comment)
        {
            ApplicationArea = All;
        }
        modify(CurrentProcessingStatus)
        {
            ApplicationArea = All;
        }
        modify(CurrentProcessingStatusPerDate)
        {
            ApplicationArea = All;
        }
        modify(WhereIsTheProcessEmplGrpNo)
        {
            ApplicationArea = All;
        }
        modify(WhereIsTheProcessEmplGrpDescr)
        {

            //Unsupported feature: Property Modification (ImplicitType) on "WhereIsTheProcessEmplGrpDescr(Control 1000000024)".

            ApplicationArea = All;
        }
        modify(WhereIsTheProcessFromWhen)
        {
            ApplicationArea = All;
        }
        modify(OurInterestEngAssLevelNo)
        {
            ApplicationArea = All;
        }
        modify(OurInterestEngAssLevelLineNo)
        {
            ApplicationArea = All;
        }
        modify(OurInterestEngAssLevelDescr)
        {
            ApplicationArea = All;
        }
        modify(AptitudeDegreeAssLevelNo)
        {
            ApplicationArea = All;
        }
        modify(AptitudeDegreeAssLevelLineNo)
        {
            ApplicationArea = All;
        }
        modify(AptitudeDegreeAssLevelDescr)
        {
            ApplicationArea = All;
        }
        modify(DimensionCode)
        {
            ApplicationArea = All;
        }
        modify(DimensionValue)
        {
            ApplicationArea = All;
        }
        modify(DimensionValueDescription)
        {
            ApplicationArea = All;
        }
        modify(CurrentTendencyAssLevelNo)
        {
            ApplicationArea = All;
        }
        modify(CurrentTendencyAssLevelLineNo)
        {
            ApplicationArea = All;
        }
        modify(CurrentTendencyAssLevelDescr)
        {
            ApplicationArea = All;
        }
        modify(Type)
        {
            ApplicationArea = All;
        }
        modify(JobAdvertNo)
        {
            ApplicationArea = All;
        }
        modify(JobAdvertLineNo)
        {
            ApplicationArea = All;
        }
        modify(JobAdvertDescr)
        {
            ApplicationArea = All;
        }
        modify(SpeculativeJobDescrNo)
        {
            ApplicationArea = All;
        }
        modify(SpeculativeJobDescrLineNo)
        {
            ApplicationArea = All;
        }
        modify(SpeculativeJobDescrDescr)
        {
            ApplicationArea = All;
        }
        modify(ApplicationProcessNo)
        {
            ApplicationArea = All;
        }
        modify(ApplicationProcessDescription)
        {
            ApplicationArea = All;
        }
        modify(ShowPastInterval3)
        {
            Visible = false;
        }
        modify(ShowPastInterval2)
        {
            Visible = false;
        }
        modify(ShowPastInterval1)
        {
            Visible = false;
        }
        modify(Today)
        {
            Visible = false;
        }
        modify(ShowFutureInterval1)
        {
            Visible = false;
        }
        modify(ShowFutureInterval2)
        {
            Visible = false;
        }
        modify(ShowFutureInterval3)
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
        GuApplServices.TMUserAccessCheck('P5056745');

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
        Rec.SetCurrentKey(Rec."Employee No.",Rec.ProcessingType,Rec."Line No.");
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
        #7..11
        */
        //end;


        //Unsupported feature: Code Modification on "ReadCockControl(PROCEDURE 1113500003)".

        //procedure ReadCockControl();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GvCockControl.Reset;
        if GvCockControl.Find('-') then begin
          repeat
            GvCockControl.DeleteAll;
          until GvCockControl.Next = 0;
        end;
        GrUserCockLine.Reset;
        GrUserCockLine.SetRange(GrUserCockLine."User No.",UpperCase(UserId));
        #9..35
            until GrSetupCockLine.Next = 0;
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        GvCockControl.Reset;
        if GvCockControl.Find('-') then begin
          GvCockControl.DeleteAll;
        #6..38
        */
        //end;


        //Unsupported feature: Code Modification on "RecProcessing(PROCEDURE 1000000004)".

        //procedure RecProcessing();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GrEmplAppl.Reset;
        if GtDynFilter <> '' then begin
          if GrUserLineTM.DimensionCodeAppl <> '' then begin
        #4..96
                      LbExit := false;
                      GrEmplApplLine.Reset;
                      GrEmplApplLine.SetRange(GrEmplApplLine."Employee No.",GrEmplAppl."Employee No.");
                      if GrEmplApplLine.Find('+') then begin
                        repeat
                          if GrEmplApplLine.EmployeeGroupNoRecipient = GrEmplAppl.WhereIsTheProcessEmplGrpNo then begin
                            if GrEmplApplLine.RecipientEmplNo = GcEmplNo then begin
        #104..128
            end;
          until GrEmplAppl.Next = 0;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..99
                      if GrEmplApplLine.FindLast then begin
        #101..131
        */
        //end;


        //Unsupported feature: Code Modification on "CreateRec(PROCEDURE 1113500005)".

        //procedure CreateRec();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        LbFlag := true;
        if GvCockControl.EmployeeDateType = GvCockControl.EmployeeDateType::"Application ToDo's" then begin
          GrCockAppl.Reset;
          GrCockAppl.SetRange(GrCockAppl."Employee No.",GcEmplNo);
          GrCockAppl.SetRange(GrCockAppl.ProcessingType,GrCockAppl.ProcessingType::"Feedback Expected To Date");
          GrCockAppl.SetRange(GrCockAppl.ApplicationEmployeeNo,GrEmplAppl."Employee No.");
          GrCockAppl.SetRange(GrCockAppl.Comment,GrEmplApplLine.ActionDescr);
          if GrCockAppl.Find('-') then begin
            LbFlag := false;
          end;
        end;

        if LbFlag then begin
          LiLineNumber := 1;
          GrCockAppl.Reset;
          GrCockAppl.SetRange(GrCockAppl."Employee No.",GcEmplNo);
          if GrCockAppl.Find('+') then begin
            LiLineNumber := GrCockAppl."Line No." + 1;
          end;
          Rec.Init;
          Rec."Employee No." := GcEmplNo;
          if GvCockControl.EmployeeDateType = GvCockControl.EmployeeDateType::"Application Reminder" then begin
            Rec.ProcessingType := Rec.ProcessingType::Reminder;
          end;
          if GvCockControl.EmployeeDateType = GvCockControl.EmployeeDateType::"Application Feedback Expected To Date" then begin
            Rec.ProcessingType := Rec.ProcessingType::"Feedback Expected To Date";
          end;
          if GvCockControl.EmployeeDateType = GvCockControl.EmployeeDateType::"Application ToDo's" then begin
            Rec.ProcessingType := Rec.ProcessingType::"ToDo's";
          end;
          Rec."Line No." := LiLineNumber;
          Rec.Insert;
          Rec.ApplicationEmployeeNo := GrEmplAppl."Employee No.";
          Rec.ApplicationLineNo := GrEmplAppl."Line No.";
          Rec.ApplicationProcessNo := GrEmplAppl.ApplicationProcessNo;
          Rec.ApplicationProcessDescription := GrEmplAppl.ApplicationProcessDescription;
          Rec.ApplicationDateCheck := GdCheckDate;
          Rec.DimensionCode := GrEmplAppl.DimensionCode;
          Rec.DimensionValue := GrEmplAppl.DimensionValue;
          Rec.Comment := GrEmplAppl.Comment;
          Rec.Type := GrEmplAppl.Type;
          Rec.EntryDate := GrEmplAppl.EntryDate;
          Rec.JobAdvertNo := GrEmplAppl.JobAdvertNo;
          Rec.JobAdvertLineNo := GrEmplAppl.JobAdvertLineNo;
          Rec.SpeculativeJobDescrNo := GrEmplAppl.SpeculativeJobDescrNo;
          Rec.SpeculativeJobDescrLineNo := GrEmplAppl.SpeculativeJobDescrLineNo;
          Rec.AptitudeDegreeAssLevelNo := GrEmplAppl.AptitudeDegreeAssLevelNo;
          Rec.AptitudeDegreeAssLevelLineNo := GrEmplAppl.AptitudeDegreeAssLevelLineNo;
          Rec.OurInterestEngAssLevelNo := GrEmplAppl.OurInterestEngAssLevelNo;
          Rec.OurInterestEngAssLevelLineNo := GrEmplAppl.OurInterestEngAssLevelLineNo;
          Rec.CurrentProcessingStatus := GrEmplAppl.CurrentProcessingStatus;
          Rec.CurrentProcessingStatusPerDate := GrEmplAppl.CurrentProcessingStatusPerDate;
          Rec.WhereIsTheProcessEmplGrpNo := GrEmplAppl.WhereIsTheProcessEmplGrpNo;
          Rec.WhereIsTheProcessFromWhen := GrEmplAppl.WhereIsTheProcessFromWhen;
          Rec.CurrentTendencyAssLevelNo := GrEmplAppl.CurrentTendencyAssLevelNo;
          Rec.CurrentTendencyAssLevelLineNo := GrEmplAppl.CurrentTendencyAssLevelLineNo;
          Rec.DateReminder := GrEmplAppl.DateReminder;
          if (GvCockControl.EmployeeDateType = GvCockControl.EmployeeDateType::"Application Feedback Expected To Date") or
             (GvCockControl.EmployeeDateType = GvCockControl.EmployeeDateType::"Application ToDo's") then begin
            Rec.FeedbackExpectedToDate := GrEmplApplLine.FeedbackExpectedToDate;
            if GrEmplApplLine.Comment <> '' then begin
              Rec.Comment := GrEmplApplLine.Comment;
            end else begin
              Rec.Comment := GrEmplApplLine.ActionDescr;
            end;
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
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..16
          if GrCockAppl.FindLast then begin
        #18..66
          Rec.Modify;
        end;
        */
        //end;
}

