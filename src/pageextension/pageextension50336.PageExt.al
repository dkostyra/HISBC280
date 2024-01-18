pageextension 50336 HISpageextension50336 extends "EmployeeControlSub/TM"
{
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
        modify(JobStatusType)
        {
            ApplicationArea = All;
        }
        modify(DimensionFromDate1)
        {
            ApplicationArea = All;
        }
        modify(DimensionToDate1)
        {
            ApplicationArea = All;
        }
        modify(DimensionCode1)
        {
            ApplicationArea = All;
        }
        modify(DimensionValue1)
        {
            ApplicationArea = All;
        }
        modify(DimensionValueDescription1)
        {
            ApplicationArea = All;
        }
        modify(Comment)
        {
            ApplicationArea = All;
        }
        modify(DateOfEntry)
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
        modify("<Action1113500166>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action1113500167>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action1113500168>")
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


        //Unsupported feature: Code Modification on "OnDeleteRecord".

        //trigger OnDeleteRecord(): Boolean
        //>>>> ORIGINAL CODE:
        //begin
        /*
        LbExit := false;
        if UpperCase(UserId) <> '' then begin
          GrUserLineTM.Reset;
        #4..183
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

        #1..186
        */
        //end;


        //Unsupported feature: Code Modification on "OnInsertRecord".

        //trigger OnInsertRecord(BelowxRec: Boolean): Boolean
        //>>>> ORIGINAL CODE:
        //begin
        /*
        LbExit := false;
        if UpperCase(UserId) <> '' then begin
          GrUserLineTM.Reset;
        #4..187
        LiLineNumber := 1;
        GrEmplControl.Reset;
        GrEmplControl.SetRange(GrEmplControl."Employee No.",Rec."Employee No.");
        if GrEmplControl.Find('+') then begin
          LiLineNumber := GrEmplControl."Line No." + 1;
        end;
        Rec."Line No." := LiLineNumber;
        #195..205
            end;
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..190
        if GrEmplControl.FindLast then begin
        #192..208
        */
        //end;


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GrSetupTM.Get('1');

        Rec.Reset;
        #4..47
            end;
          end;
        end;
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

        #1..50
        */
        //end;
}

