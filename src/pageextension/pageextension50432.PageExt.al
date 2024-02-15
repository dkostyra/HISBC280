// pageextension 50432 HISpageextension50432 extends PeriodEvaluateTVX
// ToDo : Check if Object still needed
// {
//     // DS01 03.08.2018 Aufruf zum Füllen Lohnjournal Hörmann (Tabelle 50202)
//     // 
//     // ---------------------------------------------------------------
//     // KUMAVISION AG
//     // ---------------------------------------------------------------
//     // No. Update  Date        Dev     ToDo         Description
//     // ---------------------------------------------------------------
//     // 001 KVS006  2018-07-24  stw     153          Extend Job Status with Lost
//     // 002         2020-10-29  stw     1387         Move Code from CheckEmplNum to Codeunit
//     // 
//     // ---------------------------------------------------------------
//     // VK01 31.01.2019 Erstellung Lohnschnittstelle zu Datev //FillIndivHÖRMDatevLohn


//     layout
//     {

//     }
//     actions
//     {

//         addafter("&Summary of payroll data")
//         {
//             // ToDo : Action already exists
//             action("(LAP) Datev Payroll")
//             {
//                 Caption = '(LAP) Datev Payroll';
//                 Image = ReceivablesPayables;

//                 trigger OnAction()
//                 begin
//                     if GiProc = 0 then begin
//                         Error(TgError001);
//                     end else begin
//                         GrRemarkLine.Reset;
//                         GrRemarkLine.SetRange(GrRemarkLine."Table Name", GrRemarkLine."Table Name"::"Log/T");
//                         GrRemarkLine.SetRange(GrRemarkLine."No.", Format(GiProc));
//                         if GrRemarkLine.Find('-') then begin
//                             if GrRemarkLine."Function Code" <> TgField010 then begin
//                                 Error(TgError004);
//                             end;
//                         end else begin
//                             Error(TgError003);
//                         end;
//                     end;

//                     if Confirm(TgText027, false) then begin
//                         FillIndivHÖRMDatevLohn;
//                     end;
//                 end;
//             }
//         }
//         moveafter("F&unctions"; "<Action125>")
//         moveafter("<Action124>"; "<Action100062>")
//     }



//     procedure "FillIndivHÖRMDatevLohn"()
//     var
//         LtFilename1: Text[250];
//         LtFilename2: Text[250];
//         LtFilename3: Text[250];
//         LxFilesendDat1: File;
//         LxFilesendDat2: File;
//         LxFilesendDat3: File;
//         LbFirst1: Boolean;
//         LbFirst2: Boolean;
//         LbFirst3: Boolean;
//         LtRec: Text[250];
//         LtField: Text[10];
//         LiYear: Integer;
//         LiMonth: Integer;
//         LiDay: Integer;
//         LbLoop: Boolean;
//         LdDate: Date;
//         LnBal: Decimal;
//         LiI: Integer;
//         LnI: Decimal;
//         LtDec: Text[80];
//         LnDecimal: Decimal;
//         LcTimeAcc1: Code[20];
//         LcTimeAcc2: Code[20];
//         LcTimeAccAbs: Code[20];
//         LcPayTypeIndiv: Code[20];
//         LbFlag: Boolean;
//         LcTimeAccHr: Code[20];
//     begin
//         //FillIndivHÖRMDatevLohn
//         //vk01

//         GrSetup3.Get('1');

//         if GrSetup."CC/Payroll Dest. Path/Sums 1" <> '' then begin
//             LxFilesendDat1.CreateTempFile;
//             LtFilename1 := LxFilesendDat1.Name;
//         end else begin
//             Message(TgText021);
//             exit;
//         end;

//         GwWindowMain.Open(TgField001 + TgField002);
//         LxFilesendDat1.TextMode(true);

//         if GrSetup3."HÖR/DATEVCompanyNo" = '' then begin
//             LtRec := '20697;10714;';
//         end else begin
//             LtRec := GrSetup3."HÖR/DATEVCompanyNo" + ';';
//             LtRec := LtRec + GrSetup3."HÖR/DATEVConsultantNo" + ';';
//         end;

//         LiMonth := Date2DMY(GdFrDat, 2);
//         LtField := Format(LiMonth);
//         while StrLen(LtField) < 2 do begin
//             LtField := '0' + LtField;
//         end;
//         LtRec := LtRec + LtField + '/';
//         LiYear := Date2DMY(GdFrDat, 3);
//         LtField := Format(LiYear);
//         while StrLen(LtField) < 2 do begin
//             LtField := '0' + LtField;
//         end;
//         LtRec := LtRec + LtField;
//         LxFilesendDat1.Write(LtRec);

