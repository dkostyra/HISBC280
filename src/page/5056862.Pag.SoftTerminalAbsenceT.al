page 5056862 "HISSoft-Terminal Absence/T"
{
    Caption = 'Soft-Terminal Absence';
    DelayedInsert = false;
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Card;

    layout
    {
        area(content)
        {
            group(Password)
            {
                Caption = 'Password';
                field(GtClockText; GtClockText)
                {
                    ApplicationArea = All;
                    Caption = 'Selected Clocking';
                    Editable = false;
                }
                field(GIDSEARCHINP; GcMatchcodeInp)
                {
                    ApplicationArea = All;
                    Caption = 'Search Item';
                    Visible = GbGIDSEARCHINPVisible;

                    trigger OnValidate()
                    begin
                        GtName := '';
                        GcEmplNoEmplNoInp := '';
                        if GcMatchcodeInp <> '' then begin
                            GrEmployee.Reset;
                            GrEmployee.SetCurrentKey(GrEmployee."Search Item");
                            GrEmployee.SetRange(GrEmployee."Search Item", GcMatchcodeInp);
                            if GrEmployee.Find('-') then begin
                                GrEmplFieldLine.Reset;
                                GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.", GrEmployee."No.");
                                GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.", 'MESSAGE');
                                if GrEmplFieldLine.Find('-') then begin
                                    if GrEmplFieldLine."Soft-Terminal Message" <> '' then begin
                                        Message(GrEmplFieldLine."Soft-Terminal Message");
                                        GrEmplFieldLine."Soft-Terminal Message" := '';
                                        GrEmplFieldLine.Modify;
                                    end;
                                end;
                                GtName := GrEmployee.Name;
                                GcEmplNoEmplNoInp := GrEmployee."No.";
                            end else begin
                                GcEmplNoInp := '';
                            end;
                        end;
                    end;
                }
                field(GIDEMPLINP; GcEmplNoInp)
                {
                    ApplicationArea = All;
                    Caption = 'Empl-No';
                    Visible = GbGIDEMPLINPVisible;

                    trigger OnValidate()
                    begin
                        GtName := '';
                        GcEmplNoEmplNoInp := '';
                        if GcEmplNoInp <> '' then begin
                            if GrEmployee.Get(GcEmplNoInp) then begin
                                GrEmplFieldLine.Reset;
                                GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.", GrEmployee."No.");
                                GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.", 'MESSAGE');
                                if GrEmplFieldLine.Find('-') then begin
                                    if GrEmplFieldLine."Soft-Terminal Message" <> '' then begin
                                        Message(GrEmplFieldLine."Soft-Terminal Message");
                                        GrEmplFieldLine."Soft-Terminal Message" := '';
                                        GrEmplFieldLine.Modify;
                                    end;
                                end;
                                GtName := GrEmployee.Name;
                                GcEmplNoEmplNoInp := GrEmployee."No.";
                            end else begin
                                GcEmplNoInp := '';
                            end;
                        end;
                    end;
                }
                field(GIDPASSINP; GtPassword)
                {
                    ApplicationArea = All;
                    Caption = 'Password';
                    Editable = GbGIDPASSINPEditable;
                    ExtendedDatatype = Masked;
                    Visible = GbGIDPASSINPVisible;

                    trigger OnValidate()
                    var
                        LbFlag: Boolean;
                    begin
                        GtName := '';
                        if GtPassword <> '' then begin
                            if VerifyPassword(GtPassword) then begin
                                GrEmployee.Reset;
                                GrEmployee.SetCurrentKey(GrEmployee."Soft Terminal Password");
                                GrEmployee.SetRange(GrEmployee."Soft Terminal Password", GtPassword);
                                if GrEmployee.Find('-') then begin
                                    GrEmplFieldLine.Reset;
                                    GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.", GrEmployee."No.");
                                    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.", 'MESSAGE');
                                    if GrEmplFieldLine.Find('-') then begin
                                        if GrEmplFieldLine."Soft-Terminal Message" <> '' then begin
                                            Message(GrEmplFieldLine."Soft-Terminal Message");
                                            GrEmplFieldLine."Soft-Terminal Message" := '';
                                            GrEmplFieldLine.Modify;
                                        end;
                                    end;
                                    LbFlag := true;
                                    if GrEmployee."All Modules Inactive" then begin
                                        Message(TgError007);
                                        LbFlag := false;
                                    end;
                                    if (GrEmployee."Employment Date" <> 0D) and (GrEmployee."Employment Date" > Today) then begin
                                        Message(TgError008);
                                        LbFlag := false;
                                    end;
                                    if (GrEmployee."Leaving Date" <> 0D) and (GrEmployee."Leaving Date" < Today) then begin
                                        Message(TgError009);
                                        LbFlag := false;
                                    end;
                                    if LbFlag then begin
                                        GtName := GrEmployee.Name;
                                    end else begin
                                        GtPassword := '';
                                    end;
                                end else begin
                                    GtPassword := '';
                                end;
                            end;
                        end;
                    end;
                }
                field(GIDPASSEMPLINP; GtPassword)
                {
                    ApplicationArea = All;
                    Caption = 'Password';
                    ExtendedDatatype = Masked;
                    Visible = GbGIDPASSEMPLINPVisible;

                    trigger OnValidate()
                    var
                        LbFlag: Boolean;
                    begin
                        GtName := '';
                        GcPasswordEmplNoInp := '';
                        if GtPassword <> '' then begin
                            if VerifyPassword(GtPassword) then begin
                                GrEmployee.Reset;
                                GrEmployee.SetRange(GrEmployee."No.", GcEmplNoEmplNoInp);
                                GrEmployee.SetRange(GrEmployee."Soft Terminal Password", GtPassword);
                                if GrEmployee.Find('-') then begin
                                    GcPasswordEmplNoInp := GrEmployee."No.";
                                    if GcEmplNoEmplNoInp = GcPasswordEmplNoInp then begin
                                        GrEmplFieldLine.Reset;
                                        GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.", GrEmployee."No.");
                                        GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.", 'MESSAGE');
                                        if GrEmplFieldLine.Find('-') then begin
                                            if GrEmplFieldLine."Soft-Terminal Message" <> '' then begin
                                                Message(GrEmplFieldLine."Soft-Terminal Message");
                                                GrEmplFieldLine."Soft-Terminal Message" := '';
                                                GrEmplFieldLine.Modify;
                                            end;
                                        end;
                                        LbFlag := true;
                                        if GrEmployee."All Modules Inactive" then begin
                                            Message(TgError007);
                                            LbFlag := false;
                                        end;
                                        if (GrEmployee."Employment Date" <> 0D) and (GrEmployee."Employment Date" > Today) then begin
                                            Message(TgError008);
                                            LbFlag := false;
                                        end;
                                        if (GrEmployee."Leaving Date" <> 0D) and (GrEmployee."Leaving Date" < Today) then begin
                                            Message(TgError009);
                                            LbFlag := false;
                                        end;
                                        if LbFlag then begin
                                            GtName := GrEmployee.Name;
                                        end else begin
                                            GtPassword := '';
                                        end;
                                    end;
                                end else begin
                                    GtPassword := '';
                                end;
                            end;
                        end;
                    end;
                }
                field(GtName; GtName)
                {
                    ApplicationArea = All;
                    Caption = 'Name';
                    Editable = false;
                }
                field(GidDateInput; GdDate)
                {
                    ApplicationArea = All;
                    Caption = 'Date';
                    Editable = GbGidDateInputEditable;
                }
                field(GidTimeInput; GzTime)
                {
                    ApplicationArea = All;
                    Caption = 'Time';
                    Editable = GbGidTimeInputEditable;
                }
            }
            group(Control1000000000)
            {
                ShowCaption = false;
                field(GcProject; GcAbsCode)
                {
                    ApplicationArea = All;
                    Caption = 'Absence';

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        GrTimeAcc.Reset;
                        GrTimeAcc.SetFilter(GrTimeAcc."Info Clocking Entry", '<>%1', '');
                        Clear(GfTimeAcc);
                        GfTimeAcc.SetTableView(GrTimeAcc);
                        if GrTimeAcc.Get(GcAbsCode) then begin
                            GfTimeAcc.SetRecord(GrTimeAcc);
                        end;
                        GfTimeAcc.LookupMode(true);
                        if GfTimeAcc.RunModal = ACTION::LookupOK then begin
                            GfTimeAcc.GetRecord(GrTimeAcc);
                            GcAbsCode := GrTimeAcc."No.";
                            GtAbsDesc := GrTimeAcc.Description;
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        GtAbsDesc := '';

                        GrTimeAcc.Reset;
                        if GrTimeAcc.Get(GcAbsCode) then begin
                            if (GrTimeAcc."Info Clocking Entry" = '') or (GrTimeAcc."Type Info Clocking" = 0) then begin
                                Error(TgError011);
                            end;
                        end;
                        GtAbsDesc := GrTimeAcc.Description;
                    end;
                }
                field(GtAbsDesc; GtAbsDesc)
                {
                    ApplicationArea = All;
                    Caption = 'Description';
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("<Action36>")
            {
                Caption = 'F&unctions';
                action(BtnOK)
                {
                    ApplicationArea = All;
                    Caption = 'OK';
                    Image = Approve;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        LdFrDate: Date;
                        LdToDate: Date;
                    begin
                        ClockSave;
                    end;
                }
                action(BtnCancel)
                {
                    ApplicationArea = All;
                    Caption = 'Cancel';
                    Image = Cancel;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        LdFrDate: Date;
                        LdToDate: Date;
                    begin
                        CurrPage.Close;
                    end;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    var
        LdBegActYear: Date;
        LdEndActYear: Date;
        LiI: Integer;
        LtByte: Text[1];
        LbPreName: Boolean;
        LiNumPreName: Integer;
        LiNumPastName: Integer;
        LtPreName: Text[30];
        LtPastName: Text[30];
    begin
    end;

    trigger OnOpenPage()
    var
        LbFlag: Boolean;
    begin
        GrSetup.Get('1');
        GrSetup2.Get('1');

        GbGidDateInputEditable := false;
        GbGidTimeInputEditable := false;
        GbGIDPASSINPEditable := true;
        GbGIDPASSEMPLINPVisible := true;
        GbGIDPASSINPVisible := true;
        GbGIDEMPLINPVisible := true;
        GbGIDEMPLTEXTINPVisible := true;
        GbGIDSEARCHINPVisible := true;
        GbGIDSEARCHTEXTINPVisible := true;

        GoNumberBlockActiv := GrSetup2."CC/ST FDC Number-Block active";
        if UpperCase(UserId) <> '' then begin
            GrUserLine.Reset;
            GrUserLine.SetRange(GrUserLine."User No.", UpperCase(UserId));
            if GrUserLine.Find('-') then begin
                GoLicenseType := GrUserLine."CC/Soft-Term. License Type";
                if GrUserLine."CC/Soft-Term. Control" then begin
                    GoNumberBlockActiv := GrUserLine."CC/ST FDC Number-Block active";
                end;
            end;
        end;
        GdDate := Today;
        GzTime := Time;
        if GrSetup."CC/Soft Term. Time/Date Entry" then begin
            GbGidDateInputEditable := true;
            GbGidTimeInputEditable := true;
        end;
        GbGIDPASSEMPLINPVisible := false;
        GbGIDPASSINPVisible := true;
        GbGIDEMPLINPVisible := false;
        GbGIDEMPLTEXTINPVisible := false;
        GbGIDSEARCHINPVisible := false;
        GbGIDSEARCHTEXTINPVisible := false;
        if GrSetup2."CC/Soft-Term. with Empl-No." then begin
            GbGIDPASSEMPLINPVisible := true;
            GbGIDPASSINPVisible := false;
            GbGIDEMPLINPVisible := true;
            GbGIDEMPLTEXTINPVisible := true;
        end;
        if GrSetup2."CC/Soft-Term. with Search Item" then begin
            GbGIDPASSEMPLINPVisible := true;
            GbGIDPASSINPVisible := false;
            GbGIDEMPLINPVisible := true;
            GbGIDEMPLTEXTINPVisible := true;
        end;
        if GcEmplNo <> '' then begin
            GrEmployee.Get(GcEmplNo);
            GrEmplFieldLine.Reset;
            GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.", GrEmployee."No.");
            GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.", 'MESSAGE');
            if GrEmplFieldLine.Find('-') then begin
                if GrEmplFieldLine."Soft-Terminal Message" <> '' then begin
                    Message(GrEmplFieldLine."Soft-Terminal Message");
                    GrEmplFieldLine."Soft-Terminal Message" := '';
                    GrEmplFieldLine.Modify;
                end;
            end;
            LbFlag := true;
            if GrEmployee."All Modules Inactive" then begin
                Message(TgError007);
                LbFlag := false;
            end;
            if (GrEmployee."Employment Date" <> 0D) and (GrEmployee."Employment Date" > Today) then begin
                Message(TgError008);
                LbFlag := false;
            end;
            if (GrEmployee."Leaving Date" <> 0D) and (GrEmployee."Leaving Date" < Today) then begin
                Message(TgError009);
                LbFlag := false;
            end;
            if LbFlag then begin
                GtName := GrEmployee.Name;
                if not GrSetup2."CC/Soft Term. Password+User ID" then begin
                    GbGIDPASSINPEditable := false;
                end;
            end else begin
                CurrPage.Close;
                exit;
            end;
        end;
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        if CloseAction = ACTION::LookupOK then begin
            ClockSave;
        end;
    end;

    var
        GfSoftTermList: Page "Soft-Terminal List/T";
        GfEmployeeFile: Page "EmployeeCard/TM";
        GfTimeAcc: Page "Time Account List/T";
        GuStdServices: Codeunit "StandardServices/T";
        GuTermServices: Codeunit "TerminalServices/T";
        GuSoftTermServices: Codeunit "SoftTerminalServices/T";
        GrSetup: Record "TempVision Setup Vol.1/T";
        GrSetup2: Record "TempVision Setup Vol.2/T";
        GrUserLine: Record "User Line Vol.1/T";
        GrUser: Record "TempVision Remark Line/T";
        GrEmployee: Record "Employee/T";
        GrEmplFieldLine: Record "Employee Field Line/T";
        GrAlternative: Record "Alternative/T";
        GrAlterLine: Record "Alternative Line/T";
        GrDayObj: Record "Day Object/T";
        GrTargetObj: Record "Target Object/T";
        GrServerDateTime: Record "TempVision Remark Line/T";
        GrTimeAcc: Record "Time Account/T";
        GrTimePlan: Record "Time Planning/T";
        GrTimeClock: Record "Time Clocking/T";
        GrKeyRef: Record "Org-Form/T";
        GrATAppl: Record "Absent Time Application/T";
        GwWindowSoftTerm: Dialog;
        GcEmplNo: Code[20];
        GoClock: Option Kom,Geh,Die,Pau,Kost,Auftrag,"P.Info","P.Akte","Antr.stellen","Antr.genehmigen","Pass.ändern",ZV,Korr,Abw,"BDE-Auftrag","BDE-A.Beginn","BDE-A.Ende","BDE-Arb.Vorrat","BDE-Menge","BDE-Beendet","BDE-Sammel-Beg.","BDE-Sammel-Ende","ZK.beantragen","Zk.genehmigen";
        GcRecType: Code[2];
        GiKey: Integer;
        GtClockText: Text[20];
        GtPassword: Text[20];
        GtName: Text[50];
        GdDate: Date;
        GzTime: Time;
        GcInput: Code[10];
        GcEmplNoInp: Code[20];
        GcMatchcodeInp: Code[30];
        GcPasswordEmplNoInp: Code[20];
        GcEmplNoEmplNoInp: Code[20];
        GcInputField: Code[20];
        GoNumberBlockActiv: Option " ",Zeitwirtschaft,BDE,"Zeitwirtschaft/BDE";
        TgText001: Label 'Password incorrect! Please repeat entry.';
        TgText002: Label 'Coming';
        TgText003: Label 'Leaving';
        TgText004: Label 'Errand';
        TgText005: Label 'Break';
        TgText006: Label 'Employee Info';
        TgText007: Label 'Make Applications';
        TgText008: Label 'Approve Applications';
        TgText009: Label 'MESSAGE: Clockings at %1 invalid - Please check the %1';
        TgText010: Label 'Time Processing';
        TgText011: Label 'Time Corrections';
        TgText012: Label 'There are further open applications - do you want to continue?';
        TgText013: Label 'Employee File';
        TgText014: Label 'Make Time Correction';
        TgText015: Label 'Appr. Time Corr.';
        TgText016: Label 'Absence';
        TgField001: Label 'Empl.No.:     ##############1#\';
        TgField002: Label 'Name:        ##############2#\';
        TgField003: Label 'Date:       ##############3#\';
        TgField004: Label 'Time:        ##############4#\';
        TgError001: Label 'Soft-Terminal-Function not available';
        TgError002: Label 'Clocking not correct -> Coming Clocking missing';
        TgError003: Label 'Clocking not correct -> please try it again';
        TgError004: Label 'Clocking not correct -> You already booked "Coming"';
        TgError005: Label 'Clocking not correct -> You have to finish the Errand';
        TgError006: Label 'Clocking not correct -> You have to finish the Break';
        TgError007: Label 'Clocking not correct -> Employee is inactive';
        TgError008: Label 'Clocking not correct -> Clocking Status smaller than Date of Employment';
        TgError009: Label 'Clocking not correct -> Clocking Status greater than Leaving Date';
        TgError010: Label 'An already started Collected Order has not been finished yet';
        [InDataSet]
        GbGidDateInputEditable: Boolean;
        [InDataSet]
        GbGidTimeInputEditable: Boolean;
        [InDataSet]
        GbGIDPASSINPEditable: Boolean;
        [InDataSet]
        GbGIDPASSEMPLINPVisible: Boolean;
        [InDataSet]
        GbGIDPASSINPVisible: Boolean;
        [InDataSet]
        GbGIDEMPLINPVisible: Boolean;
        [InDataSet]
        GbGIDEMPLTEXTINPVisible: Boolean;
        [InDataSet]
        GbGIDSEARCHINPVisible: Boolean;
        [InDataSet]
        GbGIDSEARCHTEXTINPVisible: Boolean;
        GcAbsCode: Code[20];
        TgError011: Label 'Time Account not available for clocking';
        GtAbsDesc: Text[30];
        GoLicenseType: Option "Full User","Limited User";
        GbError: Boolean;
        GtError: Text[100];

    [Scope('Internal')]
    procedure Parameter(PcEmplNo: Code[20]; PoClock: Option Kom,Geh,Die,Pau,Kost,Auftrag,"P.Info","P.Akte","Antr.stellen","Antr.genehmigen","Pass.ändern",ZV,Korr,Abw,"BDE-Auftrag","BDE-A.Beginn","BDE-A.Ende","BDE-Arb.platz","BDE-Menge","BDE-Beendet","ZK.beantragen","Zk.genehmigen")
    begin
        GcEmplNo := PcEmplNo;
        GoClock := PoClock;
        case GoClock of
            GoClock::Abw:
                begin
                    GtClockText := TgText016;
                    GcRecType := 'A2';
                    GiKey := 8;
                end;
        end;
    end;

    [Scope('Internal')]
    procedure ClockSave()
    var
        LbFlag: Boolean;
        LbFlag1: Boolean;
        LbWork: Boolean;
        LbQuit: Boolean;
        LiLastKey: Integer;
        LiLastKeyPreDay: Integer;
        LiLastKeyFollDay: Integer;
        LiI: Integer;
        LiJ: Integer;
        LtOSVersion: Text[30];
        LtRoot: Text[30];
        LtCommand: Text[30];
        LcmAddOn: array[3] of Code[20];
        LnmAddOn: array[2] of Decimal;
        LcOrder: Code[20];
        LcTask: Code[20];
        LiOrdBegNumPAR: Integer;
        LzmOrdBegClockPAR: array[160] of Time;
        LcmOrdBegRefPAR: array[160] of Code[1];
        LcmOrdBegInputPAR: array[160] of Code[20];
        LcmTaskBegInputPAR: array[160] of Code[20];
        LcmDim1BegInputPAR: array[160] of Code[20];
        LcmDim2BegInputPAR: array[160] of Code[20];
        LcmDim3BegInputPAR: array[160] of Code[20];
        LcmDim4BegInputPAR: array[160] of Code[20];
        LiOrdEndNumPAR: Integer;
        LzmOrdEndClockPAR: array[160] of Time;
        LcmOrdEndRefPAR: array[160] of Code[1];
        LcmOrdEndInputPAR: array[160] of Code[20];
        LcmTaskEndInputPAR: array[160] of Code[20];
        LcmDim1EndInputPAR: array[160] of Code[20];
        LcmDim2EndInputPAR: array[160] of Code[20];
        LcmDim3EndInputPAR: array[160] of Code[20];
        LcmDim4EndInputPAR: array[160] of Code[20];
        LbFollDay: Boolean;
        LcTravel: Code[20];
    begin
        if GrSetup2."CC/ST FDC Number-Block active" > 0 then begin
            if GbGIDPASSINPVisible then begin
                GtName := '';
                if GtPassword <> '' then begin
                    GrEmployee.Reset;
                    GrEmployee.SetCurrentKey(GrEmployee."Soft Terminal Password");
                    GrEmployee.SetRange(GrEmployee."Soft Terminal Password", GtPassword);
                    if GrEmployee.Find('-') then begin
                        GtName := GrEmployee.Name;
                    end else begin
                        GtPassword := '';
                    end;
                end;
            end else begin
                GtName := '';
                GcPasswordEmplNoInp := '';
                if GtPassword <> '' then begin
                    GrEmployee.Reset;
                    GrEmployee.SetRange(GrEmployee."No.", GcEmplNoEmplNoInp);
                    GrEmployee.SetRange(GrEmployee."Soft Terminal Password", GtPassword);
                    if GrEmployee.Find('-') then begin
                        GcPasswordEmplNoInp := GrEmployee."No.";
                        if GcEmplNoEmplNoInp = GcPasswordEmplNoInp then begin
                            GtName := GrEmployee.Name;
                        end;
                    end else begin
                        GtPassword := '';
                    end;
                end;
            end;
        end;

        LbWork := false;
        if (GtPassword <> '') or (GcEmplNo <> '') then begin
            if (GrSetup2."CC/Soft-Term. with Empl-No." = true) or (GrSetup2."CC/Soft-Term. with Search Item" = true) then begin
                if (GcEmplNoEmplNoInp <> '') and (GcPasswordEmplNoInp <> '') then begin
                    if GcEmplNoEmplNoInp = GcPasswordEmplNoInp then begin
                        LbWork := true;
                    end;
                end;
            end else begin
                LbWork := true;
            end;
        end;
        if LbWork then begin
            LbFlag := true;
            case GoClock of
                GoClock::Abw:
                    begin
                        if GrEmployee."ST Absence Inactive" then begin
                            Message(TgError001);
                            LbFlag := false;
                        end else begin
                            if GcAbsCode = '' then begin
                                Message(TgError003);
                                LbFlag := false;
                            end;
                        end;
                    end;
            end;
            if LbFlag then begin
                if not GrSetup."CC/Soft Term. Time/Date Entry" then begin
                    GdDate := Today;
                    GzTime := Time;
                end;
                GwWindowSoftTerm.Open(TgField001 + TgField002 + TgField003 + TgField004);
                GwWindowSoftTerm.Update(1, GrEmployee."No.");
                GwWindowSoftTerm.Update(2, GrEmployee.Name);
                GwWindowSoftTerm.Update(3, GdDate);
                GwWindowSoftTerm.Update(4, GzTime);
                if not GrSetup."CC/Soft Term. Time/Date Entry" then begin
                    GdDate := Today;
                    GzTime := Time;
                end;
                if GoLicenseType = GoLicenseType::"Full User" then begin
                    if GuTermServices.TimeClockInsertEmplNo(GrEmployee."No.", GcRecType, GiKey,
                        GdDate, GzTime, ' ', 0, '9999', GcAbsCode, '', '', '', '', '', '', LcmAddOn, LnmAddOn) then begin
                        GuTermServices.TimePlanInsertEmplNo(GrEmployee."No.", GdDate);
                    end;
                end else begin
                    GuSoftTermServices.ClockSaveTP(GrEmployee."No.", GiKey, GcRecType, GdDate, GzTime, '9999',
                      GcAbsCode, GbError, GtError);
                    if GtError <> '' then begin
                        if GbError then begin
                            Error(GtError);
                        end else begin
                            Message(GtError);
                        end;
                    end;
                end;
                GwWindowSoftTerm.Close();
            end;
        end else begin
            Message(TgText001);
        end;
        CurrPage.Close;
    end;

    [Scope('Internal')]
    procedure InputNumberBlock(PtInput: Text[1])
    var
        LiInput: Integer;
    begin
        if PtInput = 'E' then begin
            case GcInputField of
                'EMPL':
                    begin
                        GtName := '';
                        GcEmplNoEmplNoInp := '';
                        if GcEmplNoInp <> '' then begin
                            if GrEmployee.Get(GcEmplNoInp) then begin
                                GtName := GrEmployee.Name;
                                GcEmplNoEmplNoInp := GrEmployee."No.";
                            end else begin
                                GcEmplNoInp := '';
                            end;
                        end;
                        if GbGIDPASSINPVisible then begin
                            //CurrPage.GIDPASSINP.ACTIVATE;
                        end else begin
                            //CurrPage.GIDPASSEMPLINP.ACTIVATE;
                        end;
                    end;
                'PASS':
                    begin
                        if GbGIDPASSINPVisible then begin
                            GtName := '';
                            if GtPassword <> '' then begin
                                GrEmployee.Reset;
                                GrEmployee.SetCurrentKey(GrEmployee."Soft Terminal Password");
                                GrEmployee.SetRange(GrEmployee."Soft Terminal Password", GtPassword);
                                if GrEmployee.Find('-') then begin
                                    GtName := GrEmployee.Name;
                                end else begin
                                    GtPassword := '';
                                end;
                            end;
                        end else begin
                            GtName := '';
                            GcPasswordEmplNoInp := '';
                            if GtPassword <> '' then begin
                                GrEmployee.Reset;
                                GrEmployee.SetRange(GrEmployee."No.", GcEmplNoEmplNoInp);
                                GrEmployee.SetRange(GrEmployee."Soft Terminal Password", GtPassword);
                                if GrEmployee.Find('-') then begin
                                    GcPasswordEmplNoInp := GrEmployee."No.";
                                    if GcEmplNoEmplNoInp = GcPasswordEmplNoInp then begin
                                        GtName := GrEmployee.Name;
                                    end;
                                end else begin
                                    GtPassword := '';
                                end;
                            end;
                        end;
                        //CurrPage.GIDOK.ACTIVATE;
                    end;
            end;
            exit;
        end;

        if PtInput = 'd' then begin
            case GcInputField of
                'EMPL':
                    begin
                        if StrLen(GcEmplNoInp) > 0 then begin
                            GcEmplNoInp := PadStr(GcEmplNoInp, StrLen(GcEmplNoInp) - 1);
                        end;
                    end;
                'PASS':
                    begin
                        if StrLen(GtPassword) > 0 then begin
                            GtPassword := PadStr(GtPassword, StrLen(GtPassword) - 1);
                        end;
                    end;
            end;
            exit;
        end;

        if PtInput = 'D' then begin
            case GcInputField of
                'EMPL':
                    begin
                        GcEmplNoInp := '';
                    end;
                'PASS':
                    begin
                        GtPassword := '';
                    end;
            end;
            exit;
        end;

        if (PtInput = '1') or (PtInput = '2') or (PtInput = '3') or (PtInput = '4') or (PtInput = '5') or
           (PtInput = '6') or (PtInput = '7') or (PtInput = '8') or (PtInput = '9') or (PtInput = '0') then begin
            Evaluate(LiInput, PtInput);
            case GcInputField of
                'EMPL':
                    begin
                        if StrLen(GcEmplNoInp) < 20 then begin
                            GcEmplNoInp := GcEmplNoInp + PtInput;
                        end;
                    end;
                'PASS':
                    begin
                        if StrLen(GtPassword) < 20 then begin
                            GtPassword := GtPassword + PtInput;
                        end;
                    end;
            end;
        end;
    end;

    [Scope('Internal')]
    procedure FDCLastCollectBegin(PdDate: Date): Boolean
    var
        LzClockLastCollectBegin: Time;
        LcRefLastCollectBegin: Code[1];
        LzClockLastCollectEnd: Time;
        LcRefLastCollectEnd: Code[1];
    begin
        //FDCLastCollectBegin

        LzClockLastCollectBegin := 0T;
        LcRefLastCollectBegin := '';
        LzClockLastCollectEnd := 0T;
        LcRefLastCollectEnd := '';

        GrTimeClock.Reset;
        GrTimeClock.SetRange(GrTimeClock."Employee No.", GrEmployee."No.");
        GrTimeClock.SetRange(GrTimeClock."Current Date", PdDate);
        if GrTimeClock.Find('-') then begin
            repeat
                if GrTimeClock."Order Begin Clock. Orig. COL" <> 0T then begin
                    if GrTimeClock."Order Begin Entry COL" = 'CS' then begin
                        LzClockLastCollectBegin := GrTimeClock."Order Begin Clock. Orig. COL";
                        LcRefLastCollectBegin := GrTimeClock."Order Begin Ref. Orig. COL";
                    end;
                end;
                if GrTimeClock."Order End Clock. Orig. COL" <> 0T then begin
                    LzClockLastCollectEnd := GrTimeClock."Order End Clock. Orig. COL";
                    LcRefLastCollectEnd := GrTimeClock."Order End Ref. Orig. COL";
                end;
            until GrTimeClock.Next = 0;
        end;
        if LzClockLastCollectBegin <> 0T then begin
            if LzClockLastCollectEnd <> 0T then begin
                if GuStdServices.TvTimeDiff(LzClockLastCollectBegin,
                   LcRefLastCollectBegin, LzClockLastCollectEnd,
                   LcRefLastCollectEnd) < 0 then begin
                    Message(TgError010);
                    if GrSetup."CC/Error Col-End Rejection" then begin
                        exit(false);
                    end;
                end;
            end else begin
                Message(TgError010);
                if GrSetup."CC/Error Col-End Rejection" then begin
                    exit(false);
                end;
            end;
        end;
        exit(true);
    end;

    [Scope('Internal')]
    procedure VerifyPassword(var Password: Text[20]): Boolean
    begin
        exit(true);

        /*XXX NAV2013
        IF GrSetup2."GE/ST Password-Encryption" THEN BEGIN
          GrUser.INIT;
          GrUser."User ID" := 'TEMPRAS';
          GrUser.VALIDATE(GrUser.Password,Password);
          Password := GrUser.Password;
          IF GrUser.Password = Password THEN BEGIN
            EXIT(TRUE);
          END;
          EXIT(FALSE);
        END ELSE BEGIN
          EXIT(TRUE);
        END;
        */

    end;

    [Scope('Internal')]
    procedure KeyRefCheck(PcKeyRef: Code[10]; PiKey: Integer; PdDate: Date; PzClock: Time; PcOrder: Code[20]) RcStatus: Code[1]
    var
        LbOrderEnd: Boolean;
        LbFlag: Boolean;
        LzComeClock: Time;
        LcComeRef: Code[1];
        LzLeaveClock: Time;
        LcLeaveRef: Code[1];
    begin
        //KeyRefCheck

        GrKeyRef.Reset;
        if not GrKeyRef.Get(PcKeyRef, 9) then begin
            exit;
        end;

        LbOrderEnd := false;
        if (GrSetup."TP/Def. Order No. prod. End" <> '') and
           (GrSetup."TP/Def. Order No. prod. End" = PcOrder) then begin
            LbOrderEnd := true;
        end;

        RcStatus := '';
        if GrKeyRef."Ref. auto. by Day Object" then begin
            if (PiKey = 1) or (PiKey = 2) then begin
                RcStatus := KeyRefCheckTarTime(GrKeyRef, PiKey, PdDate, PzClock);
                exit;
            end;
            if (PiKey <> 1) and (PiKey <> 2) then begin
                RcStatus := KeyRefCheckTarTime1(GrKeyRef, PiKey, PdDate, PzClock);
                exit;
            end;
        end;
        if (PiKey = 1) or (PiKey = 2) then begin
            if GrKeyRef."Ref. auto.Com/L.prev./follow." then begin
                RcStatus := KeyRefCheckComLea(PiKey, PdDate, PzClock);
                exit;
            end;
        end;
        if PiKey = 4 then begin
            if GrKeyRef."Ref. auto.Dept/L.prev./follow." then begin
                RcStatus := KeyRefCheckDept(PiKey, PdDate, PzClock);
                exit;
            end;
        end;
        if PiKey = 5 then begin
            if GrKeyRef."Ref. auto. Break Bef./Follow." then begin
                RcStatus := KeyRefCheckBreakAccess(PiKey, PdDate, PzClock);
                exit;
            end;
        end;
        if PiKey = 6 then begin
            if GrKeyRef."Ref. auto. Access Bef./Follow." then begin
                RcStatus := KeyRefCheckBreakAccess(PiKey, PdDate, PzClock);
                exit;
            end;
        end;
        if (PiKey = 9) or (PiKey = 11) or (PiKey = 12) then begin
            if GrKeyRef."Ref. auto.Dept/L.prev./follow." then begin
                RcStatus := KeyRefCheckDept(PiKey, PdDate, PzClock);
                exit;
            end;
        end;
        case GrKeyRef."Comp. Operator 1" of
            GrKeyRef."Comp. Operator 1"::smaller:
                begin
                    if GrKeyRef."If Terminal Key 1" = PiKey then begin
                        if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 1", ' ') > 0 then begin
                            RcStatus := GrKeyRef."Then Reference 1";
                            if not KeyRefCheck1(PiKey, PdDate, PzClock, PcOrder) then begin
                                RcStatus := '';
                            end;
                        end;
                    end;
                    if LbOrderEnd then begin
                        if GrKeyRef."If Terminal Key 1" = 10 then begin
                            if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 1", ' ') > 0 then begin
                                RcStatus := GrKeyRef."Then Reference 1";
                            end;
                        end;
                    end;
                end;
            GrKeyRef."Comp. Operator 1"::"smaller/equal":
                begin
                    if GrKeyRef."If Terminal Key 1" = PiKey then begin
                        if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 1", ' ') >= 0 then begin
                            RcStatus := GrKeyRef."Then Reference 1";
                            if not KeyRefCheck1(PiKey, PdDate, PzClock, PcOrder) then begin
                                RcStatus := '';
                            end;
                        end;
                    end;
                    if LbOrderEnd then begin
                        if GrKeyRef."If Terminal Key 1" = 10 then begin
                            if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 1", ' ') >= 0 then begin
                                RcStatus := GrKeyRef."Then Reference 1";
                            end;
                        end;
                    end;
                end;
            GrKeyRef."Comp. Operator 1"::greater:
                begin
                    if GrKeyRef."If Terminal Key 1" = PiKey then begin
                        if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 1", ' ') < 0 then begin
                            RcStatus := GrKeyRef."Then Reference 1";
                        end;
                    end;
                    if LbOrderEnd then begin
                        if GrKeyRef."If Terminal Key 1" = 10 then begin
                            if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 1", ' ') < 0 then begin
                                RcStatus := GrKeyRef."Then Reference 1";
                            end;
                        end;
                    end;
                end;
            GrKeyRef."Comp. Operator 1"::"greater/equal":
                begin
                    if GrKeyRef."If Terminal Key 1" = PiKey then begin
                        if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 1", ' ') <= 0 then begin
                            RcStatus := GrKeyRef."Then Reference 1";
                        end;
                    end;
                    if LbOrderEnd then begin
                        if GrKeyRef."If Terminal Key 1" = 10 then begin
                            if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 1", ' ') <= 0 then begin
                                RcStatus := GrKeyRef."Then Reference 1";
                            end;
                        end;
                    end;
                end;
        end;
        case GrKeyRef."Comp. Operator 2" of
            GrKeyRef."Comp. Operator 2"::smaller:
                begin
                    if GrKeyRef."If Terminal Key 2" = PiKey then begin
                        if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 2", ' ') > 0 then begin
                            RcStatus := GrKeyRef."Then Reference 2";
                            if not KeyRefCheck1(PiKey, PdDate, PzClock, PcOrder) then begin
                                RcStatus := '';
                            end;
                        end;
                    end;
                    if LbOrderEnd then begin
                        if GrKeyRef."If Terminal Key 2" = 10 then begin
                            if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 2", ' ') > 0 then begin
                                RcStatus := GrKeyRef."Then Reference 2";
                            end;
                        end;
                    end;
                end;
            GrKeyRef."Comp. Operator 2"::"smaller/equal":
                begin
                    if GrKeyRef."If Terminal Key 2" = PiKey then begin
                        if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 2", ' ') >= 0 then begin
                            RcStatus := GrKeyRef."Then Reference 2";
                            if not KeyRefCheck1(PiKey, PdDate, PzClock, PcOrder) then begin
                                RcStatus := '';
                            end;
                        end;
                    end;
                    if LbOrderEnd then begin
                        if GrKeyRef."If Terminal Key 2" = 10 then begin
                            if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 2", ' ') >= 0 then begin
                                RcStatus := GrKeyRef."Then Reference 2";
                            end;
                        end;
                    end;
                end;
            GrKeyRef."Comp. Operator 2"::greater:
                begin
                    if GrKeyRef."If Terminal Key 2" = PiKey then begin
                        if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 2", ' ') < 0 then begin
                            RcStatus := GrKeyRef."Then Reference 2";
                        end;
                    end;
                    if LbOrderEnd then begin
                        if GrKeyRef."If Terminal Key 2" = 10 then begin
                            if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 2", ' ') < 0 then begin
                                RcStatus := GrKeyRef."Then Reference 2";
                            end;
                        end;
                    end;
                end;
            GrKeyRef."Comp. Operator 2"::"greater/equal":
                begin
                    if GrKeyRef."If Terminal Key 2" = PiKey then begin
                        if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 2", ' ') <= 0 then begin
                            RcStatus := GrKeyRef."Then Reference 2";
                        end;
                    end;
                    if LbOrderEnd then begin
                        if GrKeyRef."If Terminal Key 2" = 10 then begin
                            if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 2", ' ') <= 0 then begin
                                RcStatus := GrKeyRef."Then Reference 2";
                            end;
                        end;
                    end;
                end;
        end;
        case GrKeyRef."Comp. Operator 3" of
            GrKeyRef."Comp. Operator 3"::smaller:
                begin
                    if GrKeyRef."If Terminal Key 3" = PiKey then begin
                        if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 3", ' ') > 0 then begin
                            RcStatus := GrKeyRef."Then Reference 3";
                            if not KeyRefCheck1(PiKey, PdDate, PzClock, PcOrder) then begin
                                RcStatus := '';
                            end;
                        end;
                    end;
                    if LbOrderEnd then begin
                        if GrKeyRef."If Terminal Key 3" = 10 then begin
                            if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 3", ' ') > 0 then begin
                                RcStatus := GrKeyRef."Then Reference 3";
                            end;
                        end;
                    end;
                end;
            GrKeyRef."Comp. Operator 3"::"smaller/equal":
                begin
                    if GrKeyRef."If Terminal Key 3" = PiKey then begin
                        if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 3", ' ') >= 0 then begin
                            RcStatus := GrKeyRef."Then Reference 3";
                            if not KeyRefCheck1(PiKey, PdDate, PzClock, PcOrder) then begin
                                RcStatus := '';
                            end;
                        end;
                    end;
                    if LbOrderEnd then begin
                        if GrKeyRef."If Terminal Key 3" = 10 then begin
                            if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 3", ' ') >= 0 then begin
                                RcStatus := GrKeyRef."Then Reference 3";
                            end;
                        end;
                    end;
                end;
            GrKeyRef."Comp. Operator 3"::greater:
                begin
                    if GrKeyRef."If Terminal Key 3" = PiKey then begin
                        if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 3", ' ') < 0 then begin
                            RcStatus := GrKeyRef."Then Reference 3";
                        end;
                    end;
                    if LbOrderEnd then begin
                        if GrKeyRef."If Terminal Key 3" = 10 then begin
                            if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 3", ' ') < 0 then begin
                                RcStatus := GrKeyRef."Then Reference 3";
                            end;
                        end;
                    end;
                end;
            GrKeyRef."Comp. Operator 3"::"greater/equal":
                begin
                    if GrKeyRef."If Terminal Key 3" = PiKey then begin
                        if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 3", ' ') <= 0 then begin
                            RcStatus := GrKeyRef."Then Reference 3";
                        end;
                    end;
                    if LbOrderEnd then begin
                        if GrKeyRef."If Terminal Key 3" = 10 then begin
                            if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 3", ' ') <= 0 then begin
                                RcStatus := GrKeyRef."Then Reference 3";
                            end;
                        end;
                    end;
                end;
        end;
        case GrKeyRef."Comp. Operator 4" of
            GrKeyRef."Comp. Operator 4"::smaller:
                begin
                    if GrKeyRef."If Terminal Key 4" = PiKey then begin
                        if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 4", ' ') > 0 then begin
                            RcStatus := GrKeyRef."Then Reference 4";
                            if not KeyRefCheck1(PiKey, PdDate, PzClock, PcOrder) then begin
                                RcStatus := '';
                            end;
                        end;
                    end;
                    if LbOrderEnd then begin
                        if GrKeyRef."If Terminal Key 4" = 10 then begin
                            if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 4", ' ') > 0 then begin
                                RcStatus := GrKeyRef."Then Reference 4";
                            end;
                        end;
                    end;
                end;
            GrKeyRef."Comp. Operator 4"::"smaller/equal":
                begin
                    if GrKeyRef."If Terminal Key 4" = PiKey then begin
                        if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 4", ' ') >= 0 then begin
                            RcStatus := GrKeyRef."Then Reference 4";
                            if not KeyRefCheck1(PiKey, PdDate, PzClock, PcOrder) then begin
                                RcStatus := '';
                            end;
                        end;
                    end;
                    if LbOrderEnd then begin
                        if GrKeyRef."If Terminal Key 4" = 10 then begin
                            if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 4", ' ') >= 0 then begin
                                RcStatus := GrKeyRef."Then Reference 4";
                            end;
                        end;
                    end;
                end;
            GrKeyRef."Comp. Operator 4"::greater:
                begin
                    if GrKeyRef."If Terminal Key 4" = PiKey then begin
                        if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 4", ' ') < 0 then begin
                            RcStatus := GrKeyRef."Then Reference 4";
                        end;
                    end;
                    if LbOrderEnd then begin
                        if GrKeyRef."If Terminal Key 4" = 10 then begin
                            if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 4", ' ') < 0 then begin
                                RcStatus := GrKeyRef."Then Reference 4";
                            end;
                        end;
                    end;
                end;
            GrKeyRef."Comp. Operator 4"::"greater/equal":
                begin
                    if GrKeyRef."If Terminal Key 4" = PiKey then begin
                        if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 4", ' ') <= 0 then begin
                            RcStatus := GrKeyRef."Then Reference 4";
                        end;
                    end;
                    if LbOrderEnd then begin
                        if GrKeyRef."If Terminal Key 4" = 10 then begin
                            if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 4", ' ') <= 0 then begin
                                RcStatus := GrKeyRef."Then Reference 4";
                            end;
                        end;
                    end;
                end;
        end;
        case GrKeyRef."Comp. Operator 5" of
            GrKeyRef."Comp. Operator 5"::smaller:
                begin
                    if GrKeyRef."If Terminal Key 5" = PiKey then begin
                        if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 5", ' ') > 0 then begin
                            RcStatus := GrKeyRef."Then Reference 5";
                            if not KeyRefCheck1(PiKey, PdDate, PzClock, PcOrder) then begin
                                RcStatus := '';
                            end;
                        end;
                    end;
                    if LbOrderEnd then begin
                        if GrKeyRef."If Terminal Key 5" = 10 then begin
                            if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 5", ' ') > 0 then begin
                                RcStatus := GrKeyRef."Then Reference 5";
                            end;
                        end;
                    end;
                end;
            GrKeyRef."Comp. Operator 5"::"smaller/equal":
                begin
                    if GrKeyRef."If Terminal Key 5" = PiKey then begin
                        if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 5", ' ') >= 0 then begin
                            RcStatus := GrKeyRef."Then Reference 5";
                            if not KeyRefCheck1(PiKey, PdDate, PzClock, PcOrder) then begin
                                RcStatus := '';
                            end;
                        end;
                    end;
                    if LbOrderEnd then begin
                        if GrKeyRef."If Terminal Key 5" = 10 then begin
                            if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 5", ' ') >= 0 then begin
                                RcStatus := GrKeyRef."Then Reference 5";
                            end;
                        end;
                    end;
                end;
            GrKeyRef."Comp. Operator 5"::greater:
                begin
                    if GrKeyRef."If Terminal Key 5" = PiKey then begin
                        if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 5", ' ') < 0 then begin
                            RcStatus := GrKeyRef."Then Reference 5";
                        end;
                    end;
                    if LbOrderEnd then begin
                        if GrKeyRef."If Terminal Key 5" = 10 then begin
                            if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 5", ' ') < 0 then begin
                                RcStatus := GrKeyRef."Then Reference 5";
                            end;
                        end;
                    end;
                end;
            GrKeyRef."Comp. Operator 5"::"greater/equal":
                begin
                    if GrKeyRef."If Terminal Key 5" = PiKey then begin
                        if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 5", ' ') <= 0 then begin
                            RcStatus := GrKeyRef."Then Reference 5";
                        end;
                    end;
                    if LbOrderEnd then begin
                        if GrKeyRef."If Terminal Key 5" = 10 then begin
                            if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 5", ' ') <= 0 then begin
                                RcStatus := GrKeyRef."Then Reference 5";
                            end;
                        end;
                    end;
                end;
        end;
        case GrKeyRef."Comp. Operator 6" of
            GrKeyRef."Comp. Operator 6"::smaller:
                begin
                    if GrKeyRef."If Terminal Key 6" = PiKey then begin
                        if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 6", ' ') > 0 then begin
                            RcStatus := GrKeyRef."Then Reference 6";
                            if not KeyRefCheck1(PiKey, PdDate, PzClock, PcOrder) then begin
                                RcStatus := '';
                            end;
                        end;
                    end;
                    if LbOrderEnd then begin
                        if GrKeyRef."If Terminal Key 6" = 10 then begin
                            if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 6", ' ') > 0 then begin
                                RcStatus := GrKeyRef."Then Reference 6";
                            end;
                        end;
                    end;
                end;
            GrKeyRef."Comp. Operator 6"::"smaller/equal":
                begin
                    if GrKeyRef."If Terminal Key 6" = PiKey then begin
                        if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 6", ' ') >= 0 then begin
                            RcStatus := GrKeyRef."Then Reference 6";
                            if not KeyRefCheck1(PiKey, PdDate, PzClock, PcOrder) then begin
                                RcStatus := '';
                            end;
                        end;
                    end;
                    if LbOrderEnd then begin
                        if GrKeyRef."If Terminal Key 6" = 10 then begin
                            if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 6", ' ') >= 0 then begin
                                RcStatus := GrKeyRef."Then Reference 6";
                            end;
                        end;
                    end;
                end;
            GrKeyRef."Comp. Operator 6"::greater:
                begin
                    if GrKeyRef."If Terminal Key 6" = PiKey then begin
                        if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 6", ' ') < 0 then begin
                            RcStatus := GrKeyRef."Then Reference 6";
                        end;
                    end;
                    if LbOrderEnd then begin
                        if GrKeyRef."If Terminal Key 6" = 10 then begin
                            if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 6", ' ') < 0 then begin
                                RcStatus := GrKeyRef."Then Reference 6";
                            end;
                        end;
                    end;
                end;
            GrKeyRef."Comp. Operator 6"::"greater/equal":
                begin
                    if GrKeyRef."If Terminal Key 6" = PiKey then begin
                        if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 6", ' ') <= 0 then begin
                            RcStatus := GrKeyRef."Then Reference 6";
                        end;
                    end;
                    if LbOrderEnd then begin
                        if GrKeyRef."If Terminal Key 6" = 10 then begin
                            if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 6", ' ') <= 0 then begin
                                RcStatus := GrKeyRef."Then Reference 6";
                            end;
                        end;
                    end;
                end;
        end;
        case GrKeyRef."Comp. Operator 7" of
            GrKeyRef."Comp. Operator 7"::smaller:
                begin
                    if GrKeyRef."If Terminal Key 7" = PiKey then begin
                        if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 7", ' ') > 0 then begin
                            RcStatus := GrKeyRef."Then Reference 7";
                            if not KeyRefCheck1(PiKey, PdDate, PzClock, PcOrder) then begin
                                RcStatus := '';
                            end;
                        end;
                    end;
                    if LbOrderEnd then begin
                        if GrKeyRef."If Terminal Key 7" = 10 then begin
                            if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 7", ' ') > 0 then begin
                                RcStatus := GrKeyRef."Then Reference 7";
                            end;
                        end;
                    end;
                end;
            GrKeyRef."Comp. Operator 7"::"smaller/equal":
                begin
                    if GrKeyRef."If Terminal Key 7" = PiKey then begin
                        if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 7", ' ') >= 0 then begin
                            RcStatus := GrKeyRef."Then Reference 7";
                            if not KeyRefCheck1(PiKey, PdDate, PzClock, PcOrder) then begin
                                RcStatus := '';
                            end;
                        end;
                    end;
                    if LbOrderEnd then begin
                        if GrKeyRef."If Terminal Key 7" = 10 then begin
                            if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 7", ' ') >= 0 then begin
                                RcStatus := GrKeyRef."Then Reference 7";
                            end;
                        end;
                    end;
                end;
            GrKeyRef."Comp. Operator 7"::greater:
                begin
                    if GrKeyRef."If Terminal Key 7" = PiKey then begin
                        if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 7", ' ') < 0 then begin
                            RcStatus := GrKeyRef."Then Reference 7";
                        end;
                    end;
                    if LbOrderEnd then begin
                        if GrKeyRef."If Terminal Key 7" = 10 then begin
                            if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 7", ' ') < 0 then begin
                                RcStatus := GrKeyRef."Then Reference 7";
                            end;
                        end;
                    end;
                end;
            GrKeyRef."Comp. Operator 7"::"greater/equal":
                begin
                    if GrKeyRef."If Terminal Key 7" = PiKey then begin
                        if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 7", ' ') <= 0 then begin
                            RcStatus := GrKeyRef."Then Reference 7";
                        end;
                    end;
                    if LbOrderEnd then begin
                        if GrKeyRef."If Terminal Key 7" = 10 then begin
                            if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 7", ' ') <= 0 then begin
                                RcStatus := GrKeyRef."Then Reference 7";
                            end;
                        end;
                    end;
                end;
        end;
        case GrKeyRef."Comp. Operator 8" of
            GrKeyRef."Comp. Operator 8"::smaller:
                begin
                    if GrKeyRef."If Terminal Key 8" = PiKey then begin
                        if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 8", ' ') > 0 then begin
                            RcStatus := GrKeyRef."Then Reference 8";
                            if not KeyRefCheck1(PiKey, PdDate, PzClock, PcOrder) then begin
                                RcStatus := '';
                            end;
                        end;
                    end;
                    if LbOrderEnd then begin
                        if GrKeyRef."If Terminal Key 8" = 10 then begin
                            if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 8", ' ') > 0 then begin
                                RcStatus := GrKeyRef."Then Reference 8";
                            end;
                        end;
                    end;
                end;
            GrKeyRef."Comp. Operator 8"::"smaller/equal":
                begin
                    if GrKeyRef."If Terminal Key 8" = PiKey then begin
                        if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 8", ' ') >= 0 then begin
                            RcStatus := GrKeyRef."Then Reference 8";
                            if not KeyRefCheck1(PiKey, PdDate, PzClock, PcOrder) then begin
                                RcStatus := '';
                            end;
                        end;
                    end;
                    if LbOrderEnd then begin
                        if GrKeyRef."If Terminal Key 8" = 10 then begin
                            if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 8", ' ') >= 0 then begin
                                RcStatus := GrKeyRef."Then Reference 8";
                            end;
                        end;
                    end;
                end;
            GrKeyRef."Comp. Operator 8"::greater:
                begin
                    if GrKeyRef."If Terminal Key 8" = PiKey then begin
                        if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 8", ' ') < 0 then begin
                            RcStatus := GrKeyRef."Then Reference 8";
                        end;
                    end;
                    if LbOrderEnd then begin
                        if GrKeyRef."If Terminal Key 8" = 10 then begin
                            if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 8", ' ') < 0 then begin
                                RcStatus := GrKeyRef."Then Reference 8";
                            end;
                        end;
                    end;
                end;
            GrKeyRef."Comp. Operator 8"::"greater/equal":
                begin
                    if GrKeyRef."If Terminal Key 8" = PiKey then begin
                        if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 8", ' ') <= 0 then begin
                            RcStatus := GrKeyRef."Then Reference 8";
                        end;
                    end;
                    if LbOrderEnd then begin
                        if GrKeyRef."If Terminal Key 8" = 10 then begin
                            if GuStdServices.TvTimeDiff(PzClock, ' ', GrKeyRef."Comp. Clocking 8", ' ') <= 0 then begin
                                RcStatus := GrKeyRef."Then Reference 8";
                            end;
                        end;
                    end;
                end;
        end;
    end;

    [Scope('Internal')]
    procedure KeyRefCheck1(PiKey: Integer; PdDate: Date; PzClock: Time; PcOrder: Code[20]): Boolean
    var
        LbFlag: Boolean;
        LzComeClock: Time;
        LcComeRef: Code[1];
        LzLeaveClock: Time;
        LcLeaveRef: Code[1];
        LiBreakDistance: Integer;
    begin
        //KeyRefCheck1

        LiBreakDistance := GrKeyRef."Com/Leave auto.Break Distance";
        if LiBreakDistance = 0 then begin
            LiBreakDistance := 120;
        end;

        LbFlag := true;
        case PiKey of
            1:
                begin
                    if GrKeyRef."Com/L.auto.if Com/prev.greater" <> 0T then begin
                        LbFlag := false;
                        LzComeClock := 0T;
                        LcComeRef := '';
                        LzLeaveClock := 0T;
                        LcLeaveRef := '';
                        GrTimeClock.Reset;
                        GrTimeClock.SetRange(GrTimeClock."Employee No.", GrEmployee."No.");
                        GrTimeClock.SetRange(GrTimeClock."Current Date", PdDate - 1);
                        if GrTimeClock.Find('-') then begin
                            if GrTimeClock."Coming Clocking Original" <> 0T then begin
                                if GuStdServices.TvTimeInner(GrTimeClock."Coming Clocking Original",
                                   GrTimeClock."Coming Ref. Original", GrKeyRef."Com/L.auto.if Com/prev.greater", '', 000000T, 'F') then begin
                                    LbFlag := true;
                                end;
                            end;
                            repeat
                                if GrTimeClock."Coming Clocking Original" <> 0T then begin
                                    LzComeClock := GrTimeClock."Coming Clocking Original";
                                    LcComeRef := GrTimeClock."Coming Ref. Original";
                                end;
                                if GrTimeClock."Leaving Clocking Original" <> 0T then begin
                                    LzLeaveClock := GrTimeClock."Leaving Clocking Original";
                                    LcLeaveRef := GrTimeClock."Leaving Ref. Original";
                                end;
                            until GrTimeClock.Next = 0;
                        end;
                        if LbFlag then begin
                            LbFlag := false;
                            if (LzComeClock <> 0T) and (LzLeaveClock <> 0T) then begin
                                if GuStdServices.TvTimeDiff(LzComeClock, LcComeRef, LzLeaveClock, LcLeaveRef) > 0 then begin
                                    if GuStdServices.TvTimeDiff(LzLeaveClock, LcLeaveRef, PzClock, 'F') < LiBreakDistance then begin
                                        LbFlag := true;
                                    end;
                                end;
                            end;
                        end else begin
                            LbFlag := false;
                        end;
                    end;
                end;
            2:
                begin
                    if GrKeyRef."Com/L.auto.if Com/prev.greater" <> 0T then begin
                        LbFlag := false;
                        LzComeClock := 0T;
                        LcComeRef := '';
                        LzLeaveClock := 0T;
                        LcLeaveRef := '';
                        GrTimeClock.Reset;
                        GrTimeClock.SetRange(GrTimeClock."Employee No.", GrEmployee."No.");
                        GrTimeClock.SetRange(GrTimeClock."Current Date", PdDate - 1);
                        if GrTimeClock.Find('-') then begin
                            if GrTimeClock."Coming Clocking Original" <> 0T then begin
                                if GuStdServices.TvTimeInner(GrTimeClock."Coming Clocking Original",
                                   GrTimeClock."Coming Ref. Original", GrKeyRef."Com/L.auto.if Com/prev.greater", '', 000000T, 'F') then begin
                                    LbFlag := true;
                                end;
                            end;
                            repeat
                                if GrTimeClock."Coming Clocking Original" <> 0T then begin
                                    LzComeClock := GrTimeClock."Coming Clocking Original";
                                    LcComeRef := GrTimeClock."Coming Ref. Original";
                                end;
                                if GrTimeClock."Leaving Clocking Original" <> 0T then begin
                                    LzLeaveClock := GrTimeClock."Leaving Clocking Original";
                                    LcLeaveRef := GrTimeClock."Leaving Ref. Original";
                                end;
                            until GrTimeClock.Next = 0;
                        end;
                        if LbFlag then begin
                            LbFlag := false;
                            if (LzComeClock <> 0T) and (LzLeaveClock <> 0T) then begin
                                if GuStdServices.TvTimeDiff(LzLeaveClock, LcLeaveRef, LzComeClock, LcComeRef) > 0 then begin
                                    LbFlag := true;
                                end;
                            end else begin
                                if (LzComeClock <> 0T) and (LzLeaveClock = 0T) then begin
                                    LbFlag := true;
                                end;
                            end;
                        end else begin
                            LbFlag := false;
                        end;
                    end else begin
                        if GrKeyRef."Le.to Prev.if Com/prev.greater" <> 0T then begin
                            LbFlag := false;
                            GrTimeClock.Reset;
                            GrTimeClock.SetRange(GrTimeClock."Employee No.", GrEmployee."No.");
                            GrTimeClock.SetRange(GrTimeClock."Current Date", PdDate - 1);
                            if GrTimeClock.Find('-') then begin
                                repeat
                                    if GrTimeClock."Coming Clocking Original" <> 0T then begin
                                        if GuStdServices.TvTimeInner(GrTimeClock."Coming Clocking Original",
                                           GrTimeClock."Coming Ref. Original", GrKeyRef."Le.to Prev.if Com/prev.greater", '', 000000T, 'F') then begin
                                            LbFlag := true;
                                        end;
                                    end;
                                until GrTimeClock.Next = 0;
                            end;
                        end;
                    end;
                end;
            5:
                begin
                    GrTimeClock.Reset;
                    GrTimeClock.SetRange(GrTimeClock."Employee No.", GrEmployee."No.");
                    GrTimeClock.SetRange(GrTimeClock."Current Date", PdDate);
                    if GrTimeClock.Find('-') then begin
                        repeat
                            if GrTimeClock."Coming Clocking Original" <> 0T then begin
                                if GuStdServices.TvTimeDiff(GrTimeClock."Coming Clocking Original",
                                   GrTimeClock."Coming Ref. Original", PzClock, '') > 0 then begin
                                    LbFlag := false;
                                end;
                            end;
                        until GrTimeClock.Next = 0;
                    end;
                end;
        end;
        exit(LbFlag);
    end;

    [Scope('Internal')]
    procedure KeyRefCheckTarTime(PrKeyRef: Record "Org-Form/T"; PiKey: Integer; PdDate: Date; PzClock: Time) RcStatus: Code[1]
    var
        LcDayObj: Code[10];
        LiVal: Integer;
        LiDiff: Integer;
        LbPreDay: Boolean;
        LbFollDay: Boolean;
    begin
        //KeyRefCheckTarTime

        LbPreDay := true;
        LbFollDay := true;
        RcStatus := '';
        LiVal := 9999;
        if GrTimePlan.Get(GrEmployee."No.", PdDate) then begin
            if GrTimePlan."Alternative No." <> '' then begin
                if GrAlternative.Get(GrTimePlan."Alternative No.") then begin
                    GrAlterLine.Reset;
                    GrAlterLine.SetRange(GrAlterLine."Alternative No.", GrAlternative."No.");
                    if GrAlterLine.Find('-') then begin
                        repeat
                            if GrDayObj.Get(GrAlterLine."Day Object No.") then begin
                                if GrTargetObj.Get(GrDayObj."Target Object No. 1") then begin
                                    if (GrTargetObj."Target Begin Clocking" <> 0T) and (GrTargetObj."Target End Clocking" <> 0T) then begin
                                        if PiKey = 1 then begin
                                            LiDiff := GuStdServices.TvTimeDiff(
                                              GrTargetObj."Target Begin Clocking", GrTargetObj."Target Begin Reference", PzClock, 'V');
                                            if LiDiff >= 0 then begin
                                                LbPreDay := false;
                                            end;
                                            LiDiff := GuStdServices.TvTimeDiff(
                                              GrTargetObj."Target End Clocking", GrTargetObj."Target End Reference", PzClock, 'F');
                                            if LiDiff <= 0 then begin
                                                LbFollDay := false;
                                            end;
                                            LiDiff := Abs(GuStdServices.TvTimeDiff(
                                              GrTargetObj."Target Begin Clocking", GrTargetObj."Target Begin Reference", PzClock, ' '));
                                            if LiDiff < LiVal then begin
                                                LiVal := LiDiff;
                                                RcStatus := ' ';
                                            end;
                                        end;
                                        if PiKey = 2 then begin
                                            LiDiff := GuStdServices.TvTimeDiff(
                                              GrTargetObj."Target Begin Clocking", GrTargetObj."Target Begin Reference", PzClock, 'V');
                                            if LiDiff >= 0 then begin
                                                LbPreDay := false;
                                            end;
                                            LiDiff := GuStdServices.TvTimeDiff(
                                              GrTargetObj."Target End Clocking", GrTargetObj."Target End Reference", PzClock, 'F');
                                            if LiDiff <= 0 then begin
                                                LbFollDay := false;
                                            end;
                                            LiDiff := Abs(GuStdServices.TvTimeDiff(
                                              GrTargetObj."Target End Clocking", GrTargetObj."Target End Reference", PzClock, ' '));
                                            if LiDiff < LiVal then begin
                                                LiVal := LiDiff;
                                                RcStatus := ' ';
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        until GrAlterLine.Next = 0;
                    end;
                end;
            end else begin
                LcDayObj := '';
                if GrTimePlan."Day Object No. - Planned" <> '' then begin
                    LcDayObj := GrTimePlan."Day Object No. - Planned";
                end;
                if GrTimePlan."Day Object No. - Processed" <> '' then begin
                    LcDayObj := GrTimePlan."Day Object No. - Processed";
                end;
                if LcDayObj <> '' then begin
                    if GrDayObj.Get(LcDayObj) then begin
                        if GrTargetObj.Get(GrDayObj."Target Object No. 1") then begin
                            if (GrTargetObj."Target Begin Clocking" <> 0T) and (GrTargetObj."Target End Clocking" <> 0T) then begin
                                if PiKey = 1 then begin
                                    LiDiff := GuStdServices.TvTimeDiff(
                                      GrTargetObj."Target Begin Clocking", GrTargetObj."Target Begin Reference", PzClock, 'V');
                                    if LiDiff >= 0 then begin
                                        LbPreDay := false;
                                    end;
                                    LiDiff := GuStdServices.TvTimeDiff(
                                      GrTargetObj."Target End Clocking", GrTargetObj."Target End Reference", PzClock, 'F');
                                    if LiDiff <= 0 then begin
                                        LbFollDay := false;
                                    end;
                                    LiDiff := Abs(GuStdServices.TvTimeDiff(
                                      GrTargetObj."Target Begin Clocking", GrTargetObj."Target Begin Reference", PzClock, ' '));
                                    if LiDiff < LiVal then begin
                                        LiVal := LiDiff;
                                        RcStatus := ' ';
                                    end;
                                end;
                                if PiKey = 2 then begin
                                    LiDiff := GuStdServices.TvTimeDiff(
                                      GrTargetObj."Target Begin Clocking", GrTargetObj."Target Begin Reference", PzClock, 'V');
                                    if LiDiff >= 0 then begin
                                        LbPreDay := false;
                                    end;
                                    LiDiff := GuStdServices.TvTimeDiff(
                                      GrTargetObj."Target End Clocking", GrTargetObj."Target End Reference", PzClock, 'F');
                                    if LiDiff <= 0 then begin
                                        LbFollDay := false;
                                    end;
                                    LiDiff := Abs(GuStdServices.TvTimeDiff(
                                      GrTargetObj."Target End Clocking", GrTargetObj."Target End Reference", PzClock, ' '));
                                    if LiDiff < LiVal then begin
                                        LiVal := LiDiff;
                                        RcStatus := ' ';
                                    end;
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        end;
        if LbPreDay then begin
            if GrTimePlan.Get(GrEmployee."No.", PdDate - 1) then begin
                if GrTimePlan."Alternative No." <> '' then begin
                    if GrAlternative.Get(GrTimePlan."Alternative No.") then begin
                        GrAlterLine.Reset;
                        GrAlterLine.SetRange(GrAlterLine."Alternative No.", GrAlternative."No.");
                        if GrAlterLine.Find('-') then begin
                            repeat
                                if GrDayObj.Get(GrAlterLine."Day Object No.") then begin
                                    if GrTargetObj.Get(GrDayObj."Target Object No. 1") then begin
                                        if (GrTargetObj."Target Begin Clocking" <> 0T) and (GrTargetObj."Target End Clocking" <> 0T) then begin
                                            if PiKey = 1 then begin
                                                LiDiff := Abs(GuStdServices.TvTimeDiff(
                                                  GrTargetObj."Target Begin Clocking", GrTargetObj."Target Begin Reference", PzClock, 'F'));
                                                if (PrKeyRef."DObj. Com/Day bef.Tolerance" = 0) or
                                                   (PrKeyRef."DObj. Com/Day bef.Tolerance" >= LiDiff) then begin
                                                    if LiDiff < LiVal then begin
                                                        LiVal := LiDiff;
                                                        RcStatus := 'V';
                                                    end;
                                                end;
                                            end;
                                            if PiKey = 2 then begin
                                                LiDiff := GuStdServices.TvTimeDiff(
                                                  GrTargetObj."Target End Clocking", GrTargetObj."Target End Reference", PzClock, 'F');
                                                if LiDiff <= 0 then begin
                                                    LiVal := LiDiff;
                                                    RcStatus := 'V';
                                                end else begin
                                                    LiDiff := Abs(GuStdServices.TvTimeDiff(
                                                      GrTargetObj."Target End Clocking", GrTargetObj."Target End Reference", PzClock, 'F'));
                                                    if (PrKeyRef."DObj. Leave/Day bef.Tolerance" = 0) or
                                                       (PrKeyRef."DObj. Leave/Day bef.Tolerance" >= LiDiff) then begin
                                                        if LiDiff < LiVal then begin
                                                            LiVal := LiDiff;
                                                            RcStatus := 'V';
                                                        end;
                                                    end;
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            until GrAlterLine.Next = 0;
                        end;
                    end;
                end else begin
                    LcDayObj := '';
                    if GrTimePlan."Day Object No. - Planned" <> '' then begin
                        LcDayObj := GrTimePlan."Day Object No. - Planned";
                    end;
                    if GrTimePlan."Day Object No. - Processed" <> '' then begin
                        LcDayObj := GrTimePlan."Day Object No. - Processed";
                    end;
                    if LcDayObj <> '' then begin
                        if GrDayObj.Get(LcDayObj) then begin
                            if GrTargetObj.Get(GrDayObj."Target Object No. 1") then begin
                                if (GrTargetObj."Target Begin Clocking" <> 0T) and (GrTargetObj."Target End Clocking" <> 0T) then begin
                                    if PiKey = 1 then begin
                                        LiDiff := Abs(GuStdServices.TvTimeDiff(
                                          GrTargetObj."Target Begin Clocking", GrTargetObj."Target Begin Reference", PzClock, 'F'));
                                        if (PrKeyRef."DObj. Com/Day bef.Tolerance" = 0) or
                                           (PrKeyRef."DObj. Com/Day bef.Tolerance" >= LiDiff) then begin
                                            if LiDiff < LiVal then begin
                                                LiVal := LiDiff;
                                                RcStatus := 'V';
                                            end;
                                        end;
                                    end;
                                    if PiKey = 2 then begin
                                        LiDiff := GuStdServices.TvTimeDiff(
                                          GrTargetObj."Target End Clocking", GrTargetObj."Target End Reference", PzClock, 'F');
                                        if LiDiff <= 0 then begin
                                            LiVal := LiDiff;
                                            RcStatus := 'V';
                                        end else begin
                                            LiDiff := Abs(GuStdServices.TvTimeDiff(
                                              GrTargetObj."Target End Clocking", GrTargetObj."Target End Reference", PzClock, 'F'));
                                            if (PrKeyRef."DObj. Leave/Day bef.Tolerance" = 0) or
                                               (PrKeyRef."DObj. Leave/Day bef.Tolerance" >= LiDiff) then begin
                                                if LiDiff < LiVal then begin
                                                    LiVal := LiDiff;
                                                    RcStatus := 'V';
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        end;
        if LbFollDay then begin
            if GrTimePlan.Get(GrEmployee."No.", PdDate + 1) then begin
                if GrTimePlan."Alternative No." <> '' then begin
                    if GrAlternative.Get(GrTimePlan."Alternative No.") then begin
                        GrAlterLine.Reset;
                        GrAlterLine.SetRange(GrAlterLine."Alternative No.", GrAlternative."No.");
                        if GrAlterLine.Find('-') then begin
                            repeat
                                if GrDayObj.Get(GrAlterLine."Day Object No.") then begin
                                    if GrTargetObj.Get(GrDayObj."Target Object No. 1") then begin
                                        if (GrTargetObj."Target Begin Clocking" <> 0T) and (GrTargetObj."Target End Clocking" <> 0T) then begin
                                            if PiKey = 1 then begin
                                                LiDiff := GuStdServices.TvTimeDiff(
                                                  GrTargetObj."Target Begin Clocking", GrTargetObj."Target Begin Reference", PzClock, 'V');
                                                if LiDiff > 0 then begin
                                                    LiVal := LiDiff;
                                                    RcStatus := 'F';
                                                end else begin
                                                    LiDiff := Abs(GuStdServices.TvTimeDiff(
                                                      GrTargetObj."Target Begin Clocking", GrTargetObj."Target Begin Reference", PzClock, 'V'));
                                                    if (PrKeyRef."DObj. Com/Day foll.Tolerance" = 0) or
                                                       (PrKeyRef."DObj. Com/Day foll.Tolerance" >= LiDiff) then begin
                                                        if LiDiff < LiVal then begin
                                                            LiVal := LiDiff;
                                                            RcStatus := 'F';
                                                        end;
                                                    end;
                                                end;
                                            end;
                                            if PiKey = 2 then begin
                                                LiDiff := GuStdServices.TvTimeDiff(
                                                  GrTargetObj."Target Begin Clocking", GrTargetObj."Target Begin Reference", PzClock, 'V');
                                                if LiDiff >= 0 then begin
                                                    LiVal := LiDiff;
                                                    RcStatus := 'F';
                                                end else begin
                                                    LiDiff := Abs(GuStdServices.TvTimeDiff(
                                                      GrTargetObj."Target End Clocking", GrTargetObj."Target End Reference", PzClock, 'V'));
                                                    if (PrKeyRef."DObj. Leave/Day foll.Tolerance" = 0) or
                                                       (PrKeyRef."DObj. Leave/Day foll.Tolerance" >= LiDiff) then begin
                                                        if LiDiff < LiVal then begin
                                                            LiVal := LiDiff;
                                                            RcStatus := 'F';
                                                        end;
                                                    end;
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            until GrAlterLine.Next = 0;
                        end;
                    end;
                end else begin
                    LcDayObj := '';
                    if GrTimePlan."Day Object No. - Planned" <> '' then begin
                        LcDayObj := GrTimePlan."Day Object No. - Planned";
                    end;
                    if GrTimePlan."Day Object No. - Processed" <> '' then begin
                        LcDayObj := GrTimePlan."Day Object No. - Processed";
                    end;
                    if LcDayObj <> '' then begin
                        if GrDayObj.Get(LcDayObj) then begin
                            if GrTargetObj.Get(GrDayObj."Target Object No. 1") then begin
                                if (GrTargetObj."Target Begin Clocking" <> 0T) and (GrTargetObj."Target End Clocking" <> 0T) then begin
                                    if PiKey = 1 then begin
                                        LiDiff := GuStdServices.TvTimeDiff(
                                          GrTargetObj."Target Begin Clocking", GrTargetObj."Target Begin Reference", PzClock, 'V');
                                        if LiDiff > 0 then begin
                                            LiVal := LiDiff;
                                            RcStatus := 'F';
                                        end else begin
                                            LiDiff := Abs(GuStdServices.TvTimeDiff(
                                              GrTargetObj."Target Begin Clocking", GrTargetObj."Target Begin Reference", PzClock, 'V'));
                                            if (PrKeyRef."DObj. Com/Day foll.Tolerance" = 0) or
                                               (PrKeyRef."DObj. Com/Day foll.Tolerance" >= LiDiff) then begin
                                                if LiDiff < LiVal then begin
                                                    LiVal := LiDiff;
                                                    RcStatus := 'F';
                                                end;
                                            end;
                                        end;
                                    end;
                                    if PiKey = 2 then begin
                                        LiDiff := GuStdServices.TvTimeDiff(
                                          GrTargetObj."Target Begin Clocking", GrTargetObj."Target Begin Reference", PzClock, 'V');
                                        if LiDiff >= 0 then begin
                                            LiVal := LiDiff;
                                            RcStatus := 'F';
                                        end else begin
                                            LiDiff := Abs(GuStdServices.TvTimeDiff(
                                              GrTargetObj."Target End Clocking", GrTargetObj."Target End Reference", PzClock, 'V'));
                                            if (PrKeyRef."DObj. Leave/Day foll.Tolerance" = 0) or
                                               (PrKeyRef."DObj. Leave/Day foll.Tolerance" >= LiDiff) then begin
                                                if LiDiff < LiVal then begin
                                                    LiVal := LiDiff;
                                                    RcStatus := 'F';
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        end;
        exit(RcStatus);
    end;

    [Scope('Internal')]
    procedure KeyRefCheckTarTime1(PrKeyRef: Record "Org-Form/T"; PiKey: Integer; PdDate: Date; PzClock: Time) RcStatus: Code[1]
    var
        LcDayObj: Code[10];
        LiDiff: Integer;
    begin
        //KeyRefCheckTarTime1

        RcStatus := '';
        if GrTimePlan.Get(GrEmployee."No.", PdDate - 1) then begin
            if GrTimePlan."Alternative No." <> '' then begin
                if GrAlternative.Get(GrTimePlan."Alternative No.") then begin
                    GrAlterLine.Reset;
                    GrAlterLine.SetRange(GrAlterLine."Alternative No.", GrAlternative."No.");
                    if GrAlterLine.Find('-') then begin
                        repeat
                            if GrDayObj.Get(GrAlterLine."Day Object No.") then begin
                                if GrTargetObj.Get(GrDayObj."Target Object No. 1") then begin
                                    if (GrTargetObj."Target End Clocking" <> 0T) and (GrTargetObj."Target End Reference" = 'F') then begin
                                        LiDiff := GuStdServices.TvTimeDiff(PzClock, ' ', GrTargetObj."Target End Clocking", ' ');
                                        if LiDiff >= 0 then begin
                                            RcStatus := 'V';
                                        end;
                                    end;
                                end;
                            end;
                        until GrAlterLine.Next = 0;
                    end;
                end;
            end else begin
                LcDayObj := '';
                if GrTimePlan."Day Object No. - Planned" <> '' then begin
                    LcDayObj := GrTimePlan."Day Object No. - Planned";
                end;
                if GrTimePlan."Day Object No. - Processed" <> '' then begin
                    LcDayObj := GrTimePlan."Day Object No. - Processed";
                end;
                if LcDayObj <> '' then begin
                    if GrDayObj.Get(LcDayObj) then begin
                        if GrTargetObj.Get(GrDayObj."Target Object No. 1") then begin
                            if (GrTargetObj."Target End Clocking" <> 0T) and (GrTargetObj."Target End Reference" = 'F') then begin
                                LiDiff := GuStdServices.TvTimeDiff(PzClock, ' ', GrTargetObj."Target End Clocking", ' ');
                                if LiDiff >= 0 then begin
                                    RcStatus := 'V';
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        end;
        if GrTimePlan.Get(GrEmployee."No.", PdDate + 1) then begin
            if GrTimePlan."Alternative No." <> '' then begin
                if GrAlternative.Get(GrTimePlan."Alternative No.") then begin
                    GrAlterLine.Reset;
                    GrAlterLine.SetRange(GrAlterLine."Alternative No.", GrAlternative."No.");
                    if GrAlterLine.Find('-') then begin
                        repeat
                            if GrDayObj.Get(GrAlterLine."Day Object No.") then begin
                                if GrTargetObj.Get(GrDayObj."Target Object No. 1") then begin
                                    if (GrTargetObj."Target Begin Clocking" <> 0T) and (GrTargetObj."Target Begin Reference" = 'V') then begin
                                        LiDiff := GuStdServices.TvTimeDiff(GrTargetObj."Target Begin Clocking", ' ', PzClock, ' ');
                                        if LiDiff >= 0 then begin
                                            RcStatus := 'F';
                                        end;
                                    end;
                                end;
                            end;
                        until GrAlterLine.Next = 0;
                    end;
                end;
            end else begin
                LcDayObj := '';
                if GrTimePlan."Day Object No. - Planned" <> '' then begin
                    LcDayObj := GrTimePlan."Day Object No. - Planned";
                end;
                if GrTimePlan."Day Object No. - Processed" <> '' then begin
                    LcDayObj := GrTimePlan."Day Object No. - Processed";
                end;
                if LcDayObj <> '' then begin
                    if GrDayObj.Get(LcDayObj) then begin
                        if GrTargetObj.Get(GrDayObj."Target Object No. 1") then begin
                            if (GrTargetObj."Target Begin Clocking" <> 0T) and (GrTargetObj."Target Begin Reference" = 'V') then begin
                                LiDiff := GuStdServices.TvTimeDiff(GrTargetObj."Target Begin Clocking", ' ', PzClock, ' ');
                                if LiDiff >= 0 then begin
                                    RcStatus := 'F';
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        end;
        exit(RcStatus);
    end;

    [Scope('Internal')]
    procedure KeyRefCheckComLea(PiKey: Integer; PdDate: Date; PzClock: Time) RcStatus: Code[1]
    var
        LbPreDay: Boolean;
        LbFollDay: Boolean;
        LzComLeaLimitPreDay: Time;
        LzComLeaLimitFollDay: Time;
        LzComeClock: Time;
        LcComeRef: Code[1];
        LzLeaveClock: Time;
        LcLeaveRef: Code[1];
    begin
        //KeyRefCheckComLea

        RcStatus := '';
        LbPreDay := false;
        LbFollDay := false;

        LzComLeaLimitPreDay := GrKeyRef."Ref. Com/Leav.Prev.Day Limit";
        if LzComLeaLimitPreDay = 0T then begin
            LzComLeaLimitPreDay := 180000T;
        end;
        LzComLeaLimitFollDay := GrKeyRef."Ref. Com/Leav.Follow.Day Limit";
        if LzComLeaLimitFollDay = 0T then begin
            LzComLeaLimitFollDay := 060000T;
        end;

        if PiKey = 1 then begin
            if GuStdServices.TvTimeDiff(230000T, ' ', PzClock, ' ') >= 0 then begin
                RcStatus := 'F';
                exit(RcStatus);
            end else begin
                if GuStdServices.TvTimeDiff(LzComLeaLimitPreDay, ' ', PzClock, ' ') >= 0 then begin
                    LzComeClock := 0T;
                    LcComeRef := '';
                    GrTimeClock.Reset;
                    GrTimeClock.SetRange(GrTimeClock."Employee No.", GrEmployee."No.");
                    GrTimeClock.SetRange(GrTimeClock."Current Date", PdDate);
                    if GrTimeClock.Find('-') then begin
                        repeat
                            if GrTimeClock."Coming Clocking Original" <> 0T then begin
                                LzComeClock := GrTimeClock."Coming Clocking Original";
                                LcComeRef := GrTimeClock."Coming Ref. Original";
                            end;
                        until GrTimeClock.Next = 0;
                    end;
                    if (LzComeClock <> 0T) and (LcComeRef <> 'V') then begin
                        exit(RcStatus);
                    end else begin
                        RcStatus := 'F';
                        exit(RcStatus);
                    end;
                end;
            end;
        end;
        if PiKey = 2 then begin
            if GuStdServices.TvTimeDiff(PzClock, ' ', LzComLeaLimitFollDay, ' ') >= 0 then begin
                LzComeClock := 0T;
                LcComeRef := '';
                GrTimeClock.Reset;
                GrTimeClock.SetRange(GrTimeClock."Employee No.", GrEmployee."No.");
                GrTimeClock.SetRange(GrTimeClock."Current Date", PdDate);
                if GrTimeClock.Find('-') then begin
                    repeat
                        if GrTimeClock."Coming Clocking Original" <> 0T then begin
                            LzComeClock := GrTimeClock."Coming Clocking Original";
                            LcComeRef := GrTimeClock."Coming Ref. Original";
                        end;
                    until GrTimeClock.Next = 0;
                end;
                if (LzComeClock <> 0T) and (LcComeRef <> 'V') then begin
                    exit(RcStatus);
                end;
                LzComeClock := 0T;
                LcComeRef := '';
                LzLeaveClock := 0T;
                LcLeaveRef := '';
                GrTimeClock.Reset;
                GrTimeClock.SetRange(GrTimeClock."Employee No.", GrEmployee."No.");
                GrTimeClock.SetRange(GrTimeClock."Current Date", PdDate - 1);
                if GrTimeClock.Find('-') then begin
                    repeat
                        if GrTimeClock."Coming Clocking Original" <> 0T then begin
                            LzComeClock := GrTimeClock."Coming Clocking Original";
                            LcComeRef := GrTimeClock."Coming Ref. Original";
                        end;
                        if GrTimeClock."Leaving Clocking Original" <> 0T then begin
                            LzLeaveClock := GrTimeClock."Leaving Clocking Original";
                            LcLeaveRef := GrTimeClock."Leaving Ref. Original";
                        end;
                    until GrTimeClock.Next = 0;
                end;
                if (LzComeClock <> 0T) and (LzLeaveClock = 0T) then begin
                    RcStatus := 'V';
                    exit(RcStatus);
                end;
                if (LzComeClock <> 0T) and (LzLeaveClock <> 0T) then begin
                    if GuStdServices.TvTimeDiff(LzComeClock, LcComeRef, LzLeaveClock, LcLeaveRef) < 0 then begin
                        RcStatus := 'V';
                        exit(RcStatus);
                    end;
                end;
            end else begin
                GrTimeClock.Reset;
                GrTimeClock.SetRange(GrTimeClock."Employee No.", GrEmployee."No.");
                GrTimeClock.SetRange(GrTimeClock."Current Date", PdDate + 1);
                if GrTimeClock.Find('-') then begin
                    if GrTimeClock."Coming Clocking Original" <> 0T then begin
                        if GuStdServices.TvTimeDiff(GrTimeClock."Coming Clocking Original",
                           GrTimeClock."Coming Ref. Original", PzClock, 'V') >= 0 then begin
                            RcStatus := 'F';
                            exit(RcStatus);
                        end;
                    end;
                end;
            end;
        end;

        exit(RcStatus);
    end;

    [Scope('Internal')]
    procedure KeyRefCheckDept(PiKey: Integer; PdDate: Date; PzClock: Time) RcStatus: Code[1]
    var
        LbPreDay: Boolean;
        LbFollDay: Boolean;
        LzDeptLimitPreDay: Time;
        LzDeptLimitFollDay: Time;
        LzComeClock: Time;
        LcComeRef: Code[1];
        LzLeaveClock: Time;
        LcLeaveRef: Code[1];
    begin
        //KeyRefCheckDept

        RcStatus := '';
        LbPreDay := false;
        LbFollDay := false;

        LzDeptLimitPreDay := GrKeyRef."Ref. Dept.Prev.Day Limit";
        if LzDeptLimitPreDay = 0T then begin
            LzDeptLimitPreDay := 200000T;
        end;
        LzDeptLimitFollDay := GrKeyRef."Ref. Dept.Follow.Day Limit";
        if LzDeptLimitFollDay = 0T then begin
            LzDeptLimitFollDay := 060000T;
        end;

        if GuStdServices.TvTimeDiff(PzClock, ' ', LzDeptLimitFollDay, ' ') >= 0 then begin
            LzComeClock := 0T;
            LcComeRef := '';
            LzLeaveClock := 0T;
            LcLeaveRef := '';
            GrTimeClock.Reset;
            GrTimeClock.SetRange(GrTimeClock."Employee No.", GrEmployee."No.");
            GrTimeClock.SetRange(GrTimeClock."Current Date", PdDate - 1);
            if GrTimeClock.Find('-') then begin
                repeat
                    if GrTimeClock."Coming Clocking Original" <> 0T then begin
                        LzComeClock := GrTimeClock."Coming Clocking Original";
                        LcComeRef := GrTimeClock."Coming Ref. Original";
                    end;
                    if GrTimeClock."Leaving Clocking Original" <> 0T then begin
                        LzLeaveClock := GrTimeClock."Leaving Clocking Original";
                        LcLeaveRef := GrTimeClock."Leaving Ref. Original";
                    end;
                until GrTimeClock.Next = 0;
            end;
            if LzComeClock <> 0T then begin
                if GuStdServices.TvTimeDiff(LzComeClock, LcComeRef, PzClock, 'F') < 0 then begin
                    LbFollDay := true;
                end;
            end;
            if LzLeaveClock <> 0T then begin
                if GuStdServices.TvTimeDiff(LzLeaveClock, LcLeaveRef, PzClock, 'F') < 0 then begin
                    LbFollDay := true;
                end;
            end;
            if (LzComeClock <> 0T) and (LzLeaveClock = 0T) then begin
                LbFollDay := true;
            end;
            if (LzComeClock <> 0T) and (LzLeaveClock <> 0T) then begin
                if GuStdServices.TvTimeDiff(LzComeClock, LcComeRef, LzLeaveClock, LcLeaveRef) < 0 then begin
                    LbFollDay := true;
                end;
            end;
            if LbFollDay then begin
                LzComeClock := 0T;
                LcComeRef := '';
                LzLeaveClock := 0T;
                LcLeaveRef := '';
                GrTimeClock.Reset;
                GrTimeClock.SetRange(GrTimeClock."Employee No.", GrEmployee."No.");
                GrTimeClock.SetRange(GrTimeClock."Current Date", PdDate);
                if GrTimeClock.Find('-') then begin
                    if GrTimeClock."Coming Clocking Original" <> 0T then begin
                        LzComeClock := GrTimeClock."Coming Clocking Original";
                        LcComeRef := GrTimeClock."Coming Ref. Original";
                    end;
                    if GrTimeClock."Leaving Clocking Original" <> 0T then begin
                        LzLeaveClock := GrTimeClock."Leaving Clocking Original";
                        LcLeaveRef := GrTimeClock."Leaving Ref. Original";
                    end;
                end;
                if LzComeClock <> 0T then begin
                    if GuStdServices.TvTimeDiff(LzComeClock, LcComeRef, PzClock, ' ') >= 0 then begin
                        LbFollDay := false;
                    end;
                end;
                if LzLeaveClock <> 0T then begin
                    if GuStdServices.TvTimeDiff(LzLeaveClock, LcLeaveRef, PzClock, ' ') >= 0 then begin
                        LbFollDay := false;
                    end;
                end;
            end;
            if LbFollDay then begin
                RcStatus := 'V';
            end;
        end;

        if not LbFollDay then begin
            if GuStdServices.TvTimeDiff(LzDeptLimitPreDay, ' ', PzClock, ' ') >= 0 then begin
                LzComeClock := 0T;
                LcComeRef := '';
                LzLeaveClock := 0T;
                LcLeaveRef := '';
                GrTimeClock.Reset;
                GrTimeClock.SetRange(GrTimeClock."Employee No.", GrEmployee."No.");
                GrTimeClock.SetRange(GrTimeClock."Current Date", PdDate + 1);
                if GrTimeClock.Find('-') then begin
                    if GrTimeClock."Coming Clocking Original" <> 0T then begin
                        LzComeClock := GrTimeClock."Coming Clocking Original";
                        LcComeRef := GrTimeClock."Coming Ref. Original";
                    end;
                    if GrTimeClock."Leaving Clocking Original" <> 0T then begin
                        LzLeaveClock := GrTimeClock."Leaving Clocking Original";
                        LcLeaveRef := GrTimeClock."Leaving Ref. Original";
                    end;
                end;
                if LzComeClock <> 0T then begin
                    if GuStdServices.TvTimeDiff(LzComeClock, LcComeRef, PzClock, 'V') >= 0 then begin
                        LbPreDay := true;
                    end;
                end;
                if LzLeaveClock <> 0T then begin
                    if GuStdServices.TvTimeDiff(LzLeaveClock, LcLeaveRef, PzClock, 'V') >= 0 then begin
                        LbPreDay := true;
                    end;
                end;
                if LbPreDay then begin
                    RcStatus := 'F';
                end;
            end;
        end;

        exit(RcStatus);
    end;

    [Scope('Internal')]
    procedure KeyRefCheckBreakAccess(PiKey: Integer; PdDate: Date; PzClock: Time) RcStatus: Code[1]
    var
        LiDiff: Integer;
        LbPreDay: Boolean;
        LbFollDay: Boolean;
        LbFollDayPrio: Boolean;
        LzBreakLimitPreDay: Time;
        LzBreakLimitFollDay: Time;
        LzComeClock: Time;
        LcComeRef: Code[1];
        LzLeaveClock: Time;
        LcLeaveRef: Code[1];
    begin
        //KeyRefCheckBreakAccess

        RcStatus := '';
        LbPreDay := false;
        LbFollDay := false;
        LbFollDayPrio := false;

        LzBreakLimitPreDay := GrKeyRef."Ref. Break Prev. Day Limit";
        if LzBreakLimitPreDay = 0T then begin
            LzBreakLimitPreDay := 200000T;
        end;
        LzBreakLimitFollDay := GrKeyRef."Ref. Break Follow. Day Limit";
        if LzBreakLimitFollDay = 0T then begin
            LzBreakLimitFollDay := 060000T;
        end;

        if GuStdServices.TvTimeDiff(PzClock, ' ', LzBreakLimitFollDay, ' ') >= 0 then begin
            LzComeClock := 0T;
            LcComeRef := '';
            LzLeaveClock := 0T;
            LcLeaveRef := '';
            GrTimeClock.Reset;
            GrTimeClock.SetRange(GrTimeClock."Employee No.", GrEmployee."No.");
            GrTimeClock.SetRange(GrTimeClock."Current Date", PdDate - 1);
            if GrTimeClock.Find('-') then begin
                repeat
                    if (GrTimeClock."Coming Clocking Original" <> 0T) and
                       (GrTimeClock."Coming Source" <> GrTimeClock."Coming Source"::"Deleted Clocking") then begin
                        LzComeClock := GrTimeClock."Coming Clocking Original";
                        LcComeRef := GrTimeClock."Coming Ref. Original";
                    end;
                    if (GrTimeClock."Leaving Clocking Original" <> 0T) and
                       (GrTimeClock."Leaving Source" <> GrTimeClock."Leaving Source"::"Deleted Clocking") then begin
                        LzLeaveClock := GrTimeClock."Leaving Clocking Original";
                        LcLeaveRef := GrTimeClock."Leaving Ref. Original";
                    end;
                until GrTimeClock.Next = 0;
            end;
            if (LzComeClock <> 0T) and (LzLeaveClock = 0T) then begin
                LbFollDay := true;
            end;
            if (LzComeClock <> 0T) and (LzLeaveClock <> 0T) then begin
                if GuStdServices.TvTimeDiff(LzComeClock, LcComeRef, LzLeaveClock, LcLeaveRef) < 0 then begin
                    LbFollDay := true;
                end;
            end;
            if LzComeClock <> 0T then begin
                LiDiff := GuStdServices.TvTimeDiff(PzClock, 'F', LzComeClock, LcComeRef);
                if LiDiff >= (GrKeyRef."Ref. Break Follow. Round/Min" * (-1)) then begin
                    LbFollDay := true;
                end;
            end;
            if LzLeaveClock <> 0T then begin
                LiDiff := GuStdServices.TvTimeDiff(PzClock, 'F', LzLeaveClock, LcLeaveRef);
                if LiDiff >= (GrKeyRef."Ref. Break Follow. Round/Min" * (-1)) then begin
                    LbFollDayPrio := true;
                end;
            end;
            if (LbFollDay = true) and (LbFollDayPrio = false) then begin
                LzComeClock := 0T;
                LcComeRef := '';
                LzLeaveClock := 0T;
                LcLeaveRef := '';
                GrTimeClock.Reset;
                GrTimeClock.SetRange(GrTimeClock."Employee No.", GrEmployee."No.");
                GrTimeClock.SetRange(GrTimeClock."Current Date", PdDate);
                if GrTimeClock.Find('-') then begin
                    if (GrTimeClock."Coming Clocking Original" <> 0T) and
                       (GrTimeClock."Coming Source" <> GrTimeClock."Coming Source"::"Deleted Clocking") then begin
                        LzComeClock := GrTimeClock."Coming Clocking Original";
                        LcComeRef := GrTimeClock."Coming Ref. Original";
                    end;
                    if (GrTimeClock."Leaving Clocking Original" <> 0T) and
                       (GrTimeClock."Leaving Source" <> GrTimeClock."Leaving Source"::"Deleted Clocking") then begin
                        LzLeaveClock := GrTimeClock."Leaving Clocking Original";
                        LcLeaveRef := GrTimeClock."Leaving Ref. Original";
                    end;
                end;
                if LzComeClock <> 0T then begin
                    if GuStdServices.TvTimeDiff(LzComeClock, LcComeRef, PzClock, ' ') >= 0 then begin
                        LbFollDay := false;
                    end;
                end;
                if LzLeaveClock <> 0T then begin
                    if GuStdServices.TvTimeDiff(LzLeaveClock, LcLeaveRef, PzClock, ' ') >= 0 then begin
                        LbFollDay := false;
                    end;
                end;
            end;
            if (LbFollDay = true) or (LbFollDayPrio = true) then begin
                RcStatus := 'V';
            end;
        end;

        if not LbFollDay then begin
            if GuStdServices.TvTimeDiff(LzBreakLimitPreDay, ' ', PzClock, ' ') >= 0 then begin
                LzComeClock := 0T;
                LcComeRef := '';
                LzLeaveClock := 0T;
                LcLeaveRef := '';
                GrTimeClock.Reset;
                GrTimeClock.SetRange(GrTimeClock."Employee No.", GrEmployee."No.");
                GrTimeClock.SetRange(GrTimeClock."Current Date", PdDate + 1);
                if GrTimeClock.Find('-') then begin
                    if (GrTimeClock."Coming Clocking Original" <> 0T) and
                       (GrTimeClock."Coming Source" <> GrTimeClock."Coming Source"::"Deleted Clocking") then begin
                        LzComeClock := GrTimeClock."Coming Clocking Original";
                        LcComeRef := GrTimeClock."Coming Ref. Original";
                    end;
                    if (GrTimeClock."Leaving Clocking Original" <> 0T) and
                       (GrTimeClock."Leaving Source" <> GrTimeClock."Leaving Source"::"Deleted Clocking") then begin
                        LzLeaveClock := GrTimeClock."Leaving Clocking Original";
                        LcLeaveRef := GrTimeClock."Leaving Ref. Original";
                    end;
                end;
                if LzComeClock <> 0T then begin
                    if GuStdServices.TvTimeDiff(LzComeClock, LcComeRef, PzClock, 'V') >= 0 then begin
                        LbPreDay := true;
                    end;
                end;
                if LzLeaveClock <> 0T then begin
                    if GuStdServices.TvTimeDiff(LzLeaveClock, LcLeaveRef, PzClock, 'V') >= 0 then begin
                        LbPreDay := true;
                    end;
                end;
                if LbPreDay then begin
                    RcStatus := 'F';
                end;
            end;
        end;

        exit(RcStatus);
    end;

    [Scope('Internal')]
    procedure KeyRefNightshift(PbKeyRefCheck: Boolean; PdDate: Date): Boolean
    begin
        //KeyRefNightshift

        if GrKeyRef."Coming-Limit for Nightshift" = 0T then begin
            if PbKeyRefCheck then begin
                exit(true);
            end else begin
                exit(false);
            end;
        end;

        GrTimeClock.Reset;
        GrTimeClock.SetRange(GrTimeClock."Employee No.", GrEmployee."No.");
        GrTimeClock.SetRange(GrTimeClock."Current Date", PdDate - 1);
        if GrTimeClock.Find('-') then begin
            if (GrTimeClock."Coming Clocking Original" <> 0T) and
               (GrTimeClock."Coming Source" <> GrTimeClock."Coming Source"::"Deleted Clocking") then begin
                if GuStdServices.TvTimeDiff(GrKeyRef."Coming-Limit for Nightshift", '',
                   GrTimeClock."Coming Clocking Original", GrTimeClock."Coming Ref. Original") >= 0 then begin
                    exit(true);
                end;
            end;
        end;
        exit(false);
    end;
}

