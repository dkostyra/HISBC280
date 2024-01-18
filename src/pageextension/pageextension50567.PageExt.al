pageextension 50567 HISpageextension50567 extends "Absences Appl. Matrix/T"
{
    Caption = 'Absences Appl. Matrix';
    layout
    {
        modify(Control1)
        {
            Visible = false;
        }
        modify("No.")
        {
            Visible = false;
        }
        modify(Name)
        {
            Visible = false;
        }
        modify(Field1)
        {
            Visible = false;
        }
        modify(Field2)
        {
            Visible = false;
        }
        modify(Field3)
        {
            Visible = false;
        }
        modify(Field4)
        {
            Visible = false;
        }
        modify(Field5)
        {
            Visible = false;
        }
        modify(Field6)
        {
            Visible = false;
        }
        modify(Field7)
        {
            Visible = false;
        }
        modify(Field8)
        {
            Visible = false;
        }
        modify(Field9)
        {
            Visible = false;
        }
        modify(Field10)
        {
            Visible = false;
        }
        modify(Field11)
        {
            Visible = false;
        }
        modify(Field12)
        {
            Visible = false;
        }
        modify(Field13)
        {
            Visible = false;
        }
        modify(Field14)
        {
            Visible = false;
        }
        modify(Field15)
        {
            Visible = false;
        }
        modify(Field16)
        {
            Visible = false;
        }
        modify(Field17)
        {
            Visible = false;
        }
        modify(Field18)
        {
            Visible = false;
        }
        modify(Field19)
        {
            Visible = false;
        }
        modify(Field20)
        {
            Visible = false;
        }
        modify(Field21)
        {
            Visible = false;
        }
        modify(Field22)
        {
            Visible = false;
        }
        modify(Field23)
        {
            Visible = false;
        }
        modify(Field24)
        {
            Visible = false;
        }
        modify(Field25)
        {
            Visible = false;
        }
        modify(Field26)
        {
            Visible = false;
        }
        modify(Field27)
        {
            Visible = false;
        }
        modify(Field28)
        {
            Visible = false;
        }
        modify(Field29)
        {
            Visible = false;
        }
        modify(Field30)
        {
            Visible = false;
        }
        modify(Field31)
        {
            Visible = false;
        }
        modify(Field32)
        {
            Visible = false;
        }
        addfirst(Content)
        {
            usercontrol(AddIn; "Tempras.TV.JS.AbsentDaysMatrix")
            {
                ApplicationArea = All;
            }
        }
    }
    actions
    {
        modify("<Action1113500021>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action1113500020>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action1113500025>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action1113500016>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }


        //Unsupported feature: Code Modification on ""<Action1113500021>"(Action 1000000003).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GdDate := GdDate - 31;
        Calculate;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        GdDate := GdDate - 31;
        MatrixCreate;
        */
        //end;


        //Unsupported feature: Code Modification on ""<Action1113500020>"(Action 1000000002).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GdDate := GdDate - 7;
        Calculate;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        GdDate := GdDate - 7;
        MatrixCreate;
        */
        //end;


        //Unsupported feature: Code Modification on ""<Action1113500025>"(Action 1000000001).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GdDate := GdDate + 7;
        Calculate;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        GdDate := GdDate + 7;
        MatrixCreate;
        */
        //end;


        //Unsupported feature: Code Modification on ""<Action1113500016>"(Action 1000000000).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GdDate := GdDate + 31;
        Calculate;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        GdDate := GdDate + 31;
        MatrixCreate;
        */
        //end;
    }


    //Unsupported feature: Property Modification (Subtype) on "GrUserLine(Variable 1113500008)".

    //var
    //>>>> ORIGINAL VALUE:
    //GrUserLine : "User Line/T";
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GrUserLine : "User Line Vol.1/T";
    //Variable type has not been exported.

    var
        GuStdServices: Codeunit "StandardServices/T";

    var
        GrEmployee: Record "Employee/T";

    var
        GrTimePlan: Record "Time Planning/T";
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;

    var
        GcDivisionNo: Code[10];
        TgField001: Label 'Employee No.';
        TgField002: Label 'Name';
        TgField003: Label 'PH';
        TgError999: Label 'Modifying not allowed for this user';
        "*** AddIn ***": Integer;
        lLanguageHelper: DotNet LanguageHelper2;
        lColumnHelper: DotNet ColumnHelper;
        lRowHelper: DotNet RowHelper;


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
        GrSetup.Get('1');
        GrSetup2.Get('1');

        if GrSetup2."GE/Filter Subform AT-Workflow" =
           GrSetup2."GE/Filter Subform AT-Workflow"::"User-Administration" then begin
          EmployeeFilter;
        end;

        GdDate := Today;
        MATRIX_CurrentNoOfMatrixColumn := ArrayLen(MATRIX_CaptionSet);

        FilterGroup(4);
        Rec.SetRange(Rec."All Modules Inactive",false);
        Rec.SetRange(Rec."Employee Planning Inactive",false);
        FilterGroup(0);

        GiI := 0;
        while GiI < MATRIX_CurrentNoOfMatrixColumn do begin
          GiI := GiI + 1;
          MATRIX_CaptionSet[GiI] := Format(GdDate + (GiI - 1));
          MATRIX_ColumnData[GiI] := GdDate + (GiI - 1);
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

        #1..3
        GdDate := Today;
        */
        //end;

    trigger ControlAddInReady()
    begin
        MatrixCreate;
    end;

    trigger ControlAddInResize()
    begin
    end;

    trigger CellClicked(index: Integer; data: Text)
    begin
    end;

    //Unsupported feature: Parameter Insertion (Parameter: PcDivisionNo) (ParameterCollection) on "SetDateFilter(PROCEDURE 1140001)".



    //Unsupported feature: Code Modification on "SetDateFilter(PROCEDURE 1140001)".

    //procedure SetDateFilter();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    if PdDate = 0D then begin
      exit;
    end;
    if PdDate = 20010101D then begin
      PdDate := Today;
    end;

    GdDate := PdDate;
    Calculate;
    CurrPage.Update(false);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    GcDivisionNo := PcDivisionNo;

    #1..8
    MatrixCreate;
    */
    //end;

    procedure MatrixCreate()
    var
        LiWeekday: Integer;
        LbmWorkdays: array[7] of Boolean;
        LdDate: Date;
        LtText: Text[30];
        LiColor: Integer;
        LbLoop: Boolean;
    begin
        //MatrixCreate

        CurrPage.AddIn.Init();

        LbmWorkdays[1] := true;
        LbmWorkdays[2] := true;
        LbmWorkdays[3] := true;
        LbmWorkdays[4] := true;
        LbmWorkdays[5] := true;
        LbmWorkdays[6] := false;
        LbmWorkdays[7] := false;
        if GrSetup2."GE/Control Working Days" then begin
            LbmWorkdays[1] := GrSetup2."GE/Monday Working Day";
            LbmWorkdays[2] := GrSetup2."GE/Tuesday Working Day";
            LbmWorkdays[3] := GrSetup2."GE/Wednesday Working Day";
            LbmWorkdays[4] := GrSetup2."GE/Thursday Working Day";
            LbmWorkdays[5] := GrSetup2."GE/Friday Working Day";
            LbmWorkdays[6] := GrSetup2."GE/Saturday Working Day";
            LbmWorkdays[7] := GrSetup2."GE/Sunday Working Day";
        end;

        lColumnHelper := lColumnHelper.ColumnHelper();
        lColumnHelper.Add(TgField001, '');
        lColumnHelper.Add(TgField002, '');

        LdDate := GdDate;
        repeat
            LtText := '';
            LiColor := 0;

            LtText := Format(LdDate);
            LiWeekday := GuStdServices.TvWeekDay(LdDate);
            if not LbmWorkdays[LiWeekday] then begin
                LiColor := 8421504;
            end;

            GrCalendar.Reset;
            GrCalendar.SetRange(GrCalendar."State No.", GrSetup."GE/State No.");
            GrCalendar.SetRange(GrCalendar."Current Date", LdDate);
            if GrCalendar.Find('-') then begin
                repeat
                    if GrCalendar."TA No. Public Holiday" <> '' then begin
                        if GrTimeAcc.Get(GrCalendar."TA No. Public Holiday") then begin
                            LtText := TgField003 + ' ' + LtText;
                            LiColor := 255;
                        end;
                    end;
                until GrCalendar.Next = 0;
            end;

            if LiColor > 0 then begin
                lColumnHelper.Add(LtText, GetColor(LiColor));
            end else begin
                lColumnHelper.Add(LtText, '');
            end;

            LdDate := LdDate + 1;
        until LdDate > (GdDate + 30);

        CurrPage.AddIn.CreateColumns(lColumnHelper.Get());

        lRowHelper := lRowHelper.RowHelper();

        GrEmployee.Reset;
        GrEmployee.SetFilter(GrEmployee."Employment Date", '%1|<=%2', 0D, GdDate + 30);
        GrEmployee.SetFilter(GrEmployee."Leaving Date", '%1|>=%2', 0D, GdDate);
        GrEmployee.SetRange("All Modules Inactive", false);
        GrEmployee.SetRange("Employee Planning Inactive", false);
        if GrEmployee.Find('-') then begin
            repeat
                LbLoop := false;
                if GrSetup2."GE/Filter Subform AT-Workflow" = GrSetup2."GE/Filter Subform AT-Workflow"::"User-Administration" then begin
                    if not GuStdServices.TvUserCheck(GrEmployee, false) then begin
                        LbLoop := true;
                    end;
                end else begin
                    if GrEmployee."Division No." <> GcDivisionNo then begin
                        LbLoop := true;
                    end;
                    if GcDivisionNo = '' then begin
                        LbLoop := true;
                    end;
                end;

                if not LbLoop then begin
                    lRowHelper.NewRow();
                    lRowHelper.AddColumn(GrEmployee."No.", '');
                    lRowHelper.AddColumn(GrEmployee.Name, '');

                    LdDate := GdDate;
                    repeat
                        LtText := '';
                        LiColor := 0;

                        if GrTimePlan.Get(GrEmployee."No.", LdDate) then begin
                            if (GrTimePlan."TA No. Absent Day 1" <> '') and (GrTimePlan."TA No. Absent Day 2" = '') then begin
                                if GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 1") then begin
                                    if GrTimeAcc."Absent Day anonymous Active" then begin
                                        LtText := 'XXX / -';
                                    end else begin
                                        LtText := GrTimeAcc."Description 2" + ' / -';
                                        LiColor := GrTimeAcc."Color Value Employee Planning";
                                    end;
                                end;
                            end else begin
                                if (GrTimePlan."TA No. Absent Day 1" = '') and (GrTimePlan."TA No. Absent Day 2" <> '') then begin
                                    if GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 2") then begin
                                        if GrTimeAcc."Absent Day anonymous Active" then begin
                                            LtText := '- / XXX';
                                        end else begin
                                            LtText := '- / ' + GrTimeAcc."Description 2";
                                            LiColor := GrTimeAcc."Color Value Employee Planning";
                                        end;
                                    end;
                                end else begin
                                    if (GrTimePlan."TA No. Absent Day 1" <> '') and (GrTimePlan."TA No. Absent Day 2" <> '') then begin
                                        if (GrTimePlan."TA No. Absent Day 1" = GrTimePlan."TA No. Absent Day 2") then begin
                                            if GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 1") then begin
                                                if GrTimeAcc."Absent Day anonymous Active" then begin
                                                    LtText := 'XXXXXXXXXX';
                                                end else begin
                                                    LtText := GrTimeAcc."Description 2";
                                                    LiColor := GrTimeAcc."Color Value Employee Planning";
                                                end;
                                            end;
                                        end else begin
                                            if GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 1") then begin
                                                if GrTimeAcc."Absent Day anonymous Active" then begin
                                                    LtText := LtText + 'XXX / ';
                                                end else begin
                                                    LtText := LtText + GrTimeAcc."Description 2" + ' / ';
                                                    LiColor := GrTimeAcc."Color Value Employee Planning";
                                                end;
                                            end;
                                            if GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 2") then begin
                                                if GrTimeAcc."Absent Day anonymous Active" then begin
                                                    LtText := LtText + ' / XXX';
                                                end else begin
                                                    LtText := LtText + GrTimeAcc."Description 2";
                                                    LiColor := GrTimeAcc."Color Value Employee Planning";
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;

                        if LiColor > 0 then begin
                            lRowHelper.AddColumn(LtText, GetColor(LiColor));
                        end else begin
                            lRowHelper.AddColumn(LtText, '');
                        end;

                        LdDate := LdDate + 1;
                    until LdDate > (GdDate + 30);
                end;
            until GrEmployee.Next = 0;
        end;

        CurrPage.AddIn.CreateRows(lRowHelper.Get());
        CurrPage.AddIn.CreateTable();
    end;

    procedure GetColor(PiColor: Integer): Text[7]
    begin
        //GetColor

        case PiColor of
            // rot
            255:
                exit('#E47070');
                // dunkelrot
            128:
                exit('#DA3838');
                // blau
            16711680:
                exit('#70BDE4');
                // dunkelblau
            8388608:
                exit('#3838DA');
                // grn
            65280:
                exit('#70E470');
                // dunkelgrün
            32768:
                exit('#38DA38');
                // gelb
            65535:
                exit('#D8DA38');
                // türkis
            8421376:
                exit('#70E3E4');
                // violett
            16711935:
                exit('#E470E3');
                // lila
            8388736:
                exit('#BD70E4');
                // grau
            8421504:
                exit('#AAAAAA');
                // default
            0:
                exit('');
        end;
    end;

    //Unsupported feature: Property Deletion (Editable).


    //Unsupported feature: Property Deletion (InsertAllowed).


    //Unsupported feature: Property Deletion (DeleteAllowed).


    //Unsupported feature: Property Deletion (ModifyAllowed).


    //Unsupported feature: Property Deletion (SourceTable).

}