//         GrEmployee.Reset;
//         GrEmployee.SetRange(GrEmployee."All Modules Inactive", false);
//         GrEmployee.SetRange(GrEmployee."Payroll/Absent Int. Inactive", false);
//         GrEmployee.SetRange(GrEmployee."Payroll Integration Inactive", false);
//         if GtFilterPayGroup <> '' then
//             GrEmployee.SetFilter(GrEmployee."Pay Group No.", GtFilterPayGroup);
//         GlobalFilter;

//         if GrEmployee.Find('-') then begin
//             repeat
//                 LbLoop := false;
//                 if not GuStdServices.TvUserCheck(GrEmployee, false) then begin
//                     LbLoop := true;
//                 end;
//                 if not LbLoop then begin
//                     GwWindowMain.Update(1, GrEmployee."No.");
//                     GwWindowMain.Update(2, GrEmployee.Name);

//                     GrPeriodEntry.Reset;
//                     GrPeriodEntry.SetRange(GrPeriodEntry."Employee No.", GrEmployee."No.");
//                     GrPeriodEntry.SetRange(GrPeriodEntry."Process No.", GiProc);
//                     GrPeriodEntry.SetRange(GrPeriodEntry."Integrated Pay", false);
//                     if GrPeriodEntry.Find('-') then begin
//                         repeat
//                             if (GrPeriodEntry."Pay Type" <> '') and (GrPeriodEntry."Pay Type" <> '9999') then begin
//                                 if GrTimeAcc.Get(GrPeriodEntry."Time Account No.") then begin
//                                     if (GrPeriodEntry."Time Account Value" <> 0) or ((GrPeriodEntry."Time Account Value" = 0) and
//                                        (GrTimeAcc."Pay Integration Zero Values" = true)) then begin

//                                         if LbFirst1 then begin
//                                             LbFirst1 := false;

//                                             if GrSetup3."HÖR/DATEVCompanyNo" = '' then begin
//                                                 LtRec := '20697;10714;';
//                                             end else begin
//                                                 LtRec := GrSetup3."HÖR/DATEVCompanyNo" + ';';
//                                                 LtRec := LtRec + GrSetup3."HÖR/DATEVConsultantNo" + ';';
//                                             end;

//                                             LiMonth := Date2DMY(GrPeriodEntry."From Period Date", 2);
//                                             LtField := Format(LiMonth);
//                                             while StrLen(LtField) < 2 do begin
//                                                 LtField := '0' + LtField;
//                                             end;
//                                             LtRec := LtRec + LtField + '/';
//                                             LiYear := Date2DMY(GrPeriodEntry."From Period Date", 3);
//                                             LtField := Format(LiYear);
//                                             while StrLen(LtField) < 2 do begin
//                                                 LtField := '0' + LtField;
//                                             end;
//                                             LtRec := LtRec + LtField;
//                                             LxFilesendDat1.Write(LtRec);
//                                         end;

//                                         if GrEmployee."Employee No. - Payroll" <> '' then begin
//                                             LtRec := GrEmployee."Employee No. - Payroll" + ';;;';
//                                         end else begin
//                                             if Evaluate(LiI, GrEmployee."No.") then begin
//                                                 LtRec := Format(LiI) + ';;;';
//                                             end else begin
//                                                 LtRec := GrEmployee."No." + ';;;';
//                                             end;
//                                         end;
//                                         LtRec := LtRec + GrPeriodEntry."Pay Type" + ';;;';

//                                         LnDecimal := Round(GrPeriodEntry."Time Account Value", 0.01, '=');
//                                         if LnDecimal <> 0 then begin
//                                             LnI := Round(LnDecimal, 1);
//                                             if LnI = LnDecimal then begin
//                                                 LtDec := Format(LnDecimal) + ',00';
//                                             end else begin
//                                                 LnI := Round(LnDecimal * 10, 1);
//                                                 if LnI = LnDecimal * 10 then begin
//                                                     LtDec := Format(LnDecimal, 0) + '0';
//                                                 end else begin
//                                                     LtDec := Format(LnDecimal, 0);
//                                                 end;
//                                             end;
//                                         end;

//                                         LtRec := LtRec + LtDec + ';;;;';
//                                         LxFilesendDat1.Write(LtRec);

//                                     end;
//                                 end;
//                             end;
//                         until GrPeriodEntry.Next = 0;
//                     end;

