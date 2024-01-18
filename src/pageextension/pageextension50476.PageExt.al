pageextension 50476 HISpageextension50476 extends "EmployeeAssessmentCard/TM"
{
    layout
    {
        modify("Employee No.")
        {
            ApplicationArea = All;
        }
        modify(Name)
        {
            ApplicationArea = All;
        }
        modify(EmployeeCGPGroupList)
        {
            ApplicationArea = All;
        }
        modify("<EmployeeCGPGroupSub/TM>")
        {
            ApplicationArea = All;
        }
        modify(EmployeePropGroupList)
        {
            ApplicationArea = All;
        }
        modify("<EmployeePropGroupSub/TM>")
        {
            ApplicationArea = All;
        }
    }
    actions
    {
        modify("<Action1113500106>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action4511113500182>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action4511113500183>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action1113500252>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action1000000002>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action1000000001>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action4511113500184>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action16>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action1000000006>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }

        //Unsupported feature: Code Modification on ""<Action16>"(Action 1000000014).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if Confirm(TgText002,false) then begin
          if Rec."Employee No." <> '' then begin
            Clear(GfCopyTo);
        #4..51
                          LiLineNumber := 1;
                          GrEmplControl.Reset;
                          GrEmplControl.SetRange(GrEmplControl."Employee No.",GrEmplCGPGroup1."Employee No.");
                          if GrEmplControl.Find('+') then begin
                            LiLineNumber := GrEmplControl."Line No." + 1;
                          end;
                          GrEmplControl.Reset;
        #59..100
                    GrEmplCGPGroup1.Reset;
                    GrEmplCGPGroup1.SetRange(GrEmplCGPGroup1."Employee No.",GfCopyTo.CopyBack);
                    if GrEmplCGPGroup1.Find('-') then begin
                      repeat
                        GrEmplCGPGroup1.DeleteAll;
                      until GrEmplCGPGroup1.Next = 0;
                    end;
                    GrEmplCGPGroupLine1.Reset;
                    GrEmplCGPGroupLine1.SetRange(GrEmplCGPGroupLine1."Employee No.",GfCopyTo.CopyBack);
                    if GrEmplCGPGroupLine1.Find('-') then begin
                      repeat
                        GrEmplCGPGroupLine1.DeleteAll;
                      until GrEmplCGPGroupLine1.Next = 0;
                    end;
                    GrEmplCGPGroup.Reset;
                    GrEmplCGPGroup.SetRange(GrEmplCGPGroup."Employee No.",Rec."Employee No.");
        #117..139
                          LiLineNumber := 1;
                          GrEmplControl.Reset;
                          GrEmplControl.SetRange(GrEmplControl."Employee No.",GrEmplPropGroup1."Employee No.");
                          if GrEmplControl.Find('+') then begin
                            LiLineNumber := GrEmplControl."Line No." + 1;
                          end;
                          GrEmplControl.Reset;
        #147..163
                    GrEmplPropGroup1.Reset;
                    GrEmplPropGroup1.SetRange(GrEmplPropGroup1."Employee No.",GfCopyTo.CopyBack);
                    if GrEmplPropGroup1.Find('-') then begin
                      repeat
                        GrEmplPropGroup1.DeleteAll;
                      until GrEmplPropGroup1.Next = 0;
                    end;
                    GrEmplPropGroupLine1.Reset;
                    GrEmplPropGroupLine1.SetRange(GrEmplPropGroupLine1."Employee No.",GfCopyTo.CopyBack);
                    if GrEmplPropGroupLine1.Find('-') then begin
                      repeat
                        GrEmplPropGroupLine1.DeleteAll;
                      until GrEmplPropGroupLine1.Next = 0;
                    end;
                    GrEmplPropGroup.Reset;
                    GrEmplPropGroup.SetRange(GrEmplPropGroup."Employee No.",Rec."Employee No.");
        #180..203
            end;
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..54
                          if GrEmplControl.FindLast then begin
        #56..103
                      GrEmplCGPGroup1.DeleteAll;
        #107..110
                      GrEmplCGPGroupLine1.DeleteAll;
        #114..142
                          if GrEmplControl.FindLast then begin
        #144..166
                      GrEmplPropGroup1.DeleteAll;
        #170..173
                      GrEmplPropGroupLine1.DeleteAll;
        #177..206
        */
        //end;
    }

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
        GuApplServices.TMUserAccessCheck('P5056705');

        GrSetupTM.Get('1');

        #5..54
        end;

        GtAssessmentDeviating := '||||||||||';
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
        #2..57
        */
        //end;
}

