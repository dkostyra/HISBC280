pageextension 50506 HISpageextension50506 extends "CockpitControlCard/TM"
{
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
        modify(Description2)
        {
            ApplicationArea = All;
        }
        modify(EmployeeDateType)
        {
            ApplicationArea = All;
        }
        modify(PropertyProcessing)
        {
            ApplicationArea = All;
        }
        modify(PropertySubType)
        {
            ApplicationArea = All;
        }
        modify(EmployeeDatePriority)
        {
            ApplicationArea = All;
        }
        modify(BirthdayProcessing)
        {
            ApplicationArea = All;
        }
        modify(JubileeType)
        {
            ApplicationArea = All;
        }
        modify(JubileeNumberYears1)
        {
            ApplicationArea = All;
        }
        modify(JubileeNumberYears2)
        {
            ApplicationArea = All;
        }
        modify(JubileeNumberYears3)
        {
            ApplicationArea = All;
        }
        modify(JubileeNumberYears4)
        {
            ApplicationArea = All;
        }
        modify(JubileeNumberYears5)
        {
            ApplicationArea = All;
        }
        modify(JubileeNumberYears6)
        {
            ApplicationArea = All;
        }
        modify(PropertyAll)
        {
            ApplicationArea = All;
        }
        modify(PropertyType)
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
        modify(PropertyPriority)
        {
            ApplicationArea = All;
        }
        modify(IndividualDateYearlyChecked)
        {
            ApplicationArea = All;
        }
        modify(ProcessingToday)
        {
            ApplicationArea = All;
        }
        modify(ProcessingPastInterval3From)
        {
            ApplicationArea = All;
        }
        modify(ProcessingPastInterval3To)
        {
            ApplicationArea = All;
        }
        modify(ProcessingPastInterval2From)
        {
            ApplicationArea = All;
        }
        modify(ProcessingPastInterval2To)
        {
            ApplicationArea = All;
        }
        modify(ProcessingPastInterval1From)
        {
            ApplicationArea = All;
        }
        modify(ProcessingPastInterval1To)
        {
            ApplicationArea = All;
        }
        modify(ProcessingFutureInterval1From)
        {
            ApplicationArea = All;
        }
        modify(ProcessingFutureInterval1To)
        {
            ApplicationArea = All;
        }
        modify(ProcessingFutureInterval2From)
        {
            ApplicationArea = All;
        }
        modify(ProcessingFutureInterval2To)
        {
            ApplicationArea = All;
        }
        modify(ProcessingFutureInterval3From)
        {
            ApplicationArea = All;
        }
        modify(ProcessingFutureInterval3To)
        {
            ApplicationArea = All;
        }
        modify(CockpitToDoNo)
        {
            ApplicationArea = All;
        }
        modify(CockpitToDoDescr)
        {
            ApplicationArea = All;
        }
        modify(RecordDateModify)
        {
            ApplicationArea = All;
        }
        modify(RecordTimeModify)
        {
            ApplicationArea = All;
        }
        modify(RecordUserNoModify)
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
    actions
    {
        modify("<Action4511113500182>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action20>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action21>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }

        //Unsupported feature: Code Modification on ""<Action4511113500182>"(Action 1000000025).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if Rec."No." <> '' then begin
          if not Confirm(TgText003,false) then begin
            exit;
        #4..9
            LiLineNo := 1;
            GrSetupCockLine.Reset;
            GrSetupCockLine.SetRange(GrSetupCockLine."Setup No.",'1');
            if GrSetupCockLine.Find('+') then begin
              LiLineNo := GrSetupCockLine."Line No." + 1;
            end;
            GrSetupCockLine.Init;
        #17..30
                LiLineNo := 1;
                GrUserCockLine.Reset;
                GrUserCockLine.SetRange(GrUserCockLine."User No.",GrUserLineTM."User No.");
                if GrUserCockLine.Find('+') then begin
                  LiLineNo := GrUserCockLine."Line No." + 1;
                end;
                GrUserCockLine.Init;
        #38..43
            until GrUserLineTM.Next = 0;
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..12
            if GrSetupCockLine.FindLast then begin
        #14..33
                if GrUserCockLine.FindLast then begin
        #35..46
        */
        //end;


        //Unsupported feature: Code Modification on ""<Action20>"(Action 1113500085).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GiRecordCounter := 0;
        GcUserID := UpperCase(UserId);
        if GcUserID = '' then
          GcUserID := '4711';

        GrVarRec.Reset;
        if GrVarRec.Find('-') then begin
          repeat
            GrVarRec.DeleteAll;
          until GrVarRec.Next = 0;
        end;

        GrSetupCockLine.Reset;
        #14..24
        end else begin
          Message(TgText001);
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..7
          GrVarRec.DeleteAll;
        #11..27
        */
        //end;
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
        GuApplServices.TMUserAccessCheck('P5056735');

        GrSetupTM.Get('1');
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

        GrSetupTM.Get('1');
        */
        //end;
}