//                     LcTimeAcc1 := '';
//                     LcTimeAcc2 := '';
//                     LcTimeAccAbs := '';
//                     GdDate := GdFrDat;
//                     repeat
//                         if GrTimePlan.Get(GrEmployee."No.", GdDate) then begin
//                             if (GrTimePlan."TA No. Absent Day 1" <> '') and (GrTimePlan."TA No. Absent Day 2" <> '') and
//                                (GrTimePlan."TA No. Absent Day 1" = GrTimePlan."TA No. Absent Day 2") then begin
//                                 if (GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 1") = true) and
//                                    (GrTimeAcc."Pay Type/Absent Day" <> '') then begin
//                                     LbFlag := true;
//                                     if GcFilterTAGroup <> '' then begin
//                                         LbFlag := false;
//                                         GrTAGrLine.Reset;
//                                         GrTAGrLine.SetRange(GrTAGrLine."Time Account Group No.", GcFilterTAGroup);
//                                         if GrTAGrLine.Find('-') then begin
//                                             repeat
//                                                 if GrTAGrLine."Time Account No." <> '' then begin
//                                                     if (GrTAGrLine."Time Account No." = GrTimeAcc."No.") then begin
//                                                         LbFlag := true;
//                                                     end;
//                                                 end;
//                                             until (LbFlag = true) or (GrTAGrLine.Next = 0);
//                                         end;
//                                     end;
//                                     if LbFlag then begin
//                                         LcTimeAcc1 := GrTimePlan."TA No. Absent Day 1";
//                                         LcTimeAcc2 := GrTimePlan."TA No. Absent Day 2";
//                                         LcTimeAccAbs := GrTimeAcc."Pay Type/Absent Day";
//                                         if GrTimeAcc."Time Acc. No. - Absent Day/H" = '' then begin
//                                             LcTimeAccHr := GrTimeAcc."Datev/AK";
//                                         end else begin
//                                             LcTimeAccHr := GrTimeAcc."Time Acc. No. - Absent Day/H";
//                                         end;

//                                         if GrEmployee."Employee No. - Payroll" <> '' then begin
//                                             LtRec := GrEmployee."Employee No. - Payroll" + ';';
//                                         end else begin
//                                             if Evaluate(LiI, GrEmployee."No.") then begin
//                                                 LtRec := Format(LiI) + ';';
//                                             end else begin
//                                                 LtRec := GrEmployee."No." + ';';
//                                             end;
//                                         end;

//                                         LtRec := LtRec + Format(Date2DMY(GdDate, 1)) + ';' + LcTimeAccAbs + ';';

//                                         if GrEmployee."Pay Group No." = 'GEW' then begin
//                                             LcPayTypeIndiv := GrTimeAcc."Import-Code Absent Day";
//                                         end else begin
//                                             LcPayTypeIndiv := '';
//                                         end;
//                                         LtRec := LtRec + LcPayTypeIndiv + ';';

//                                         LnDecimal := 0;
//                                         GrTimeEntry.Reset;
//                                         GrTimeEntry.SetRange(GrTimeEntry."Employee No.", GrEmployee."No.");
//                                         GrTimeEntry.SetRange(GrTimeEntry."Current Date", GdDate);
//                                         GrTimeEntry.SetRange(GrTimeEntry."Time Account No.", LcTimeAccHr);
//                                         if GrTimeEntry.Find('-') then begin
//                                             repeat
//                                                 LnDecimal := LnDecimal + GrTimeEntry."Time Account Value";
//                                             until GrTimeEntry.Next = 0;
//                                         end;
//                                         if LnDecimal <> 0 then begin
//                                             LnI := Round(LnDecimal, 1);
//                                             if LnI = LnDecimal then begin
//                                                 LtDec := Format(LnDecimal) + ',00';
//                                             end else begin
//                                                 LnI := Round(LnDecimal * 10, 1);
//                                                 if LnI = LnDecimal * 10 then begin
//                                                     LtDec := Format(LnDecimal, 0) + '0';
//                                                 end else begin
//                                                     LtDec := Format(LnDecimal, 0);
//                                                 end;
//                                             end;

//                                             LtRec := LtRec + LtDec + ';';

