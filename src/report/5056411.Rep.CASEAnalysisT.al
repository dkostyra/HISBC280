report 5056411 "HISCASE Analysis/T"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/CASEAnalysisT.rdlc';
    ApplicationArea = All;
    Caption = 'CASE Analysis';
    UsageCategory = ReportsAndAnalysis;

    dataset
    {
        dataitem("Variable Structure Report/T"; "Variable Structure Report/T")
        {
            DataItemTableView = SORTING("Code 1");
            column(FORMAT_TODAY_0_4_; Format(Today, 0, 4))
            {
            }
            column(COMPANYNAME; CompanyName)
            {
            }
            column(CurrReport_PAGENO; CurrReport.PageNo)
            {
            }
            column("USERID"; UserId)
            {
            }
            column(Objekt_5056411CaptionLbl; Objekt_5056411CaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaptionLbl; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(CaseAnalysisCaptionLbl; CaseAnalysisCaptionLbl)
            {
            }
            column(CaseNoCaptionLbl; CaseNoCaptionLbl)
            {
            }
            column(ArtCaptionLbl; ArtCaptionLbl)
            {
            }
            column(ZeitkontoCaptionLbl; ZeitkontoCaptionLbl)
            {
            }
            column(VergleichopZuwCaptionLbl; VergleichopZuwCaptionLbl)
            {
            }
            column(KontanteCaptionLbl; KontanteCaptionLbl)
            {
            }
            column(andorAlgorithmusCaptionLbl; andorAlgorithmusCaptionLbl)
            {
            }
            column(Code1; "Variable Structure Report/T"."Code 1")
            {
            }
            column(Code2; "Variable Structure Report/T"."Code 2")
            {
            }
            column(Code3; "Variable Structure Report/T"."Code 3")
            {
            }
            column(Code4; "Variable Structure Report/T"."Code 4")
            {
            }
            column(Code5; "Variable Structure Report/T"."Code 5")
            {
            }
            column(Code6; "Variable Structure Report/T"."Code 6")
            {
            }
            column(Code7; "Variable Structure Report/T"."Code 7")
            {
            }
            column(Code8; "Variable Structure Report/T"."Code 8")
            {
            }
            column(Code9; "Variable Structure Report/T"."Code 9")
            {
            }
            column(Code10; "Variable Structure Report/T"."Code 10")
            {
            }
            column(Code11; "Variable Structure Report/T"."Code 11")
            {
            }
            column(Code12; "Variable Structure Report/T"."Code 12")
            {
            }
            column(Code13; "Variable Structure Report/T"."Code 13")
            {
            }
            column(Code14; "Variable Structure Report/T"."Code 14")
            {
            }
            column(Code15; "Variable Structure Report/T"."Code 15")
            {
            }
            column(Code16; "Variable Structure Report/T"."Code 16")
            {
            }
            column(Shorttext1; "Variable Structure Report/T"."Shorttext 1")
            {
            }
            column(Shorttext2; "Variable Structure Report/T"."Shorttext 2")
            {
            }
            column(Shorttext3; "Variable Structure Report/T"."Shorttext 3")
            {
            }
            column(Shorttext4; "Variable Structure Report/T"."Shorttext 4")
            {
            }
            column(Shorttext5; "Variable Structure Report/T"."Shorttext 5")
            {
            }
            column(Shorttext6; "Variable Structure Report/T"."Shorttext 6")
            {
            }
            column(Shorttext7; "Variable Structure Report/T"."Shorttext 7")
            {
            }
            column(Shorttext8; "Variable Structure Report/T"."Shorttext 8")
            {
            }
            column(Shorttext9; "Variable Structure Report/T"."Shorttext 9")
            {
            }
            column(Decimal1; "Variable Structure Report/T"."Decimal 1")
            {
            }
            column(Decimal2; "Variable Structure Report/T"."Decimal 2")
            {
            }
            column(Decimal3; "Variable Structure Report/T"."Decimal 3")
            {
            }
            column(Decimal4; "Variable Structure Report/T"."Decimal 4")
            {
            }

            trigger OnPreDataItem()
            begin
                "Variable Structure Report/T".SetRange("Variable Structure Report/T"."Code 3", GcUserID);
                "Variable Structure Report/T".SetRange("Variable Structure Report/T"."Code 4", '400001', '450000');
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field(GcTAGr; GcTAGr)
                {
                    ApplicationArea = All;
                    Caption = 'Time Account Group';
                    TableRelation = "Time Account Group/T";
                }
                field(GcFilterCodeFrom; GcFilterCodeFrom)
                {
                    ApplicationArea = All;
                    Caption = 'Filter from Case';
                }
                field(GcFilterCodeTo; GcFilterCodeTo)
                {
                    ApplicationArea = All;
                    Caption = 'Filter to Case';
                }
            }
        }

        actions
        {
        }

        trigger OnInit()
        begin
            if not GuStdServices.TvUserPermissionCheckReport(CurrReport.ObjectId(false)) then begin
                CurrReport.Quit;
            end;
        end;

        trigger OnOpenPage()
        begin
            GiRecCount := 400000;
            GcUserID := UpperCase(UserId);
            if GcUserID = '' then
                GcUserID := '4711';
            GtPoint := '..................................................';

            GrVarRec.Reset;
            GrVarRec.SetRange(GrVarRec."Code 3", GcUserID);
            GrVarRec.SetRange(GrVarRec."Code 4", '400001', '450000');
            if GrVarRec.Find('-') then begin
                repeat
                    GrVarRec.Delete;
                until GrVarRec.Next = 0;
            end;
        end;
    }

    labels
    {
    }

    trigger OnPreReport()
    begin
        Fill;
    end;

    var
        GuStdServices: Codeunit "StandardServices/T";
        GrCASE: Record "CASE/T";
        GrAlgorithm: Record "Algorithm/T";
        GrAlgorihmLine: Record "Algorithm Line/T";
        GrTimeAccGrp: Record "Time Account Group/T";
        GrTimeAccGrpLine: Record "Time Account Group Line/T";
        GrVarRec: Record "Variable Structure Report/T";
        GcTAGr: Code[20];
        GbFlag: Boolean;
        GiRecCount: Integer;
        GcUserID: Code[50];
        GtPoint: Text[50];
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        CaseAnalysisCaptionLbl: Label 'CASE-Analysis';
        Objekt_5056411CaptionLbl: Label 'Object 5056411';
        DatumCaptionLbl: Label 'Date';
        CaseNoCaptionLbl: Label 'Case No.';
        ArtCaptionLbl: Label 'Type';
        ZeitkontoCaptionLbl: Label 'Time account';
        VergleichopZuwCaptionLbl: Label 'Comparative operator / Allocation';
        KontanteCaptionLbl: Label 'Constant';
        andorAlgorithmusCaptionLbl: Label 'and / or / Algo-rithm';
        GcFilterCodeFrom: Code[10];
        GcFilterCodeTo: Code[10];

    local procedure Fill()
    begin
        GbFlag := false;
        GiRecCount := 400000;

        GrCASE.Reset;
        if (GcFilterCodeFrom <> '') and (GcFilterCodeTo <> '') then begin
            GrCASE.SetRange("No.", GcFilterCodeFrom, GcFilterCodeTo);
        end;
        if (GcFilterCodeFrom <> '') and (GcFilterCodeTo = '') then begin
            GrCASE.SetRange("No.", GcFilterCodeFrom, '9999');
        end;
        if (GcFilterCodeFrom = '') and (GcFilterCodeTo <> '') then begin
            GrCASE.SetRange("No.", '1', GcFilterCodeTo);
        end;
        if GrCASE.Find('-') then begin
            repeat
                GbFlag := false;
                if GcTAGr = '' then begin
                    if (GrCASE."If Time Account No. (1)" <> '') or (GrCASE."Time Account No. (1)" <> '') or
                       (GrCASE."If Time Account No. (2)" <> '') or (GrCASE."Time Account No. (2)" <> '') or
                       (GrCASE."If Time Account No. (3)" <> '') or (GrCASE."Time Account No. (3)" <> '') or
                       (GrCASE."If Time Account No. (4)" <> '') or (GrCASE."Time Account No. (4)" <> '') or
                       (GrCASE."Then Time Account No. (5)" <> '') or (GrCASE."Time Account No. (5)" <> '') or (GrCASE."Algorithm No. (5)" <> '') or
                       (GrCASE."Then Time Account No. (6)" <> '') or (GrCASE."Time Account No. (6)" <> '') or (GrCASE."Algorithm No. (6)" <> '') or
                       (GrCASE."Then Time Account No. (7)" <> '') or (GrCASE."Time Account No. (7)" <> '') or (GrCASE."Algorithm No. (7)" <> '') then
                        GbFlag := true;
                end else begin

                    if GrCASE."If Time Account No. (1)" <> '' then begin
                        if GcTAGr <> '' then begin
                            GbFlag := false;
                            GrTimeAccGrpLine.Reset;
                            GrTimeAccGrpLine.SetRange("Time Account Group No.", GcTAGr);
                            if GrTimeAccGrpLine.Find('-') then begin
                                repeat
                                    if GrTimeAccGrpLine."Time Account No." = GrCASE."If Time Account No. (1)" then
                                        GbFlag := true;
                                until GrTimeAccGrpLine.Next = 0;
                            end;
                        end;
                    end;

                    if not GbFlag then begin
                        if GrCASE."Time Account No. (1)" <> '' then begin
                            if GcTAGr <> '' then begin
                                GbFlag := false;
                                GrTimeAccGrpLine.Reset;
                                GrTimeAccGrpLine.SetRange("Time Account Group No.", GcTAGr);
                                if GrTimeAccGrpLine.Find('-') then begin
                                    repeat
                                        if GrTimeAccGrpLine."Time Account No." = GrCASE."Time Account No. (1)" then
                                            GbFlag := true;
                                    until GrTimeAccGrpLine.Next = 0;
                                end;
                            end;
                        end;
                    end;

                    if not GbFlag then begin
                        if GrCASE."If Time Account No. (2)" <> '' then begin
                            if GcTAGr <> '' then begin
                                GbFlag := false;
                                GrTimeAccGrpLine.Reset;
                                GrTimeAccGrpLine.SetRange("Time Account Group No.", GcTAGr);
                                if GrTimeAccGrpLine.Find('-') then begin
                                    repeat
                                        if GrTimeAccGrpLine."Time Account No." = GrCASE."If Time Account No. (2)" then
                                            GbFlag := true;
                                    until GrTimeAccGrpLine.Next = 0;
                                end;
                            end;
                        end;
                    end;

                    if not GbFlag then begin
                        if GrCASE."Time Account No. (2)" <> '' then begin
                            if GcTAGr <> '' then begin
                                GbFlag := false;
                                GrTimeAccGrpLine.Reset;
                                GrTimeAccGrpLine.SetRange("Time Account Group No.", GcTAGr);
                                if GrTimeAccGrpLine.Find('-') then begin
                                    repeat
                                        if GrTimeAccGrpLine."Time Account No." = GrCASE."Time Account No. (2)" then
                                            GbFlag := true;
                                    until GrTimeAccGrpLine.Next = 0;
                                end;
                            end;
                        end;
                    end;

                    if not GbFlag then begin
                        if GrCASE."If Time Account No. (3)" <> '' then begin
                            if GcTAGr <> '' then begin
                                GbFlag := false;
                                GrTimeAccGrpLine.Reset;
                                GrTimeAccGrpLine.SetRange("Time Account Group No.", GcTAGr);
                                if GrTimeAccGrpLine.Find('-') then begin
                                    repeat
                                        if GrTimeAccGrpLine."Time Account No." = GrCASE."If Time Account No. (3)" then
                                            GbFlag := true;
                                    until GrTimeAccGrpLine.Next = 0;
                                end;
                            end;
                        end;
                    end;

                    if not GbFlag then begin
                        if GrCASE."Time Account No. (3)" <> '' then begin
                            if GcTAGr <> '' then begin
                                GbFlag := false;
                                GrTimeAccGrpLine.Reset;
                                GrTimeAccGrpLine.SetRange("Time Account Group No.", GcTAGr);
                                if GrTimeAccGrpLine.Find('-') then begin
                                    repeat
                                        if GrTimeAccGrpLine."Time Account No." = GrCASE."Time Account No. (3)" then
                                            GbFlag := true;
                                    until GrTimeAccGrpLine.Next = 0;
                                end;
                            end;
                        end;
                    end;

                    if not GbFlag then begin
                        if GrCASE."If Time Account No. (4)" <> '' then begin
                            if GcTAGr <> '' then begin
                                GbFlag := false;
                                GrTimeAccGrpLine.Reset;
                                GrTimeAccGrpLine.SetRange("Time Account Group No.", GcTAGr);
                                if GrTimeAccGrpLine.Find('-') then begin
                                    repeat
                                        if GrTimeAccGrpLine."Time Account No." = GrCASE."If Time Account No. (4)" then
                                            GbFlag := true;
                                    until GrTimeAccGrpLine.Next = 0;
                                end;
                            end;
                        end;
                    end;

                    if not GbFlag then begin
                        if GrCASE."Time Account No. (4)" <> '' then begin
                            if GcTAGr <> '' then begin
                                GbFlag := false;
                                GrTimeAccGrpLine.Reset;
                                GrTimeAccGrpLine.SetRange("Time Account Group No.", GcTAGr);
                                if GrTimeAccGrpLine.Find('-') then begin
                                    repeat
                                        if GrTimeAccGrpLine."Time Account No." = GrCASE."Time Account No. (4)" then
                                            GbFlag := true;
                                    until GrTimeAccGrpLine.Next = 0;
                                end;
                            end;
                        end;
                    end;

                    if not GbFlag then begin
                        if GrCASE."Then Time Account No. (5)" <> '' then begin
                            if GcTAGr <> '' then begin
                                GbFlag := false;
                                GrTimeAccGrpLine.Reset;
                                GrTimeAccGrpLine.SetRange("Time Account Group No.", GcTAGr);
                                if GrTimeAccGrpLine.Find('-') then begin
                                    repeat
                                        if GrTimeAccGrpLine."Time Account No." = GrCASE."Then Time Account No. (5)" then
                                            GbFlag := true;
                                    until GrTimeAccGrpLine.Next = 0;
                                end;
                            end;
                        end;
                    end;

                    if not GbFlag then begin
                        if GrCASE."Time Account No. (5)" <> '' then begin
                            if GcTAGr <> '' then begin
                                GbFlag := false;
                                GrTimeAccGrpLine.Reset;
                                GrTimeAccGrpLine.SetRange("Time Account Group No.", GcTAGr);
                                if GrTimeAccGrpLine.Find('-') then begin
                                    repeat
                                        if GrTimeAccGrpLine."Time Account No." = GrCASE."Then Time Account No. (5)" then
                                            GbFlag := true;
                                    until GrTimeAccGrpLine.Next = 0;
                                end;
                            end;
                        end;
                    end;

                    if not GbFlag then begin
                        if GrCASE."Algorithm No. (5)" <> '' then begin
                            if GcTAGr <> '' then begin
                                GbFlag := false;
                                GrTimeAccGrpLine.Reset;
                                GrTimeAccGrpLine.SetRange("Time Account Group No.", GcTAGr);
                                if GrTimeAccGrpLine.Find('-') then begin
                                    repeat
                                        GrAlgorihmLine.Reset;
                                        GrAlgorihmLine.SetRange("Algorithm No.", GrCASE."Algorithm No. (5)");
                                        if GrAlgorihmLine.Find('-') then begin
                                            repeat
                                                if GrAlgorihmLine."Time Account No." = GrCASE."Algorithm No. (5)" then
                                                    GbFlag := true;
                                            until GrAlgorihmLine.Next = 0;
                                        end;
                                    until GrTimeAccGrpLine.Next = 0;
                                end;
                            end;
                        end;
                    end;

                    if not GbFlag then begin
                        if GrCASE."Then Time Account No. (6)" <> '' then begin
                            if GcTAGr <> '' then begin
                                GbFlag := false;
                                GrTimeAccGrpLine.Reset;
                                GrTimeAccGrpLine.SetRange("Time Account Group No.", GcTAGr);
                                if GrTimeAccGrpLine.Find('-') then begin
                                    repeat
                                        if GrTimeAccGrpLine."Time Account No." = GrCASE."Then Time Account No. (6)" then
                                            GbFlag := true;
                                    until GrTimeAccGrpLine.Next = 0;
                                end;
                            end;
                        end;
                    end;

                    if not GbFlag then begin
                        if GrCASE."Time Account No. (6)" <> '' then begin
                            if GcTAGr <> '' then begin
                                GbFlag := false;
                                GrTimeAccGrpLine.Reset;
                                GrTimeAccGrpLine.SetRange("Time Account Group No.", GcTAGr);
                                if GrTimeAccGrpLine.Find('-') then begin
                                    repeat
                                        if GrTimeAccGrpLine."Time Account No." = GrCASE."Then Time Account No. (6)" then
                                            GbFlag := true;
                                    until GrTimeAccGrpLine.Next = 0;
                                end;
                            end;
                        end;
                    end;

                    if not GbFlag then begin
                        if GrCASE."Algorithm No. (6)" <> '' then begin
                            if GcTAGr <> '' then begin
                                GbFlag := false;
                                GrTimeAccGrpLine.Reset;
                                GrTimeAccGrpLine.SetRange("Time Account Group No.", GcTAGr);
                                if GrTimeAccGrpLine.Find('-') then begin
                                    repeat
                                        GrAlgorihmLine.Reset;
                                        GrAlgorihmLine.SetRange("Algorithm No.", GrCASE."Algorithm No. (6)");
                                        if GrAlgorihmLine.Find('-') then begin
                                            repeat
                                                if GrAlgorihmLine."Time Account No." = GrCASE."Algorithm No. (6)" then
                                                    GbFlag := true;
                                            until GrAlgorihmLine.Next = 0;
                                        end;
                                    until GrTimeAccGrpLine.Next = 0;
                                end;
                            end;
                        end;
                    end;

                    if not GbFlag then begin
                        if GrCASE."Then Time Account No. (7)" <> '' then begin
                            if GcTAGr <> '' then begin
                                GbFlag := false;
                                GrTimeAccGrpLine.Reset;
                                GrTimeAccGrpLine.SetRange("Time Account Group No.", GcTAGr);
                                if GrTimeAccGrpLine.Find('-') then begin
                                    repeat
                                        if GrTimeAccGrpLine."Time Account No." = GrCASE."Then Time Account No. (7)" then
                                            GbFlag := true;
                                    until GrTimeAccGrpLine.Next = 0;
                                end;
                            end;
                        end;
                    end;

                    if not GbFlag then begin
                        if GrCASE."Time Account No. (7)" <> '' then begin
                            if GcTAGr <> '' then begin
                                GbFlag := false;
                                GrTimeAccGrpLine.Reset;
                                GrTimeAccGrpLine.SetRange("Time Account Group No.", GcTAGr);
                                if GrTimeAccGrpLine.Find('-') then begin
                                    repeat
                                        if GrTimeAccGrpLine."Time Account No." = GrCASE."Then Time Account No. (7)" then
                                            GbFlag := true;
                                    until GrTimeAccGrpLine.Next = 0;
                                end;
                            end;
                        end;
                    end;

                    if not GbFlag then begin
                        if GrCASE."Algorithm No. (7)" <> '' then begin
                            if GcTAGr <> '' then begin
                                GbFlag := false;
                                GrTimeAccGrpLine.Reset;
                                GrTimeAccGrpLine.SetRange("Time Account Group No.", GcTAGr);
                                if GrTimeAccGrpLine.Find('-') then begin
                                    repeat
                                        GrAlgorihmLine.Reset;
                                        GrAlgorihmLine.SetRange("Algorithm No.", GrCASE."Algorithm No. (7)");
                                        if GrAlgorihmLine.Find('-') then begin
                                            repeat
                                                if GrAlgorihmLine."Time Account No." = GrCASE."Algorithm No. (7)" then
                                                    GbFlag := true;
                                            until GrAlgorihmLine.Next = 0;
                                        end;
                                    until GrTimeAccGrpLine.Next = 0;
                                end;
                            end;
                        end;
                    end;
                end;

                if GbFlag then begin
                    GiRecCount := GiRecCount + 1;
                    "Variable Structure Report/T".Init;
                    "Variable Structure Report/T"."Code 1" := PadStr((GcUserID + GtPoint), 50) + Format(GiRecCount);
                    "Variable Structure Report/T".Insert;
                    "Variable Structure Report/T"."Code 3" := GcUserID;
                    "Variable Structure Report/T"."Code 4" := Format(GiRecCount);
                    "Variable Structure Report/T"."Code 2" := GrCASE."No.";
                    "Variable Structure Report/T"."Code 5" := 'IF';

                    "Variable Structure Report/T"."Code 6" := GrCASE."If Time Account No. (1)";
                    "Variable Structure Report/T"."Shorttext 1" := Format(GrCASE."Comp. Operator (1)");
                    "Variable Structure Report/T"."Code 7" := GrCASE."Time Account No. (1)";
                    "Variable Structure Report/T"."Decimal 1" := GrCASE."Constant (Min/Day) (1)";
                    "Variable Structure Report/T"."Shorttext 2" := Format(GrCASE."and/or (1)");

                    "Variable Structure Report/T"."Code 8" := GrCASE."If Time Account No. (2)";
                    "Variable Structure Report/T"."Shorttext 3" := Format(GrCASE."Comp. Operator (2)");
                    "Variable Structure Report/T"."Code 9" := GrCASE."Time Account No. (2)";
                    "Variable Structure Report/T"."Decimal 2" := GrCASE."Constant (Min/Day) (2)";
                    "Variable Structure Report/T"."Shorttext 4" := Format(GrCASE."and/or (2)");

                    "Variable Structure Report/T"."Code 10" := GrCASE."If Time Account No. (3)";
                    "Variable Structure Report/T"."Shorttext 5" := Format(GrCASE."Comp. Operator (3)");
                    "Variable Structure Report/T"."Code 11" := GrCASE."Time Account No. (3)";
                    "Variable Structure Report/T"."Decimal 3" := GrCASE."Constant (Min/Day) (3)";
                    "Variable Structure Report/T"."Shorttext 6" := Format(GrCASE."and/or (3)");

                    "Variable Structure Report/T"."Code 12" := GrCASE."If Time Account No. (4)";
                    "Variable Structure Report/T"."Shorttext 7" := Format(GrCASE."Comp. Operator (4)");
                    "Variable Structure Report/T"."Code 13" := GrCASE."Time Account No. (4)";
                    "Variable Structure Report/T"."Decimal 4" := GrCASE."Constant (Min/Day) (4)";
                    "Variable Structure Report/T".Modify;

                    GiRecCount := GiRecCount + 1;
                    "Variable Structure Report/T".Init;
                    "Variable Structure Report/T"."Code 1" := PadStr((GcUserID + GtPoint), 50) + Format(GiRecCount);
                    "Variable Structure Report/T".Insert;
                    "Variable Structure Report/T"."Code 3" := GcUserID;
                    "Variable Structure Report/T"."Code 4" := Format(GiRecCount);
                    "Variable Structure Report/T"."Code 2" := GrCASE."No.";
                    "Variable Structure Report/T"."Code 5" := 'THEN';

                    "Variable Structure Report/T"."Code 6" := GrCASE."Then Time Account No. (5)";
                    "Variable Structure Report/T"."Shorttext 1" := Format(GrCASE."Allocation (5)");
                    "Variable Structure Report/T"."Code 7" := GrCASE."Time Account No. (5)";
                    "Variable Structure Report/T"."Shorttext 2" := Format(GrCASE."Algorithm No. (5)");
                    "Variable Structure Report/T"."Decimal 1" := GrCASE."Constant (Min/Day) (5)";

                    "Variable Structure Report/T"."Code 8" := GrCASE."Then Time Account No. (6)";
                    "Variable Structure Report/T"."Shorttext 3" := Format(GrCASE."Allocation (6)");
                    "Variable Structure Report/T"."Code 9" := GrCASE."Time Account No. (6)";
                    "Variable Structure Report/T"."Shorttext 4" := Format(GrCASE."Algorithm No. (6)");
                    "Variable Structure Report/T"."Decimal 2" := GrCASE."Constant (Min/Day) (6)";

                    "Variable Structure Report/T"."Code 10" := GrCASE."Then Time Account No. (7)";
                    "Variable Structure Report/T"."Shorttext 5" := Format(GrCASE."Allocation (7)");
                    "Variable Structure Report/T"."Code 11" := GrCASE."Time Account No. (7)";
                    "Variable Structure Report/T"."Shorttext 6" := Format(GrCASE."Algorithm No. (7)");
                    "Variable Structure Report/T"."Decimal 3" := GrCASE."Constant (Min/Day) (7)";
                    "Variable Structure Report/T".Modify;

                    if GrCASE."Algorithm No. (5)" <> '' then begin
                        GrAlgorithm.Reset;
                        GrAlgorithm.SetRange("No.", GrCASE."Algorithm No. (5)");
                        if GrAlgorithm.Find('-') then begin
                            if GrAlgorithm."Constant (Min/Day)" <> 0 then begin
                                GiRecCount := GiRecCount + 1;
                                "Variable Structure Report/T".Init;
                                "Variable Structure Report/T"."Code 1" := PadStr((GcUserID + GtPoint), 50) + Format(GiRecCount);
                                "Variable Structure Report/T".Insert;
                                "Variable Structure Report/T"."Code 3" := GcUserID;
                                "Variable Structure Report/T"."Code 4" := Format(GiRecCount);
                                "Variable Structure Report/T"."Code 2" := GrCASE."No.";
                                "Variable Structure Report/T"."Code 5" := 'ALGO';
                                "Variable Structure Report/T"."Shorttext 1" := Format(GrAlgorithm."Link 1");
                                "Variable Structure Report/T"."Decimal 1" := GrAlgorithm."Constant (Min/Day)";
                                "Variable Structure Report/T".Modify;
                            end;
                        end;
                        GrAlgorihmLine.Reset;
                        GrAlgorihmLine.SetRange("Algorithm No.", GrCASE."Algorithm No. (5)");
                        if GrAlgorihmLine.Find('-') then begin
                            repeat
                                GiRecCount := GiRecCount + 1;
                                "Variable Structure Report/T".Init;
                                "Variable Structure Report/T"."Code 1" := PadStr((GcUserID + GtPoint), 50) + Format(GiRecCount);
                                "Variable Structure Report/T".Insert;
                                "Variable Structure Report/T"."Code 3" := GcUserID;
                                "Variable Structure Report/T"."Code 4" := Format(GiRecCount);
                                "Variable Structure Report/T"."Code 2" := GrCASE."No.";
                                "Variable Structure Report/T"."Code 5" := 'ALGO';
                                "Variable Structure Report/T"."Shorttext 1" := Format(GrAlgorihmLine.Link);
                                "Variable Structure Report/T"."Code 7" := GrAlgorihmLine."Time Account No.";
                                "Variable Structure Report/T".Modify;
                            until GrAlgorihmLine.Next = 0;
                        end;
                    end;
                    if GrCASE."Algorithm No. (6)" <> '' then begin
                        GrAlgorithm.Reset;
                        GrAlgorithm.SetRange("No.", GrCASE."Algorithm No. (6)");
                        if GrAlgorithm.Find('-') then begin
                            if GrAlgorithm."Constant (Min/Day)" <> 0 then begin
                                GiRecCount := GiRecCount + 1;
                                "Variable Structure Report/T".Init;
                                "Variable Structure Report/T"."Code 1" := PadStr((GcUserID + GtPoint), 50) + Format(GiRecCount);
                                "Variable Structure Report/T".Insert;
                                "Variable Structure Report/T"."Code 3" := GcUserID;
                                "Variable Structure Report/T"."Code 4" := Format(GiRecCount);
                                "Variable Structure Report/T"."Code 2" := GrCASE."No.";
                                "Variable Structure Report/T"."Code 5" := 'ALGO';
                                "Variable Structure Report/T"."Shorttext 3" := Format(GrAlgorithm."Link 1");
                                "Variable Structure Report/T"."Decimal 2" := GrAlgorithm."Constant (Min/Day)";
                                "Variable Structure Report/T".Modify;
                            end;
                        end;
                        GrAlgorihmLine.Reset;
                        GrAlgorihmLine.SetRange("Algorithm No.", GrCASE."Algorithm No. (6)");
                        if GrAlgorihmLine.Find('-') then begin
                            repeat
                                GiRecCount := GiRecCount + 1;
                                "Variable Structure Report/T".Init;
                                "Variable Structure Report/T"."Code 1" := PadStr((GcUserID + GtPoint), 50) + Format(GiRecCount);
                                "Variable Structure Report/T".Insert;
                                "Variable Structure Report/T"."Code 3" := GcUserID;
                                "Variable Structure Report/T"."Code 4" := Format(GiRecCount);
                                "Variable Structure Report/T"."Code 2" := GrCASE."No.";
                                "Variable Structure Report/T"."Code 5" := 'ALGO';
                                "Variable Structure Report/T"."Shorttext 3" := Format(GrAlgorihmLine.Link);
                                "Variable Structure Report/T"."Code 9" := GrAlgorihmLine."Time Account No.";
                                "Variable Structure Report/T".Modify;
                            until GrAlgorihmLine.Next = 0;
                        end;
                    end;
                    if GrCASE."Algorithm No. (7)" <> '' then begin
                        GrAlgorithm.Reset;
                        GrAlgorithm.SetRange("No.", GrCASE."Algorithm No. (7)");
                        if GrAlgorithm.Find('-') then begin
                            if GrAlgorithm."Constant (Min/Day)" <> 0 then begin
                                GiRecCount := GiRecCount + 1;
                                "Variable Structure Report/T".Init;
                                "Variable Structure Report/T"."Code 1" := PadStr((GcUserID + GtPoint), 50) + Format(GiRecCount);
                                "Variable Structure Report/T".Insert;
                                "Variable Structure Report/T"."Code 3" := GcUserID;
                                "Variable Structure Report/T"."Code 4" := Format(GiRecCount);
                                "Variable Structure Report/T"."Code 2" := GrCASE."No.";
                                "Variable Structure Report/T"."Code 5" := 'ALGO';
                                "Variable Structure Report/T"."Shorttext 5" := Format(GrAlgorithm."Link 1");
                                "Variable Structure Report/T"."Decimal 3" := GrAlgorithm."Constant (Min/Day)";
                                "Variable Structure Report/T".Modify;
                            end;
                        end;
                        GrAlgorihmLine.Reset;
                        GrAlgorihmLine.SetRange("Algorithm No.", GrCASE."Algorithm No. (7)");
                        if GrAlgorihmLine.Find('-') then begin
                            repeat
                                GiRecCount := GiRecCount + 1;
                                "Variable Structure Report/T".Init;
                                "Variable Structure Report/T"."Code 1" := PadStr((GcUserID + GtPoint), 50) + Format(GiRecCount);
                                "Variable Structure Report/T".Insert;
                                "Variable Structure Report/T"."Code 3" := GcUserID;
                                "Variable Structure Report/T"."Code 4" := Format(GiRecCount);
                                "Variable Structure Report/T"."Code 2" := GrCASE."No.";
                                "Variable Structure Report/T"."Code 5" := 'ALGO';
                                "Variable Structure Report/T"."Shorttext 5" := Format(GrAlgorihmLine.Link);
                                "Variable Structure Report/T"."Code 11" := GrAlgorihmLine."Time Account No.";
                                "Variable Structure Report/T".Modify;
                            until GrAlgorihmLine.Next = 0;
                        end;
                    end;
                end;
            until GrCASE.Next = 0;
        end;
    end;
}

