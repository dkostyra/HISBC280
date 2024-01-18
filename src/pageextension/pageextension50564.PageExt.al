pageextension 50564 HISpageextension50564 extends "EmployeeToDoList/TM"
{

    //Unsupported feature: Property Insertion (ApplicationArea) on ""EmployeeToDoList/TM"(Page 5056793)".


    //Unsupported feature: Property Insertion (UsageCategory) on ""EmployeeToDoList/TM"(Page 5056793)".

    layout
    {
        modify("Employee No.")
        {
            ApplicationArea = All;
        }
        modify("Line No.")
        {
            ApplicationArea = All;
        }
        modify(Name)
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
        modify(RCCockpitToDoLineNo)
        {
            ApplicationArea = All;
        }
        modify(RCCockpitToDoLineDescription)
        {
            ApplicationArea = All;
        }
        modify(RCCockpitToDoLineDescription2)
        {
            ApplicationArea = All;
        }
        modify(FinishedEmplNo)
        {
            ApplicationArea = All;
        }
        modify(FinishedEmplName)
        {
            ApplicationArea = All;
        }
        modify(Finished)
        {
            ApplicationArea = All;
        }
        modify(FinishedDate)
        {
            ApplicationArea = All;
        }
        modify(ProcessingType)
        {
            ApplicationArea = All;
        }
        modify(FromDate)
        {
            ApplicationArea = All;
        }
        modify(ToDate)
        {
            ApplicationArea = All;
        }
        modify(PropertyType)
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
        modify(PropertyDescription)
        {
            ApplicationArea = All;
        }
        modify(PropertyDescription2)
        {
            ApplicationArea = All;
        }
        modify(ToBeFinishedEmplGroupNo)
        {
            ApplicationArea = All;
        }
        modify(ToBeFinishedEmplGroupDescr)
        {

            //Unsupported feature: Property Modification (ImplicitType) on "ToBeFinishedEmplGroupDescr(Control 1000000009)".

            ApplicationArea = All;
        }
        modify(ToBeFinishedEmplNo)
        {
            ApplicationArea = All;
        }
        modify(ToBeFinishedEmplName)
        {
            ApplicationArea = All;
        }
        modify(ToBeFinishedDate)
        {
            ApplicationArea = All;
        }
        modify(ToBeFinishedTime)
        {
            ApplicationArea = All;
        }
        modify(Comment)
        {
            ApplicationArea = All;
        }
        modify(FinishedEmplGroupNo)
        {
            ApplicationArea = All;
        }
        modify(FinishedEmplGroupDescr)
        {

            //Unsupported feature: Property Modification (ImplicitType) on "FinishedEmplGroupDescr(Control 1000000015)".

            ApplicationArea = All;
        }
        modify(FinishedTime)
        {
            ApplicationArea = All;
        }
        modify(RCEmployeeDateType)
        {
            ApplicationArea = All;
        }
        modify(RCEmployeeDatePriority)
        {
            ApplicationArea = All;
        }
        modify(RCEmployeeDateCheck)
        {
            ApplicationArea = All;
        }
        modify(RCEmployeeDateYears)
        {
            ApplicationArea = All;
        }
        modify(RCEmployeeDateComment)
        {
            ApplicationArea = All;
        }
        modify(RCPropertyType)
        {
            ApplicationArea = All;
        }
        modify(RCPropertySubType)
        {
            ApplicationArea = All;
        }
        modify(RCPropertyPriority)
        {
            ApplicationArea = All;
        }
        modify(RCPropertyNo)
        {
            ApplicationArea = All;
        }
        modify(RCPropertyLineNo)
        {
            ApplicationArea = All;
        }
        modify(RCPropertyDescr)
        {
            ApplicationArea = All;
        }
        modify(RCPropertyDateCheck)
        {
            ApplicationArea = All;
        }
        modify(RCPropertyComment)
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
    }
    actions
    {
        modify(ToDos)
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }

        //Unsupported feature: Code Modification on "ToDos(Action 1000000043).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GrCockToDo.Reset;
        Clear(GfCockToDoList);
        GfCockToDoList.SetTableView(GrCockToDo);
        GfCockToDoList.LookupMode(true);
        if GfCockToDoList.RunModal = ACTION::LookupOK then begin
          GfCockToDoList.GetRecord(GrCockToDo);
          GrCockToDoLine.Reset;
          GrCockToDoLine.SetRange(GrCockToDoLine.CockpitToDoNo,GrCockToDo."No.");
          if GrCockToDoLine.Find('-') then begin
            repeat
              LiLineNumber := 1;
              GrEmplToDo.Reset;
              GrEmplToDo.SetRange(GrEmplToDo."Employee No.",Rec."Employee No.");
              if GrEmplToDo.Find('+') then begin
                LiLineNumber := GrEmplToDo."Line No." + 1;
                GrEmplToDo.Reset;
                GrEmplToDo.Init;
                GrEmplToDo."Employee No." := Rec."Employee No.";
                GrEmplToDo."Line No." := LiLineNumber;
                GrEmplToDo.Insert;
                GrEmplToDo.CockpitToDoNo := GrCockToDoLine.CockpitToDoNo;
                GrEmplToDo.RCCockpitToDoLineNo := GrCockToDoLine.LineNo;
                GrEmplToDo.RCCockpitToDoLineDescription := GrCockToDoLine.Description;
                GrEmplToDo.RCCockpitToDoLineDescription2 := GrCockToDoLine.Description2;
                GrEmplToDo.Modify(true);
              end else begin
                GrEmplToDo.Reset;
                GrEmplToDo.Init;
                GrEmplToDo."Employee No." := Rec."Employee No.";
                GrEmplToDo."Line No." := 1;
                GrEmplToDo.Insert;
                GrEmplToDo.CockpitToDoNo := GrCockToDoLine.CockpitToDoNo;
                GrEmplToDo.RCCockpitToDoLineNo := GrCockToDoLine.LineNo;
                GrEmplToDo.RCCockpitToDoLineDescription := GrCockToDoLine.Description;
                GrEmplToDo.RCCockpitToDoLineDescription2 := GrCockToDoLine.Description2;
                GrEmplToDo.Modify(true);
              end;
            until GrCockToDoLine.Next = 0;
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if Rec."Employee No." <> '' then begin
          GrCockToDo.Reset;
          Clear(GfCockToDoList);
          GfCockToDoList.SetTableView(GrCockToDo);
          GfCockToDoList.LookupMode(true);
          if GfCockToDoList.RunModal = ACTION::LookupOK then begin
            GfCockToDoList.GetRecord(GrCockToDo);
            GrCockToDoLine.Reset;
            GrCockToDoLine.SetRange(GrCockToDoLine.CockpitToDoNo,GrCockToDo."No.");
            if GrCockToDoLine.Find('-') then begin
              repeat
                LiLineNumber := 1;
                GrEmplToDo.Reset;
                GrEmplToDo.SetRange(GrEmplToDo."Employee No.",Rec."Employee No.");
                if GrEmplToDo.FindLast then begin
                  LiLineNumber := GrEmplToDo."Line No." + 1;
                  GrEmplToDo.Reset;
                  GrEmplToDo.Init;
                  GrEmplToDo."Employee No." := Rec."Employee No.";
                  GrEmplToDo."Line No." := LiLineNumber;
                  GrEmplToDo.Insert;
                  GrEmplToDo.CockpitToDoNo := GrCockToDoLine.CockpitToDoNo;
                  GrEmplToDo.RCCockpitToDoLineNo := GrCockToDoLine.LineNo;
                  GrEmplToDo.RCCockpitToDoLineDescription := GrCockToDoLine.Description;
                  GrEmplToDo.RCCockpitToDoLineDescription2 := GrCockToDoLine.Description2;
                  GrEmplToDo.Modify(true);
                end else begin
                  GrEmplToDo.Reset;
                  GrEmplToDo.Init;
                  GrEmplToDo."Employee No." := Rec."Employee No.";
                  GrEmplToDo."Line No." := 1;
                  GrEmplToDo.Insert;
                  GrEmplToDo.CockpitToDoNo := GrCockToDoLine.CockpitToDoNo;
                  GrEmplToDo.RCCockpitToDoLineNo := GrCockToDoLine.LineNo;
                  GrEmplToDo.RCCockpitToDoLineDescription := GrCockToDoLine.Description;
                  GrEmplToDo.RCCockpitToDoLineDescription2 := GrCockToDoLine.Description2;
                  GrEmplToDo.Modify(true);
                end;
              until GrCockToDoLine.Next = 0;
            end;
          end;
        end else begin
          Message(TgError002);
        end;
        */
        //end;
    }

    var
        GuStdServices: Codeunit "StandardServices/T";

    var
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;

    var
        TgError002: Label 'You have to select a record with a valid Employee-No.';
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
        GuApplServices.TMUserAccessCheck('P5056793');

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