//                                             LnDecimal := 0;
//                                             GrTimeEntry.Reset;
//                                             GrTimeEntry.SetRange(GrTimeEntry."Employee No.", GrEmployee."No.");
//                                             GrTimeEntry.SetRange(GrTimeEntry."Current Date", GdDate);
//                                             GrTimeEntry.SetRange(GrTimeEntry."Time Account No.", GrTimeAcc."No.");
//                                             if GrTimeEntry.Find('-') then begin
//                                                 repeat
//                                                     LnDecimal := LnDecimal + GrTimeEntry."Time Account Value";
//                                                 until GrTimeEntry.Next = 0;
//                                             end;
//                                             if LnDecimal <> 0 then begin
//                                                 LnI := Round(LnDecimal, 1);
//                                                 if LnI = LnDecimal then begin
//                                                     LtDec := Format(LnDecimal) + ',00';
//                                                 end else begin
//                                                     LnI := Round(LnDecimal * 10, 1);
//                                                     if LnI = LnDecimal * 10 then begin
//                                                         LtDec := Format(LnDecimal, 0) + '0';
//                                                     end else begin
//                                                         LtDec := Format(LnDecimal, 0);
//                                                     end;
//                                                 end;
//                                             end;
//                                             LtRec := LtRec + LtDec + ';;;;;';
//                                             LxFilesendDat1.Write(LtRec);
//                                         end;
//                                     end;
//                                 end;
//                             end else begin
//                                 if GrTimePlan."TA No. Absent Day 1" <> '' then begin
//                                     if (GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 1") = true) and
//                                        (GrTimeAcc."Pay Type/Absent Day" <> '') then begin
//                                         LbFlag := true;
//                                         if GcFilterTAGroup <> '' then begin
//                                             LbFlag := false;
//                                             GrTAGrLine.Reset;
//                                             GrTAGrLine.SetRange(GrTAGrLine."Time Account Group No.", GcFilterTAGroup);
//                                             if GrTAGrLine.Find('-') then begin
//                                                 repeat
//                                                     if GrTAGrLine."Time Account No." <> '' then begin
//                                                         if (GrTAGrLine."Time Account No." = GrTimeAcc."No.") then begin
//                                                             LbFlag := true;
//                                                         end;
//                                                     end;
//                                                 until (LbFlag = true) or (GrTAGrLine.Next = 0);
//                                             end;
//                                         end;
//                                         if LbFlag then begin
//                                             LcTimeAcc1 := GrTimePlan."TA No. Absent Day 1";
//                                             LcTimeAccAbs := GrTimeAcc."Pay Type/Absent Day";
//                                             if GrTimeAcc."Time Acc. No. - Absent Day/H" = '' then begin
//                                                 LcTimeAccHr := GrTimeAcc."Datev/AK";
//                                             end else begin
//                                                 LcTimeAccHr := GrTimeAcc."Time Acc. No. - Absent Day/H";
//                                             end;

//                                             if GrEmployee."Pay Group No." = 'GEW' then begin
//                                                 LtRec := GrEmployee."Employee No. - Payroll" + ';';
//                                             end else begin
//                                                 if Evaluate(LiI, GrEmployee."No.") then begin
//                                                     LtRec := Format(LiI) + ';';
//                                                 end else begin
//                                                     LtRec := GrEmployee."No." + ';';
//                                                 end;
//                                             end;

//                                             LtRec := LtRec + Format(Date2DMY(GdDate, 1)) + ';' + LcTimeAccAbs + ';';

//                                             if GrEmployee."Division No." = '2' then begin
//                                                 LcPayTypeIndiv := GrTimeAcc."Pay Type Individual";
//                                             end else begin
//                                                 LcPayTypeIndiv := '';
//                                             end;
//                                             LtRec := LtRec + LcPayTypeIndiv + ';';

//                                             LnDecimal := 0;
//                                             GrTimeEntry.Reset;
//                                             GrTimeEntry.SetRange(GrTimeEntry."Employee No.", GrEmployee."No.");
//                                             GrTimeEntry.SetRange(GrTimeEntry."Current Date", GdDate);
//                                             GrTimeEntry.SetRange(GrTimeEntry."Time Account No.", LcTimeAccHr);
//                                             if GrTimeEntry.Find('-') then begin
//                                                 repeat
//                                                     LnDecimal := LnDecimal + GrTimeEntry."Time Account Value";
//                                                 until GrTimeEntry.Next = 0;
//                                             end;
//                                             if LnDecimal <> 0 then begin
//                                                 LnI := Round(LnDecimal, 1);
//                                                 if LnI = LnDecimal then begin
//                                                     LtDec := Format(LnDecimal) + ',00';
//                                                 end else begin
//                                                     LnI := Round(LnDecimal * 10, 1);
//                                                     if LnI = LnDecimal * 10 then begin
//                                                         LtDec := Format(LnDecimal, 0) + '0';
//                                                     end else begin
//                                                         LtDec := Format(LnDecimal, 0);
//                                                     end;
//                                                 end;

//                                                 LtRec := LtRec + LtDec + ';';

