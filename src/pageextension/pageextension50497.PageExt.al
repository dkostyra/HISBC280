pageextension 50497 HISpageextension50497 extends "EmployeePropertyGenerator/TM"
{

    //Unsupported feature: Property Insertion (ApplicationArea) on ""EmployeePropertyGenerator/TM"(Page 5056726)".


    //Unsupported feature: Property Insertion (UsageCategory) on ""EmployeePropertyGenerator/TM"(Page 5056726)".

    layout
    {
        modify(Password)
        {
            ApplicationArea = All;
        }
        modify(GcDimensionCode)
        {
            ApplicationArea = All;
        }
        modify(GcDimensionValue)
        {
            ApplicationArea = All;
        }
        modify(GtFilterEmployee)
        {
            ApplicationArea = All;
        }
        modify(GbProcStatus)
        {
            ApplicationArea = All;
        }
        modify(GbInclAllModDea)
        {
            ApplicationArea = All;
        }
        modify(GcPropertyNo)
        {
            ApplicationArea = All;
        }
        modify(GiPropertyLineNo)
        {
            ApplicationArea = All;
        }
        modify(GdFrDate)
        {
            ApplicationArea = All;
        }
        modify(GdToDate)
        {
            ApplicationArea = All;
        }
        modify(GoFunction)
        {
            ApplicationArea = All;
        }

        //Unsupported feature: Code Modification on "GtFilterEmployee(Control 1000000007).OnLookup".

        //trigger OnLookup(var Text: Text): Boolean
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GuStdServices.TvMultiUserCheck then begin
          LiCount := 0;
          GvEmployee.Reset;
          if GvEmployee.Find('-') then begin
            repeat
              GvEmployee.DeleteAll;
            until GvEmployee.Next = 0;
          end;
          GrEmployee1.Reset;
          GrEmployee1.SetRange(GrEmployee1."All Modules Inactive",false);
        #11..44
            end;
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..4
            GvEmployee.DeleteAll;
        #8..47
        */
        //end;
    }
    actions
    {
        modify(Start)
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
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
        GuApplServices.TMUserAccessCheck('P5056726');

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


        //Unsupported feature: Code Modification on "EmployeePropertyGenerate(PROCEDURE 5)".

        //procedure EmployeePropertyGenerate();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GwWindowGenerate.Open(TgField001 + TgField002);

        Rec.Reset;
        #4..32
                    LiLineNumber := 1;
                    GrEmplControlAdditive.Reset;
                    GrEmplControlAdditive.SetRange(GrEmplControlAdditive."Employee No.",Rec."No.");
                    if GrEmplControlAdditive.Find('+') then begin
                      LiLineNumber := GrEmplControlAdditive."Line No." + 1;
                    end;
                    GrEmplControlAdditive.Reset;
        #40..55
                  LiLineNumber := 1;
                  GrEmplControl.Reset;
                  GrEmplControl.SetRange(GrEmplControl."Employee No.",Rec."No.");
                  if GrEmplControl.Find('+') then begin
                    LiLineNumber := GrEmplControl."Line No." + 1;
                  end;
                  GrEmplControl.Reset;
        #63..80
                  GrEmplControlAdditive.SetRange(GrEmplControlAdditive.PropertyNo,GcPropertyNo);
                  GrEmplControlAdditive.SetRange(GrEmplControlAdditive.PropertyLineNo,GiPropertyLineNo);
                  if GrEmplControlAdditive.Find('-') then begin
                    repeat
                      GrEmplControlAdditive.DeleteAll;
                    until GrEmplControlAdditive.Next = 0;
                  end;
                end;
                GrEmplControl.Reset;
                GrEmplControl.SetRange(GrEmplControl."Employee No.",Rec."No.");
                GrEmplControl.SetRange(GrEmplControl.PropertyNo,GcPropertyNo);
                GrEmplControl.SetRange(GrEmplControl.PropertyLineNo,GiPropertyLineNo);
                if GrEmplControl.Find('-') then begin
                  repeat
                    GrEmplControl.DeleteAll;
                  until GrEmplControl.Next = 0;
                end;
              end;
            end;
          until Rec.Next = 0;
        end;

        GwWindowGenerate.Close();
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..35
                    if GrEmplControlAdditive.FindLast then begin
        #37..58
                  if GrEmplControl.FindLast then begin
        #60..83
                    GrEmplControlAdditive.DeleteAll;
        #87..93
                  GrEmplControl.DeleteAll;
        #97..103
        */
        //end;
}

