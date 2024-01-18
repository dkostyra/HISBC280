page 5056848 "HISQualification Matrix/TM"
{
    ApplicationArea = All;
    Caption = 'Qualification Matrix';
    DataCaptionExpression = '';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Card;
    SourceTable = "Variable Structure Form/T";
    SourceTableTemporary = true;
    UsageCategory = ReportsAndAnalysis;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("<GdDate>"; GdDate)
                {
                    ApplicationArea = All;
                    Caption = 'Check-Date';
                }
                field(GcPropGroup; GcPropGroup)
                {
                    ApplicationArea = All;
                    Caption = 'Property Group';
                    TableRelation = "PropertyGroup/TM";
                }
                field(GtFilterEmployee; GtFilterEmployee)
                {
                    ApplicationArea = All;
                    Caption = 'Employee Filter';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        LiCount: Integer;
                        LbFlag: Boolean;
                        LcEmplNo: Code[20];
                    begin
                        Clear(GfEmployeeList1TM);
                        GfEmployeeList1TM.Def(false, true, false, false);
                        GfEmployeeList1TM.LookupMode(true);
                        if GfEmployeeList1TM.RunModal = ACTION::LookupOK then begin
                            GfEmployeeList1TM.GetRecord(GrEmployee);
                            GtFilterEmployee := GrEmployee."No.";
                        end;
                    end;
                }
                field(GcDimensionCode; GcDimensionCode)
                {
                    ApplicationArea = All;
                    Caption = 'Dimension Code';
                    TableRelation = "DimensionCode/TM"."No.";

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        LiCount: Integer;
                        LbFlag: Boolean;
                        LcEmplNo: Code[20];
                    begin
                        GrDimCode.Reset;
                        Clear(GfDimCodeList);
                        GfDimCodeList.SetTableView(GrDimCode);
                        GfDimCodeList.LookupMode(true);
                        if GfDimCodeList.RunModal = ACTION::LookupOK then begin
                            GfDimCodeList.GetRecord(GrDimCode);
                            GcDimensionCode := GrDimCode."No.";
                        end;
                    end;
                }
                field(GcDimensionValue; GcDimensionValue)
                {
                    ApplicationArea = All;
                    Caption = 'Dimension Value';

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        GrDimValue.Reset;
                        if GcDimensionCode <> '' then begin
                            GrDimValue.SetRange(GrDimValue.DimensionCode, GcDimensionCode);
                        end;
                        if not GrSetupTM.LookupInclDimensionBlocked then begin
                            GrDimValue.SetRange(GrDimValue.DimensionBlocked, false);
                        end;
                        Clear(GfDimValueList);
                        GfDimValueList.SetTableView(GrDimValue);
                        GfDimValueList.LookupMode(true);
                        if GfDimValueList.RunModal = ACTION::LookupOK then begin
                            GfDimValueList.GetRecord(GrDimValue);
                            GcDimensionCode := GrDimValue.DimensionCode;
                            GcDimensionValue := GrDimValue.DimensionValue;
                        end;
                    end;
                }
                field(GbProcStatus; GoProcStatus)
                {
                    ApplicationArea = All;
                    Caption = 'Processing Status';
                }
                field(GbInclInactive; GbInclInactive)
                {
                    ApplicationArea = All;
                    Caption = 'Inclusive Inactive Employees';
                }
            }
            repeater(TableVarSatz)
            {
                Enabled = false;
                field("Code 2"; "Code 2")
                {
                    ApplicationArea = All;
                    Caption = 'Employee No.';
                }
                field("Longtext 1"; "Longtext 1")
                {
                    ApplicationArea = All;
                    Caption = 'Name';
                }
                field("Shorttext 1"; "Shorttext 1")
                {
                    ApplicationArea = All;
                    CaptionClass = '3,' + GtmShorttextCaption[1];
                    Caption = '.';
                    Style = Standard;
                    StyleExpr = GtStyle1;
                    Visible = GbVisibleDecimal1;
                }
                field("Shorttext 2"; "Shorttext 2")
                {
                    ApplicationArea = All;
                    CaptionClass = '3,' + GtmShorttextCaption[2];
                    Caption = '.';
                    Style = Standard;
                    StyleExpr = GtStyle2;
                    Visible = GbVisibleDecimal2;
                }
                field("Shorttext 3"; "Shorttext 3")
                {
                    ApplicationArea = All;
                    CaptionClass = '3,' + GtmShorttextCaption[3];
                    Caption = '.';
                    Numeric = true;
                    Style = Standard;
                    StyleExpr = GtStyle3;
                    Visible = GbVisibleDecimal3;
                }
                field("Shorttext 4"; "Shorttext 4")
                {
                    ApplicationArea = All;
                    CaptionClass = '3,' + GtmShorttextCaption[4];
                    Caption = '.';
                    Style = Standard;
                    StyleExpr = GtStyle4;
                    Visible = GbVisibleDecimal4;
                }
                field("Shorttext 5"; "Shorttext 5")
                {
                    ApplicationArea = All;
                    CaptionClass = '3,' + GtmShorttextCaption[5];
                    Caption = '.';
                    Style = Standard;
                    StyleExpr = GtStyle5;
                    Visible = GbVisibleDecimal5;
                }
                field("Shorttext 6"; "Shorttext 6")
                {
                    ApplicationArea = All;
                    CaptionClass = '3,' + GtmShorttextCaption[6];
                    Caption = '.';
                    Style = Standard;
                    StyleExpr = GtStyle6;
                    Visible = GbVisibleDecimal6;
                }
                field("Shorttext 7"; "Shorttext 7")
                {
                    ApplicationArea = All;
                    CaptionClass = '3,' + GtmShorttextCaption[7];
                    Caption = '.';
                    Style = Standard;
                    StyleExpr = GtStyle7;
                    Visible = GbVisibleDecimal7;
                }
                field("Shorttext 8"; "Shorttext 8")
                {
                    ApplicationArea = All;
                    CaptionClass = '3,' + GtmShorttextCaption[8];
                    Caption = '.';
                    Style = Standard;
                    StyleExpr = GtStyle8;
                    Visible = GbVisibleDecimal8;
                }
                field("Shorttext 9"; "Shorttext 9")
                {
                    ApplicationArea = All;
                    CaptionClass = '3,' + GtmShorttextCaption[9];
                    Caption = '.';
                    Style = Standard;
                    StyleExpr = GtStyle9;
                    Visible = GbVisibleDecimal9;
                }
                field("Shorttext 10"; "Shorttext 10")
                {
                    ApplicationArea = All;
                    CaptionClass = '3,' + GtmShorttextCaption[10];
                    Caption = '.';
                    Style = Standard;
                    StyleExpr = GtStyle10;
                    Visible = GbVisibleDecimal10;
                }
                field("Shorttext 11"; "Shorttext 11")
                {
                    ApplicationArea = All;
                    CaptionClass = '3,' + GtmShorttextCaption[11];
                    Caption = '.';
                    Style = Standard;
                    StyleExpr = GtStyle11;
                    Visible = GbVisibleDecimal11;
                }
                field("Shorttext 12"; "Shorttext 12")
                {
                    ApplicationArea = All;
                    CaptionClass = '3,' + GtmShorttextCaption[12];
                    Caption = '.';
                    Style = Standard;
                    StyleExpr = GtStyle12;
                    Visible = GbVisibleDecimal12;
                }
                field("Shorttext 13"; "Shorttext 13")
                {
                    ApplicationArea = All;
                    CaptionClass = '3,' + GtmShorttextCaption[13];
                    Caption = '.';
                    Style = Standard;
                    StyleExpr = GtStyle13;
                    Visible = GbVisibleDecimal13;
                }
                field("Shorttext 14"; "Shorttext 14")
                {
                    ApplicationArea = All;
                    CaptionClass = '3,' + GtmShorttextCaption[14];
                    Caption = '.';
                    Style = Standard;
                    StyleExpr = GtStyle14;
                    Visible = GbVisibleDecimal14;
                }
                field("Shorttext 15"; "Shorttext 15")
                {
                    ApplicationArea = All;
                    CaptionClass = '3,' + GtmShorttextCaption[15];
                    Caption = '.';
                    Style = Standard;
                    StyleExpr = GtStyle15;
                    Visible = GbVisibleDecimal15;
                }
                field("Shorttext 16"; "Shorttext 16")
                {
                    ApplicationArea = All;
                    CaptionClass = '3,' + GtmShorttextCaption[16];
                    Caption = '.';
                    Style = Standard;
                    StyleExpr = GtStyle16;
                    Visible = GbVisibleDecimal16;
                }
                field("Shorttext 17"; "Shorttext 17")
                {
                    ApplicationArea = All;
                    CaptionClass = '3,' + GtmShorttextCaption[17];
                    Caption = '.';
                    Style = Standard;
                    StyleExpr = GtStyle17;
                    Visible = GbVisibleDecimal17;
                }
                field("Shorttext 18"; "Shorttext 18")
                {
                    ApplicationArea = All;
                    CaptionClass = '3,' + GtmShorttextCaption[18];
                    Caption = '.';
                    Style = Standard;
                    StyleExpr = GtStyle18;
                    Visible = GbVisibleDecimal18;
                }
                field("Shorttext 19"; "Shorttext 19")
                {
                    ApplicationArea = All;
                    CaptionClass = '3,' + GtmShorttextCaption[19];
                    Caption = '.';
                    Style = Standard;
                    StyleExpr = GtStyle19;
                    Visible = GbVisibleDecimal19;
                }
                field("Shorttext 20"; "Shorttext 20")
                {
                    ApplicationArea = All;
                    CaptionClass = '3,' + GtmShorttextCaption[20];
                    Caption = '.';
                    Style = Standard;
                    StyleExpr = GtStyle20;
                    Visible = GbVisibleDecimal20;
                }
                field("<Shorttext 21>"; "Shorttext 21")
                {
                    ApplicationArea = All;
                    CaptionClass = '3,' + GtmShorttextCaption[21];
                    Caption = '.';
                    Style = Standard;
                    StyleExpr = GtStyle21;
                    Visible = GbVisibleDecimal21;
                }
                field("<Shorttext 22>"; "Shorttext 22")
                {
                    ApplicationArea = All;
                    CaptionClass = '3,' + GtmShorttextCaption[22];
                    Caption = '.';
                    Style = Standard;
                    StyleExpr = GtStyle22;
                    Visible = GbVisibleDecimal22;
                }
                field("<Shorttext 23>"; "Shorttext 23")
                {
                    ApplicationArea = All;
                    CaptionClass = '3,' + GtmShorttextCaption[23];
                    Caption = '.';
                    Style = Standard;
                    StyleExpr = GtStyle23;
                    Visible = GbVisibleDecimal23;
                }
                field("<Shorttext 24>"; "Shorttext 24")
                {
                    ApplicationArea = All;
                    CaptionClass = '3,' + GtmShorttextCaption[24];
                    Caption = '.';
                    Style = Standard;
                    StyleExpr = GtStyle24;
                    Visible = GbVisibleDecimal24;
                }
                field("<Shorttext 25>"; "Shorttext 25")
                {
                    ApplicationArea = All;
                    CaptionClass = '3,' + GtmShorttextCaption[25];
                    Caption = '.';
                    Style = Standard;
                    StyleExpr = GtStyle25;
                    Visible = GbVisibleDecimal25;
                }
                field("<Shorttext 26>"; "Shorttext 26")
                {
                    ApplicationArea = All;
                    CaptionClass = '3,' + GtmShorttextCaption[26];
                    Caption = '.';
                    Style = Standard;
                    StyleExpr = GtStyle26;
                    Visible = GbVisibleDecimal26;
                }
                field("<Shorttext 27>"; "Shorttext 27")
                {
                    ApplicationArea = All;
                    CaptionClass = '3,' + GtmShorttextCaption[27];
                    Caption = '.';
                    Style = Standard;
                    StyleExpr = GtStyle27;
                    Visible = GbVisibleDecimal27;
                }
                field("<Shorttext 28>"; "Shorttext 28")
                {
                    ApplicationArea = All;
                    CaptionClass = '3,' + GtmShorttextCaption[28];
                    Caption = '.';
                    Style = Standard;
                    StyleExpr = GtStyle28;
                    Visible = GbVisibleDecimal28;
                }
                field("<Shorttext 29>"; "Shorttext 29")
                {
                    ApplicationArea = All;
                    CaptionClass = '3,' + GtmShorttextCaption[29];
                    Caption = '.';
                    Style = Standard;
                    StyleExpr = GtStyle29;
                    Visible = GbVisibleDecimal29;
                }
                field("<Shorttext 30>"; "Shorttext 30")
                {
                    ApplicationArea = All;
                    CaptionClass = '3,' + GtmShorttextCaption[30];
                    Caption = '.';
                    Style = Standard;
                    StyleExpr = GtStyle30;
                    Visible = GbVisibleDecimal30;
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("<Action1113500016>")
            {
                Caption = 'Branch';
                action("<Action65>")
                {
                    ApplicationArea = All;
                    Caption = 'Time Accounts Groups';
                    Enabled = GbPermissionEnabled;
                    Image = Delegate;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        GfPropGroupList.RunModal;
                    end;
                }
            }
        }
        area(processing)
        {
            group("<Action1113500002>")
            {
                Caption = 'F&unctions';
                action("<Action23>")
                {
                    ApplicationArea = All;
                    Caption = 'Calculate';
                    Enabled = GbPermissionEnabled;
                    Image = Start;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        Rec.Reset;
                        Rec.DeleteAll;

                        if GcPropGroup = '' then begin
                            Message(TgText001);
                            exit;
                        end else begin
                            Fill;
                        end;
                    end;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin

        if Rec."Shorttext 1" = GtTextRed then
            GtStyle1 := GtStyleRed
        else
            GtStyle1 := GtStyleGreen;

        if Rec."Shorttext 2" = GtTextRed then
            GtStyle2 := GtStyleRed
        else
            GtStyle2 := GtStyleGreen;

        if Rec."Shorttext 3" = GtTextRed then
            GtStyle3 := GtStyleRed
        else
            GtStyle3 := GtStyleGreen;

        if Rec."Shorttext 4" = GtTextRed then
            GtStyle4 := GtStyleRed
        else
            GtStyle4 := GtStyleGreen;

        if Rec."Shorttext 5" = GtTextRed then
            GtStyle5 := GtStyleRed
        else
            GtStyle5 := GtStyleGreen;

        if Rec."Shorttext 6" = GtTextRed then
            GtStyle6 := GtStyleRed
        else
            GtStyle6 := GtStyleGreen;

        if Rec."Shorttext 7" = GtTextRed then
            GtStyle7 := GtStyleRed
        else
            GtStyle7 := GtStyleGreen;

        if Rec."Shorttext 8" = GtTextRed then
            GtStyle8 := GtStyleRed
        else
            GtStyle8 := GtStyleGreen;

        if Rec."Shorttext 9" = GtTextRed then
            GtStyle9 := GtStyleRed
        else
            GtStyle9 := GtStyleGreen;

        if Rec."Shorttext 10" = GtTextRed then
            GtStyle10 := GtStyleRed
        else
            GtStyle10 := GtStyleGreen;

        if Rec."Shorttext 11" = GtTextRed then
            GtStyle11 := GtStyleRed
        else
            GtStyle11 := GtStyleGreen;

        if Rec."Shorttext 12" = GtTextRed then
            GtStyle12 := GtStyleRed
        else
            GtStyle12 := GtStyleGreen;

        if Rec."Shorttext 13" = GtTextRed then
            GtStyle13 := GtStyleRed
        else
            GtStyle13 := GtStyleGreen;

        if Rec."Shorttext 14" = GtTextRed then
            GtStyle14 := GtStyleRed
        else
            GtStyle14 := GtStyleGreen;

        if Rec."Shorttext 15" = GtTextRed then
            GtStyle15 := GtStyleRed
        else
            GtStyle15 := GtStyleGreen;

        if Rec."Shorttext 16" = GtTextRed then
            GtStyle16 := GtStyleRed
        else
            GtStyle16 := GtStyleGreen;

        if Rec."Shorttext 17" = GtTextRed then
            GtStyle17 := GtStyleRed
        else
            GtStyle17 := GtStyleGreen;

        if Rec."Shorttext 18" = GtTextRed then
            GtStyle18 := GtStyleRed
        else
            GtStyle18 := GtStyleGreen;

        if Rec."Shorttext 19" = GtTextRed then
            GtStyle19 := GtStyleRed
        else
            GtStyle19 := GtStyleGreen;

        if Rec."Shorttext 20" = GtTextRed then
            GtStyle20 := GtStyleRed
        else
            GtStyle20 := GtStyleGreen;

        if Rec."Shorttext 21" = GtTextRed then
            GtStyle21 := GtStyleRed
        else
            GtStyle21 := GtStyleGreen;

        if Rec."Shorttext 22" = GtTextRed then
            GtStyle22 := GtStyleRed
        else
            GtStyle22 := GtStyleGreen;

        if Rec."Shorttext 23" = GtTextRed then
            GtStyle23 := GtStyleRed
        else
            GtStyle23 := GtStyleGreen;

        if Rec."Shorttext 24" = GtTextRed then
            GtStyle24 := GtStyleRed
        else
            GtStyle24 := GtStyleGreen;

        if Rec."Shorttext 25" = GtTextRed then
            GtStyle25 := GtStyleRed
        else
            GtStyle25 := GtStyleGreen;

        if Rec."Shorttext 26" = GtTextRed then
            GtStyle26 := GtStyleRed
        else
            GtStyle26 := GtStyleGreen;

        if Rec."Shorttext 27" = GtTextRed then
            GtStyle27 := GtStyleRed
        else
            GtStyle27 := GtStyleGreen;

        if Rec."Shorttext 28" = GtTextRed then
            GtStyle28 := GtStyleRed
        else
            GtStyle28 := GtStyleGreen;

        if Rec."Shorttext 29" = GtTextRed then
            GtStyle29 := GtStyleRed
        else
            GtStyle29 := GtStyleGreen;

        if Rec."Shorttext 30" = GtTextRed then
            GtStyle30 := GtStyleRed
        else
            GtStyle30 := GtStyleGreen;
    end;

    trigger OnInit()
    begin
        TitleInit;

        Rec.Reset;
        Rec.DeleteAll;
    end;

    trigger OnOpenPage()
    begin
        GuStdServices.TvUserPermissionCheckPage(CurrPage.ObjectId(false), GoPermissionType);
        if GoPermissionType = GoPermissionType::read then begin
            CurrPage.Editable(false);
            GbPermissionEnabled := false;
        end else begin
            GbPermissionEnabled := true;
        end;

        GrSetupTM.Get('1');

        GdDate := Today;

        GtStyleGreen := 'Favorable';
        GtStyleRed := 'Unfavorable';
        GtTextRed := '||||||||||';
    end;

    var
        GfEmployeeList1TM: Page "EmployeeList1/TM";
        GfDimCodeList: Page "DimensionCodeList/TM";
        GfDimValueList: Page "DimensionValueList/TM";
        GfPropGroupList: Page "PropertyGroupList/TM";
        GuStdServices: Codeunit "StandardServices/T";
        GuApplServices: Codeunit "ApplicationServices/TM";
        GrInteger: Record "Integer";
        GrEmployee: Record "Employee/T";
        GrPropGroup: Record "PropertyGroup/TM";
        GrPropGroupLine: Record "PropertyGroupLine/TM";
        GrCalendar: Record "Calendar/T";
        GrSetupTM: Record "TempVisionSetup/TM";
        GrDimCode: Record "DimensionCode/TM";
        GrDimValue: Record "DimensionValue/TM";
        GrEmplControl: Record "EmployeeControl/TM";
        GrEmplControlAdditive: Record "EmployeeControlAdditive/TM";
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;
        GwWindowVarRec: Dialog;
        GtFilterEmployee: Text[30];
        GdDate: Date;
        GbInclInactive: Boolean;
        GiRecCount: Integer;
        GtmPrNo: array[100] of Text[80];
        GiI: Integer;
        GnI: Decimal;
        TgText001: Label 'You have to input a Time Account Group';
        GcPropGroup: Code[20];
        [InDataSet]
        GbVisibleDecimal1: Boolean;
        GbVisibleDecimal2: Boolean;
        GbVisibleDecimal3: Boolean;
        GbVisibleDecimal4: Boolean;
        GbVisibleDecimal5: Boolean;
        GbVisibleDecimal6: Boolean;
        GbVisibleDecimal7: Boolean;
        GbVisibleDecimal8: Boolean;
        GbVisibleDecimal9: Boolean;
        GbVisibleDecimal10: Boolean;
        GbVisibleDecimal11: Boolean;
        GbVisibleDecimal12: Boolean;
        GbVisibleDecimal13: Boolean;
        GbVisibleDecimal14: Boolean;
        GbVisibleDecimal15: Boolean;
        GbVisibleDecimal16: Boolean;
        GbVisibleDecimal17: Boolean;
        GbVisibleDecimal18: Boolean;
        GbVisibleDecimal19: Boolean;
        GbVisibleDecimal20: Boolean;
        GbVisibleDecimal21: Boolean;
        GbVisibleDecimal22: Boolean;
        GbVisibleDecimal23: Boolean;
        GbVisibleDecimal24: Boolean;
        GbVisibleDecimal25: Boolean;
        GbVisibleDecimal26: Boolean;
        GbVisibleDecimal27: Boolean;
        GbVisibleDecimal28: Boolean;
        GbVisibleDecimal29: Boolean;
        GbVisibleDecimal30: Boolean;
        GcDimensionCode: Code[20];
        GcDimensionValue: Code[20];
        GoProcStatus: Option " ",Mitarbeiter,Kunde,"externer Mitarbeiter",Leiharbeiter,Bewerber,"Bewerber archiviert",Favoriten,Systeminfo,Kontaktperson,Dienstleister,Praktikant,Auszubildender,Student,Individual;
        GtmCodeCaption: array[2] of Text[50];
        GtmLongtextCaption: array[1] of Text[50];
        GtmDateCaption: array[2] of Text[50];
        GtmShorttextCaption: array[30] of Text[50];
        GbGreen: Boolean;
        GtStyle1: Text[20];
        GtStyle2: Text[20];
        GtStyle3: Text[20];
        GtStyle4: Text[20];
        GtStyle5: Text[20];
        GtStyle6: Text[20];
        GtStyle7: Text[20];
        GtStyle8: Text[20];
        GtStyle9: Text[20];
        GtStyle10: Text[20];
        GtStyle11: Text[20];
        GtStyle12: Text[20];
        GtStyle13: Text[20];
        GtStyle14: Text[20];
        GtStyle15: Text[20];
        GtStyle16: Text[20];
        GtStyle17: Text[20];
        GtStyle18: Text[20];
        GtStyle19: Text[20];
        GtStyle20: Text[20];
        GtStyle21: Text[20];
        GtStyle22: Text[20];
        GtStyle23: Text[20];
        GtStyle24: Text[20];
        GtStyle25: Text[20];
        GtStyle26: Text[20];
        GtStyle27: Text[20];
        GtStyle28: Text[20];
        GtStyle29: Text[20];
        GtStyle30: Text[20];
        GtStyleGreen: Text[20];
        GtStyleRed: Text[20];
        GtTextRed: Text[20];
        TgText010: Label 'Without Date';
        TgText011: Label 'From';
        TgText012: Label 'To';

    [Scope('Internal')]
    procedure TitleInit()
    var
        LiI: Integer;
    begin
        for LiI := 1 to ArrayLen(GtmCodeCaption) do begin
            GtmCodeCaption[LiI] := SetColumnCaption('.');
        end;
        for LiI := 1 to ArrayLen(GtmLongtextCaption) do begin
            GtmLongtextCaption[LiI] := SetColumnCaption('.');
        end;
        for LiI := 1 to ArrayLen(GtmDateCaption) do begin
            GtmDateCaption[LiI] := SetColumnCaption('.');
        end;
        for LiI := 1 to ArrayLen(GtmShorttextCaption) do begin
            GtmShorttextCaption[LiI] := SetColumnCaption('.');
        end;
    end;

    [Scope('Internal')]
    procedure InitVariablesVisibleDecimal()
    begin
        Clear(GbVisibleDecimal1);
        Clear(GbVisibleDecimal2);
        Clear(GbVisibleDecimal3);
        Clear(GbVisibleDecimal4);
        Clear(GbVisibleDecimal5);
        Clear(GbVisibleDecimal6);
        Clear(GbVisibleDecimal7);
        Clear(GbVisibleDecimal8);
        Clear(GbVisibleDecimal9);
        Clear(GbVisibleDecimal10);
        Clear(GbVisibleDecimal11);
        Clear(GbVisibleDecimal12);
        Clear(GbVisibleDecimal13);
        Clear(GbVisibleDecimal14);
        Clear(GbVisibleDecimal15);
        Clear(GbVisibleDecimal16);
        Clear(GbVisibleDecimal17);
        Clear(GbVisibleDecimal18);
        Clear(GbVisibleDecimal19);
        Clear(GbVisibleDecimal20);
        Clear(GbVisibleDecimal21);
        Clear(GbVisibleDecimal22);
        Clear(GbVisibleDecimal23);
        Clear(GbVisibleDecimal24);
        Clear(GbVisibleDecimal25);
        Clear(GbVisibleDecimal26);
        Clear(GbVisibleDecimal27);
        Clear(GbVisibleDecimal28);
        Clear(GbVisibleDecimal29);
        Clear(GbVisibleDecimal30);
    end;

    [Scope('Internal')]
    procedure SetVariablesVisibleDecimal()
    var
        LrPropertyGroup: Record "PropertyGroup/TM";
        LrPrGroupLine: Record "PropertyGroupLine/TM";
        LiTaCounter: Integer;
        LbVisibleDecimal: Boolean;
    begin

        LiTaCounter := 0;

        LrPrGroupLine.Reset;
        LrPrGroupLine.SetRange(LrPrGroupLine.PropertyGroupNo, GcPropGroup);
        if LrPrGroupLine.Find('-') then begin
            repeat
                LiTaCounter := LiTaCounter + 1;
                case LiTaCounter of
                    1:
                        begin
                            GbVisibleDecimal1 := true;
                        end;
                    2:
                        begin
                            GbVisibleDecimal2 := true;
                        end;
                    3:
                        begin
                            GbVisibleDecimal3 := true;
                        end;
                    4:
                        begin
                            GbVisibleDecimal4 := true;
                        end;
                    5:
                        begin
                            GbVisibleDecimal5 := true;
                        end;
                    6:
                        begin
                            GbVisibleDecimal6 := true;
                        end;
                    7:
                        begin
                            GbVisibleDecimal7 := true;
                        end;
                    8:
                        begin
                            GbVisibleDecimal8 := true;
                        end;
                    9:
                        begin
                            GbVisibleDecimal9 := true;
                        end;
                    10:
                        begin
                            GbVisibleDecimal10 := true;
                        end;
                    11:
                        begin
                            GbVisibleDecimal11 := true;
                        end;
                    12:
                        begin
                            GbVisibleDecimal12 := true;
                        end;
                    13:
                        begin
                            GbVisibleDecimal13 := true;
                        end;
                    14:
                        begin
                            GbVisibleDecimal14 := true;
                        end;
                    15:
                        begin
                            GbVisibleDecimal15 := true;
                        end;
                    16:
                        begin
                            GbVisibleDecimal16 := true;
                        end;
                    17:
                        begin
                            GbVisibleDecimal17 := true;
                        end;
                    18:
                        begin
                            GbVisibleDecimal18 := true;
                        end;
                    19:
                        begin
                            GbVisibleDecimal19 := true;
                        end;
                    20:
                        begin
                            GbVisibleDecimal20 := true;
                        end;
                    21:
                        begin
                            GbVisibleDecimal21 := true;
                        end;
                    22:
                        begin
                            GbVisibleDecimal22 := true;
                        end;
                    23:
                        begin
                            GbVisibleDecimal23 := true;
                        end;
                    24:
                        begin
                            GbVisibleDecimal24 := true;
                        end;
                    25:
                        begin
                            GbVisibleDecimal25 := true;
                        end;
                    26:
                        begin
                            GbVisibleDecimal26 := true;
                        end;
                    27:
                        begin
                            GbVisibleDecimal27 := true;
                        end;
                    28:
                        begin
                            GbVisibleDecimal28 := true;
                        end;
                    29:
                        begin
                            GbVisibleDecimal29 := true;
                        end;
                    30:
                        begin
                            GbVisibleDecimal30 := true;
                        end;
                    else begin
                            //do nothing
                        end;
                end;
            until LrPrGroupLine.Next = 0;
        end;
    end;

    [Scope('Internal')]
    procedure SetColumnCaption(PtText: Text[50]): Text[50]
    begin
        if PtText = '' then begin
            PtText := '.';
        end;

        exit(PtText);
    end;

    [Scope('Internal')]
    procedure Fill()
    var
        LbLoop: Boolean;
    begin
        Rec.Reset;
        Rec.DeleteAll;

        InitVariablesVisibleDecimal;

        for GiI := 1 to 30 do begin
            GtmPrNo[GiI] := '';
        end;

        GiRecCount := 1;

        GrEmployee.Reset;
        GrEmployee.CalcFields(GrEmployee.EmployeeStatus);
        if not GbInclInactive then begin
            GrEmployee.SetRange(GrEmployee.EmployeeStatus, GrEmployee.EmployeeStatus::active);
            if GoProcStatus <> 0 then begin
                GrEmployee.SetRange(ProcessingStatus, GoProcStatus);
            end;
        end else begin
            GrEmployee.SetFilter(GrEmployee.ProcessingStatus, '<>%1', GrEmployee.ProcessingStatus::Favourites);
            if GoProcStatus <> 0 then begin
                GrEmployee.SetRange(ProcessingStatus, GoProcStatus);
            end;
        end;

        if GrEmployee.Find('-') then begin
            repeat
                LbLoop := false;
                if GcDimensionCode <> '' then begin
                    if not FindCurrentDimension(GrEmployee."No.", GcDimensionCode, GcDimensionValue) then begin
                        LbLoop := true;
                    end;
                end;
                if not LbLoop then begin
                    Rec.Init;
                    Rec."Code 1" := Format(GiRecCount);
                    Rec."Code 2" := GrEmployee."No.";
                    Rec."Longtext 1" := GrEmployee.Name;
                    Rec."Boolean 1" := true;
                    GiRecCount := GiRecCount + 1;

                    if GrPropGroup.Get(GcPropGroup) then begin
                        GrPropGroupLine.Reset;
                        GrPropGroupLine.SetRange(GrPropGroupLine.PropertyGroupNo, GrPropGroup.PropertyGroupNo);
                        if GrPropGroupLine.Find('-') then begin
                            GiI := 1;
                            repeat
                                GrPropGroupLine.CalcFields(PropertyDescription2);
                                GtmShorttextCaption[GiI] := GrPropGroupLine.PropertyDescription2;

                                GbGreen := false;

                                GrEmplControl.Reset;
                                GrEmplControl.SetRange(GrEmplControl."Employee No.", GrEmployee."No.");
                                GrEmplControl.SetRange(GrEmplControl.PropertyType, GrPropGroupLine.PropertyType);
                                GrEmplControl.SetRange(GrEmplControl.PropertyNo, GrPropGroupLine.PropertyNo);
                                GrEmplControl.SetRange(GrEmplControl.PropertyLineNo, GrPropGroupLine.PropertyLineNo);
                                if GrEmplControl.Find('-') then begin
                                    repeat
                                        if (GrEmplControl.DimensionFromDate = 0D) and (GrEmplControl.DimensionToDate = 0D) then begin
                                            GbGreen := true;
                                            GtmPrNo[GiI] := TgText010;
                                        end;
                                        if (GrEmplControl.DimensionFromDate <> 0D) and (GrEmplControl.DimensionToDate = 0D) then begin
                                            if (GrEmplControl.DimensionFromDate <= GdDate) then begin
                                                GbGreen := true;
                                                GtmPrNo[GiI] := TgText011 + ' ' + Format(GrEmplControl.DimensionFromDate);
                                            end;
                                        end;
                                        if (GrEmplControl.DimensionFromDate = 0D) and (GrEmplControl.DimensionToDate <> 0D) then begin
                                            if (GrEmplControl.DimensionToDate >= GdDate) then begin
                                                GbGreen := true;
                                                GtmPrNo[GiI] := TgText012 + ' ' + Format(GrEmplControl.DimensionToDate);
                                            end;
                                        end;
                                        if (GrEmplControl.DimensionFromDate <> 0D) and (GrEmplControl.DimensionToDate <> 0D) then begin
                                            if (GrEmplControl.DimensionFromDate <= GdDate) and (GrEmplControl.DimensionToDate >= GdDate) then begin
                                                GbGreen := true;
                                                GtmPrNo[GiI] := TgText011 + ' ' + Format(GrEmplControl.DimensionFromDate) + ' ' + TgText012 + ' ' + Format(GrEmplControl.DimensionToDate);
                                            end;
                                        end;
                                    until GrEmplControl.Next = 0;
                                end;

                                GrEmplControlAdditive.Reset;
                                GrEmplControlAdditive.SetRange(GrEmplControlAdditive."Employee No.", GrEmployee."No.");
                                GrEmplControlAdditive.SetRange(GrEmplControlAdditive.PropertyType, GrPropGroupLine.PropertyType);
                                GrEmplControlAdditive.SetRange(GrEmplControlAdditive.PropertyNo, GrPropGroupLine.PropertyNo);
                                GrEmplControlAdditive.SetRange(GrEmplControlAdditive.PropertyLineNo, GrPropGroupLine.PropertyLineNo);
                                if GrEmplControlAdditive.Find('-') then begin
                                    repeat
                                        if (GrEmplControlAdditive.DimensionFromDate = 0D) and (GrEmplControlAdditive.DimensionToDate = 0D) then begin
                                            GbGreen := true;
                                            GtmPrNo[GiI] := TgText010;
                                        end;
                                        if (GrEmplControlAdditive.DimensionFromDate <> 0D) and (GrEmplControlAdditive.DimensionToDate = 0D) then begin
                                            if (GrEmplControlAdditive.DimensionFromDate <= GdDate) then begin
                                                GbGreen := true;
                                                GtmPrNo[GiI] := TgText011 + ' ' + Format(GrEmplControlAdditive.DimensionFromDate);
                                            end;
                                        end;
                                        if (GrEmplControlAdditive.DimensionFromDate = 0D) and (GrEmplControlAdditive.DimensionToDate <> 0D) then begin
                                            if (GrEmplControlAdditive.DimensionToDate >= GdDate) then begin
                                                GbGreen := true;
                                                GtmPrNo[GiI] := TgText012 + ' ' + Format(GrEmplControlAdditive.DimensionToDate);
                                            end;
                                        end;
                                        if (GrEmplControlAdditive.DimensionFromDate <> 0D) and (GrEmplControlAdditive.DimensionToDate <> 0D) then begin
                                            if (GrEmplControlAdditive.DimensionFromDate <= GdDate) and (GrEmplControlAdditive.DimensionToDate >= GdDate) then begin
                                                GbGreen := true;
                                                GtmPrNo[GiI] := TgText011 + ' ' + Format(GrEmplControlAdditive.DimensionFromDate) + ' ' + TgText012 + ' ' + Format(GrEmplControlAdditive.DimensionToDate);
                                            end;
                                        end;
                                    until GrEmplControlAdditive.Next = 0;
                                end;

                                if not GbGreen then begin
                                    GtmPrNo[GiI] := GtTextRed;
                                end;

                                case GiI of
                                    1:
                                        Rec."Shorttext 1" := GtmPrNo[GiI];
                                    2:
                                        Rec."Shorttext 2" := GtmPrNo[GiI];
                                    3:
                                        Rec."Shorttext 3" := GtmPrNo[GiI];
                                    4:
                                        Rec."Shorttext 4" := GtmPrNo[GiI];
                                    5:
                                        Rec."Shorttext 5" := GtmPrNo[GiI];
                                    6:
                                        Rec."Shorttext 6" := GtmPrNo[GiI];
                                    7:
                                        Rec."Shorttext 7" := GtmPrNo[GiI];
                                    8:
                                        Rec."Shorttext 8" := GtmPrNo[GiI];
                                    9:
                                        Rec."Shorttext 9" := GtmPrNo[GiI];
                                    10:
                                        Rec."Shorttext 10" := GtmPrNo[GiI];
                                    11:
                                        Rec."Shorttext 11" := GtmPrNo[GiI];
                                    12:
                                        Rec."Shorttext 12" := GtmPrNo[GiI];
                                    13:
                                        Rec."Shorttext 13" := GtmPrNo[GiI];
                                    14:
                                        Rec."Shorttext 14" := GtmPrNo[GiI];
                                    15:
                                        Rec."Shorttext 15" := GtmPrNo[GiI];
                                    16:
                                        Rec."Shorttext 16" := GtmPrNo[GiI];
                                    17:
                                        Rec."Shorttext 17" := GtmPrNo[GiI];
                                    18:
                                        Rec."Shorttext 18" := GtmPrNo[GiI];
                                    19:
                                        Rec."Shorttext 19" := GtmPrNo[GiI];
                                    20:
                                        Rec."Shorttext 20" := GtmPrNo[GiI];
                                    21:
                                        Rec."Shorttext 21" := GtmPrNo[GiI];
                                    22:
                                        Rec."Shorttext 22" := GtmPrNo[GiI];
                                    23:
                                        Rec."Shorttext 23" := GtmPrNo[GiI];
                                    24:
                                        Rec."Shorttext 24" := GtmPrNo[GiI];
                                    25:
                                        Rec."Shorttext 25" := GtmPrNo[GiI];
                                    26:
                                        Rec."Shorttext 26" := GtmPrNo[GiI];
                                    27:
                                        Rec."Shorttext 27" := GtmPrNo[GiI];
                                    28:
                                        Rec."Shorttext 28" := GtmPrNo[GiI];
                                    29:
                                        Rec."Shorttext 29" := GtmPrNo[GiI];
                                    30:
                                        Rec."Shorttext 30" := GtmPrNo[GiI];
                                end;

                                GiI := GiI + 1;
                            until (GrPropGroupLine.Next = 0) or (GiI > 30);

                            if Rec.Insert then;
                        end;
                    end;
                end;
            until GrEmployee.Next = 0;
        end;

        SetVariablesVisibleDecimal;

        if Rec.Find('-') then;
    end;

    [Scope('Internal')]
    procedure FindCurrentDimension(PcEmplNo: Code[20]; PcDimensionCode: Code[20]; PcDimensionValue: Code[20]): Boolean
    var
        LbFound: Boolean;
        LbLoop: Boolean;
    begin
        if (PcEmplNo = '') or (PcDimensionCode = '') then begin
            exit(false);
        end;
        LbFound := false;

        GrEmplControl.Reset;
        GrEmplControl.SetRange(GrEmplControl."Employee No.", PcEmplNo);
        GrEmplControl.SetRange(GrEmplControl.ProcessingType, GrEmplControl.ProcessingType::"Employee Dimension");
        GrEmplControl.SetRange(GrEmplControl.DimensionCode, PcDimensionCode);
        if PcDimensionValue <> '' then
            GrEmplControl.SetRange(GrEmplControl.DimensionValue, PcDimensionValue);
        if GrEmplControl.Find('-') then begin
            repeat
                if GrEmplControl.DimensionFromDate = 0D then begin
                    LbFound := true;
                end;
                if (GrEmplControl.DimensionFromDate <> 0D) and (GrEmplControl.DimensionToDate = 0D) then begin
                    if GrEmplControl.DimensionFromDate <= Today then begin
                        LbFound := true;
                    end;
                end;
                if (GrEmplControl.DimensionFromDate <> 0D) and (GrEmplControl.DimensionToDate <> 0D) then begin
                    if (GrEmplControl.DimensionFromDate <= Today) and (GrEmplControl.DimensionToDate >= Today) then begin
                        LbFound := true;
                    end;
                end;
            until (LbFound = true) or (GrEmplControl.Next = 0);
        end;

        GrEmplControlAdditive.Reset;
        GrEmplControlAdditive.SetRange(GrEmplControlAdditive."Employee No.", PcEmplNo);
        GrEmplControlAdditive.SetRange(GrEmplControlAdditive.ProcessingType, GrEmplControlAdditive.ProcessingType::"Employee Dimension");
        GrEmplControlAdditive.SetRange(GrEmplControlAdditive.DimensionCode, PcDimensionCode);
        if PcDimensionValue <> '' then
            GrEmplControlAdditive.SetRange(GrEmplControlAdditive.DimensionValue, PcDimensionValue);
        if GrEmplControlAdditive.Find('-') then begin
            repeat
                if GrEmplControlAdditive.DimensionFromDate = 0D then begin
                    LbFound := true;
                end;
                if (GrEmplControlAdditive.DimensionFromDate <> 0D) and (GrEmplControlAdditive.DimensionToDate = 0D) then begin
                    if GrEmplControlAdditive.DimensionFromDate <= Today then begin
                        LbFound := true;
                    end;
                end;
                if (GrEmplControlAdditive.DimensionFromDate <> 0D) and (GrEmplControlAdditive.DimensionToDate <> 0D) then begin
                    if (GrEmplControlAdditive.DimensionFromDate <= Today) and (GrEmplControlAdditive.DimensionToDate >= Today) then begin
                        LbFound := true;
                    end;
                end;
            until (LbFound = true) or (GrEmplControlAdditive.Next = 0);
        end;

        exit(LbFound);
    end;
}