//                                                 LnDecimal := 0;
//                                                 GrTimeEntry.Reset;
//                                                 GrTimeEntry.SetRange(GrTimeEntry."Employee No.", GrEmployee."No.");
//                                                 GrTimeEntry.SetRange(GrTimeEntry."Current Date", GdDate);
//                                                 GrTimeEntry.SetRange(GrTimeEntry."Time Account No.", GrTimeAcc."No.");
//                                                 if GrTimeEntry.Find('-') then begin
//                                                     repeat
//                                                         LnDecimal := LnDecimal + GrTimeEntry."Time Account Value";
//                                                     until GrTimeEntry.Next = 0;
//                                                 end;
//                                                 if LnDecimal <> 0 then begin
//                                                     LnI := Round(LnDecimal, 1);
//                                                     if LnI = LnDecimal then begin
//                                                         LtDec := Format(LnDecimal) + ',00';
//                                                     end else begin
//                                                         LnI := Round(LnDecimal * 10, 1);
//                                                         if LnI = LnDecimal * 10 then begin
//                                                             LtDec := Format(LnDecimal, 0) + '0';
//                                                         end else begin
//                                                             LtDec := Format(LnDecimal, 0);
//                                                         end;
//                                                     end;
//                                                 end;
//                                                 LtRec := LtRec + LtDec + ';;;;;';
//                                                 LxFilesendDat1.Write(LtRec);
//                                             end;
//                                         end;
//                                     end;
//                                 end;
//                                 if GrTimePlan."TA No. Absent Day 2" <> '' then begin
//                                     if (GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 2") = true) and
//                                        (GrTimeAcc."Pay Type/Absent Day" <> '') then begin
//                                         LbFlag := true;
//                                         if GcFilterTAGroup <> '' then begin
//                                             LbFlag := false;
//                                             GrTAGrLine.Reset;
//                                             GrTAGrLine.SetRange(GrTAGrLine."Time Account Group No.", GcFilterTAGroup);
//                                             if GrTAGrLine.Find('-') then begin
//                                                 repeat
//                                                     if GrTAGrLine."Time Account No." <> '' then begin
//                                                         if (GrTAGrLine."Time Account No." = GrTimeAcc."No.") then begin
//                                                             LbFlag := true;
//                                                         end;
//                                                     end;
//                                                 until (LbFlag = true) or (GrTAGrLine.Next = 0);
//                                             end;
//                                         end;
//                                         if LbFlag then begin
//                                             LcTimeAcc2 := GrTimePlan."TA No. Absent Day 2";
//                                             LcTimeAccAbs := GrTimeAcc."Pay Type/Absent Day";
//                                             if GrTimeAcc."Time Acc. No. - Absent Day/H" = '' then begin
//                                                 LcTimeAccHr := GrTimeAcc."Datev/AK";
//                                             end else begin
//                                                 LcTimeAccHr := GrTimeAcc."Time Acc. No. - Absent Day/H";
//                                             end;

//                                             if GrEmployee."Employee No. - Payroll" <> '' then begin
//                                                 LtRec := GrEmployee."Employee No. - Payroll" + ';';
//                                             end else begin
//                                                 if Evaluate(LiI, GrEmployee."No.") then begin
//                                                     LtRec := Format(LiI) + ';';
//                                                 end else begin
//                                                     LtRec := GrEmployee."No." + ';';
//                                                 end;
//                                             end;

//                                             LtRec := LtRec + Format(Date2DMY(GdDate, 1)) + ';' + LcTimeAccAbs + ';';

//                                             if GrEmployee."Pay Group No." = 'GEW' then begin
//                                                 LcPayTypeIndiv := GrTimeAcc."Import-Code Absent Day";
//                                             end else begin
//                                                 LcPayTypeIndiv := '';
//                                             end;
//                                             LtRec := LtRec + LcPayTypeIndiv + ';';

//                                             LnDecimal := 0;
//                                             GrTimeEntry.Reset;
//                                             GrTimeEntry.SetRange(GrTimeEntry."Employee No.", GrEmployee."No.");
//                                             GrTimeEntry.SetRange(GrTimeEntry."Current Date", GdDate);
//                                             GrTimeEntry.SetRange(GrTimeEntry."Time Account No.", LcTimeAccHr);
//                                             if GrTimeEntry.Find('-') then begin
//                                                 repeat
//                                                     LnDecimal := LnDecimal + GrTimeEntry."Time Account Value";
//                                                 until GrTimeEntry.Next = 0;
//                                             end;
//                                             if LnDecimal <> 0 then begin
//                                                 LnI := Round(LnDecimal, 1);
//                                                 if LnI = LnDecimal then begin
//                                                     LtDec := Format(LnDecimal) + ',00';
//                                                 end else begin
//                                                     LnI := Round(LnDecimal * 10, 1);
//                                                     if LnI = LnDecimal * 10 then begin
//                                                         LtDec := Format(LnDecimal, 0) + '0';
//                                                     end else begin
//                                                         LtDec := Format(LnDecimal, 0);
//                                                     end;
//                                                 end;
//                                                 LtRec := LtRec + LtDec + ';';

//                                                 LnDecimal := 0;
//                                                 GrTimeEntry.Reset;
//                                                 GrTimeEntry.SetRange(GrTimeEntry."Employee No.", GrEmployee."No.");
//                                                 GrTimeEntry.SetRange(GrTimeEntry."Current Date", GdDate);
//                                                 GrTimeEntry.SetRange(GrTimeEntry."Time Account No.", GrTimeAcc."No.");
//                                                 if GrTimeEntry.Find('-') then begin
//                                                     repeat
//                                                         LnDecimal := LnDecimal + GrTimeEntry."Time Account Value";
//                                                     until GrTimeEntry.Next = 0;
//                                                 end;
//                                                 if LnDecimal <> 0 then begin
//                                                     LnI := Round(LnDecimal, 1);
//                                                     if LnI = LnDecimal then begin
//                                                         LtDec := Format(LnDecimal) + ',00';
//                                                     end else begin
//                                                         LnI := Round(LnDecimal * 10, 1);
//                                                         if LnI = LnDecimal * 10 then begin
//                                                             LtDec := Format(LnDecimal, 0) + '0';
//                                                         end else begin
//                                                             LtDec := Format(LnDecimal, 0);
//                                                         end;
//                                                     end;
//                                                 end;
//                                                 LtRec := LtRec + LtDec + ';;;;;';
//                                                 LxFilesendDat1.Write(LtRec);
//                                             end;
//                                         end;
//                                     end;
//                                 end;
//                             end;
//                         end;

//                         if not GrEmployee."Absent Integration Inactive" then begin
//                             GoRegion := GrSetup."GE/State No.";
//                             if GrEmployee."State No." > 0 then
//                                 GoRegion := GrEmployee."State No.";
//                             GrCalendar.Reset;
//                             GrCalendar.SetRange(GrCalendar."State No.", GoRegion);
//                             GrCalendar.SetRange(GrCalendar."Current Date", GdDate);
//                             if GrCalendar.Find('-') then begin
//                                 if (GrCalendar."TA No. Public Holiday" <> '') and
//                                    (GrTimeAcc.Get(GrCalendar."TA No. Public Holiday") = true) then begin
//                                     if GrTimeAcc."Pay Type/Absent Day" <> '' then begin
//                                         LbFlag := true;
//                                         if GrTimeAcc."ineff. TAGrp/Abs./Empl./D/Hrs." <> '' then begin
//                                             if GrTimePlan.Get(GrEmployee."No.", GdDate) then begin
//                                                 if (GrTimePlan."TA No. Absent Day 1" <> '') and (GrTimePlan."TA No. Absent Day 2" <> '') and
//                                                    (GrTimePlan."TA No. Absent Day 1" = GrTimePlan."TA No. Absent Day 2") then begin
//                                                     GrTAGrLine.Reset;
//                                                     GrTAGrLine.SetRange(GrTAGrLine."Time Account Group No.", GrTimeAcc."ineff. TAGrp/Abs./Empl./D/Hrs.");
//                                                     if GrTAGrLine.Find('-') then begin
//                                                         repeat
//                                                             if GrTAGrLine."Time Account No." <> '' then begin
//                                                                 if (GrTAGrLine."Time Account No." = GrTimePlan."TA No. Absent Day 1") then begin
//                                                                     LbFlag := false;
//                                                                 end;
//                                                             end;
//                                                         until (LbFlag = false) or (GrTAGrLine.Next = 0);
//                                                     end;
//                                                 end;
//                                             end;
//                                         end;
//                                         if LbFlag then begin
//                                             LcTimeAcc1 := GrCalendar."TA No. Public Holiday";
//                                             LcTimeAccAbs := GrTimeAcc."Pay Type/Absent Day";
//                                             if GrTimeAcc."Time Acc. No. - Absent Day/H" = '' then begin
//                                                 LcTimeAccHr := GrTimeAcc."Datev/AK";
//                                             end else begin
//                                                 LcTimeAccHr := GrTimeAcc."Time Acc. No. - Absent Day/H";
//                                             end;

//                                             if GrEmployee."Employee No. - Payroll" <> '' then begin
//                                                 LtRec := GrEmployee."Employee No. - Payroll" + ';';
//                                             end else begin
//                                                 if Evaluate(LiI, GrEmployee."No.") then begin
//                                                     LtRec := Format(LiI) + ';';
//                                                 end else begin
//                                                     LtRec := GrEmployee."No." + ';';
//                                                 end;
//                                             end;

//                                             LtRec := LtRec + Format(Date2DMY(GdDate, 1)) + ';' + LcTimeAccAbs + ';';

//                                             if GrEmployee."Pay Group No." = 'GEW' then begin
//                                                 LcPayTypeIndiv := GrTimeAcc."Import-Code Absent Day";
//                                             end else begin
//                                                 LcPayTypeIndiv := '';
//                                             end;

//                                             LtRec := LtRec + LcPayTypeIndiv + ';';

//                                             LnDecimal := 0;
//                                             GrTimeEntry.Reset;
//                                             GrTimeEntry.SetRange(GrTimeEntry."Employee No.", GrEmployee."No.");
//                                             GrTimeEntry.SetRange(GrTimeEntry."Current Date", GdDate);
//                                             GrTimeEntry.SetRange(GrTimeEntry."Time Account No.", LcTimeAccHr);
//                                             if GrTimeEntry.Find('-') then begin
//                                                 repeat
//                                                     LnDecimal := LnDecimal + GrTimeEntry."Time Account Value";
//                                                 until GrTimeEntry.Next = 0;
//                                             end;
//                                             if LnDecimal <> 0 then begin
//                                                 LnI := Round(LnDecimal, 1);
//                                                 if LnI = LnDecimal then begin
//                                                     LtDec := Format(LnDecimal) + ',00';
//                                                 end else begin
//                                                     LnI := Round(LnDecimal * 10, 1);
//                                                     if LnI = LnDecimal * 10 then begin
//                                                         LtDec := Format(LnDecimal, 0) + '0';
//                                                     end else begin
//                                                         LtDec := Format(LnDecimal, 0);
//                                                     end;
//                                                 end;
//                                                 LtRec := LtRec + LtDec + ';';

//                                                 LnDecimal := 0;
//                                                 GrTimeEntry.Reset;
//                                                 GrTimeEntry.SetRange(GrTimeEntry."Employee No.", GrEmployee."No.");
//                                                 GrTimeEntry.SetRange(GrTimeEntry."Current Date", GdDate);
//                                                 GrTimeEntry.SetRange(GrTimeEntry."Time Account No.", GrTimeAcc."No.");
//                                                 if GrTimeEntry.Find('-') then begin
//                                                     repeat
//                                                         LnDecimal := LnDecimal + GrTimeEntry."Time Account Value";
//                                                     until GrTimeEntry.Next = 0;
//                                                 end;
//                                                 if LnDecimal <> 0 then begin
//                                                     LnI := Round(LnDecimal, 1);
//                                                     if LnI = LnDecimal then begin
//                                                         LtDec := Format(LnDecimal) + ',00';
//                                                     end else begin
//                                                         LnI := Round(LnDecimal * 10, 1);
//                                                         if LnI = LnDecimal * 10 then begin
//                                                             LtDec := Format(LnDecimal, 0) + '0';
//                                                         end else begin
//                                                             LtDec := Format(LnDecimal, 0);
//                                                         end;
//                                                     end;
//                                                 end;
//                                                 LtRec := LtRec + LtDec + ';;;;;';
//                                                 LxFilesendDat1.Write(LtRec);
//                                             end;
//                                         end;
//                                     end;
//                                 end;
//                             end;
//                         end;
//                         GdDate := GdDate + 1;
//                     until GdDate > GdToDat;
//                 end;
//             until GrEmployee.Next = 0;
//         end;

//         if not GbTestintegration then begin
//             GiProcOld := GiProc;
//             GrRemarkLine.Reset;
//             GrRemarkLine.SetCurrentKey(GrRemarkLine."Process No.");
//             GrRemarkLine.SetRange(GrRemarkLine."Table Name", GrRemarkLine."Table Name"::"Log/T");
//             if GrRemarkLine.Find('+') then begin
//                 GiProc := GrRemarkLine."Process No." + 1;
//             end else begin
//                 GiProc := 1;
//             end;
//             GrRemarkLine.Init;
//             GrRemarkLine."Table Name" := GrRemarkLine."Table Name"::"Log/T";
//             GrRemarkLine."No." := Format(GiProc);
//             GrRemarkLine."Line No." := 10000;
//             GrRemarkLine.Insert;
//             GrRemarkLine."Process No." := GiProc;
//             GrRemarkLine."Entry Date" := Today;
//             GrRemarkLine."Entry Time" := Time;
//             GrRemarkLine."Created by User No." := UpperCase(UserId);
//             GrRemarkLine."From Period Date" := GdFrDat;
//             GrRemarkLine."To Period Date" := GdToDat;
//             GrRemarkLine."Function Code" := TgField027;
//             GrRemarkLine."Function Description" := TgField028;
//             GrRemarkLine."Pay Group Filter" := GtFilterPayGroup;
//             if GtDestCompany <> '' then begin
//                 GrRemarkLine.Company := GtDestCompany;
//             end else begin
//                 GrRemarkLine.Company := CompanyName;
//             end;
//             GrRemarkLine."Processed Process No." := GiProcOld;
//             GrRemarkLine."Employee Filter" := GtFilterEmployee;
//             GrRemarkLine."Department Filter" := GtFilterDepartment;
//             GrRemarkLine."Division Filter" := GtFilterDivision;
//             GrRemarkLine."Activity Filter" := GtFilterActivity;
//             GrRemarkLine."Company Filter" := GtFilterComp;
//             GrRemarkLine."Group 1 Filter" := GtFilterGroup1;
//             GrRemarkLine."Group 2 Filter" := GtFilterGroup2;
//             GrRemarkLine."Group 3 Filter" := GtFilterGroup3;
//             GrRemarkLine."Time Object Filter" := GtFilterTimeObj;
//             GrRemarkLine."Period Date + 1 Inactive" := GbPerDatPlus1Dea;
//             GrRemarkLine.Modify;

//             GrRemarkLine.Reset;
//             GrRemarkLine.SetCurrentKey(GrRemarkLine."Process No.");
//             GrRemarkLine.SetRange(GrRemarkLine."Table Name", GrRemarkLine."Table Name"::"Log/T");
//             if GrRemarkLine.Find('+') then begin
//                 GiProc := GrRemarkLine."Process No." + 1;
//             end else begin
//                 GiProc := 1;
//             end;
//             GrRemarkLine.Init;
//             GrRemarkLine."Table Name" := GrRemarkLine."Table Name"::"Log/T";
//             GrRemarkLine."No." := Format(GiProc);
//             GrRemarkLine."Line No." := 10000;
//             GrRemarkLine.Insert;
//             GrRemarkLine."Process No." := GiProc;
//             GrRemarkLine."Entry Date" := Today;
//             GrRemarkLine."Entry Time" := Time;
//             GrRemarkLine."Created by User No." := UpperCase(UserId);
//             GrRemarkLine."From Period Date" := GdFrDat;
//             GrRemarkLine."To Period Date" := GdToDat;
//             GrRemarkLine."Function Code" := TgField017;
//             GrRemarkLine."Function Description" := TgField018;
//             GrRemarkLine."Pay Group Filter" := GtFilterPayGroup;
//             if GtDestCompany <> '' then begin
//                 GrRemarkLine.Company := GtDestCompany;
//             end else begin
//                 GrRemarkLine.Company := CompanyName;
//             end;
//             GrRemarkLine."Processed Process No." := GiProcOld;
//             GrRemarkLine."Employee Filter" := GtFilterEmployee;
//             GrRemarkLine."Department Filter" := GtFilterDepartment;
//             GrRemarkLine."Division Filter" := GtFilterDivision;
//             GrRemarkLine."Activity Filter" := GtFilterActivity;
//             GrRemarkLine."Company Filter" := GtFilterComp;
//             GrRemarkLine."Group 1 Filter" := GtFilterGroup1;
//             GrRemarkLine."Group 2 Filter" := GtFilterGroup2;
//             GrRemarkLine."Group 3 Filter" := GtFilterGroup3;
//             GrRemarkLine."Time Object Filter" := GtFilterTimeObj;
//             GrRemarkLine."Period Date + 1 Inactive" := GbPerDatPlus1Dea;
//             GrRemarkLine.Modify;
//         end;

//         GwWindowMain.Close();

//         LxFilesendDat1.CreateInStream(IStream);
//         DownloadFromStream(IStream, TgField011, '', '', GrSetup."CC/Payroll Dest. Path/Sums 1");
//         LxFilesendDat1.Close;

//         Commit;

//         GrEmployee.Reset;
//         if GtFilterTestEmpl <> '' then
//             GrEmployee.SetFilter(GrEmployee."No.", GtFilterTestEmpl);
//         GrEmployee.Find('-');
//         GrEmployee.SetRange(GrEmployee."All Modules Inactive", false);
//         GlobalFilterInit;
//         Message(TgText028);
//     end;

//     //Unsupported feature: Deletion (VariableCollection) on "FillIndivEMSBuchungsdaten(PROCEDURE 14).LiClocNum(Variable 1113500011)".


//     //Unsupported feature: Property Modification (OptionString) on "CaseThen3(PROCEDURE 125).PoAssign(Parameter 1113500003)".

// }

