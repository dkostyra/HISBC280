page 5056858 "HISEmployee History Lines/T"
{
    Caption = 'Employee History Lines';
    DataCaptionExpression = GtTitle;
    PageType = List;
    SourceTable = "Employee Field Line/T";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Field Name"; "Field Name")
                {
                    ApplicationArea = All;
                    Caption = 'Field Name';
                    Editable = HIST1Editable;
                }
                field("Field Value"; "Field Value")
                {
                    ApplicationArea = All;
                    Caption = 'Value';
                    Editable = HIST2Editable;
                }
                field("Field Value from Date"; "Field Value from Date")
                {
                    ApplicationArea = All;
                    Caption = 'modified at';
                    Editable = HIST3Editable;
                }
                field("Field Value to Date"; "Field Value to Date")
                {
                    ApplicationArea = All;
                    Caption = 'until';
                    Editable = HIST4Editable;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        if Rec."Org-Form History" > 0 then begin
            Rec."Field Name" := Format(Rec."Org-Form History");
            Rec."Field Value" := Rec."Org-Value History";
            Rec."Field Value from Date" := Rec."Org-Value from Date";
            Rec."Field Value to Date" := Rec."Org-Value to Date";
        end;
        if Rec."Vacation Field" > 0 then begin
            Rec."Field Name" := Format(Rec."Vacation Field");
            Rec."Field Value" := Format(Rec."Vacation Value");
            Rec."Field Value from Date" := Rec."Vacation Value from Date";
            Rec."Field Value to Date" := Rec."Vacation Value to Date";
        end;
        if Rec."Date Field" > 0 then begin
            Rec."Field Name" := Format(Rec."Date Field");
            Rec."Field Value" := Format(Rec."Date Value");
            Rec."Field Value from Date" := Rec."Date Value from Date";
            Rec."Field Value to Date" := Rec."Date Value to Date";
        end;
        if Rec."Text Field" > 0 then begin
            Rec."Field Name" := Format(Rec."Text Field");
            Rec."Field Value" := Rec."Text Value";
            Rec."Field Value from Date" := Rec."Text Value from Date";
            Rec."Field Value to Date" := Rec."Text Value to Date";
        end;
        if Rec."Decimal Field" > 0 then begin
            Rec."Field Name" := Format(Rec."Decimal Field");
            Rec."Field Value" := Format(Rec."Decimal Value");
            Rec."Field Value from Date" := Rec."Decimal Value from Date";
            Rec."Field Value to Date" := Rec."Decimal Value to Date";
        end;
        if Rec."Code Field" > 0 then begin
            Rec."Field Name" := Format(Rec."Code Field");
            Rec."Field Value" := Rec."Code Value";
            Rec."Field Value from Date" := Rec."Code Value from Date";
            Rec."Field Value to Date" := Rec."Code Value to Date";
        end;
    end;

    trigger OnDeleteRecord(): Boolean
    begin
        if GoPermissionType = GoPermissionType::read then begin
            Error(TgError999);
        end;

        if (GcID = 'HIST') and not GbHistoryEdit then begin
            exit(false);
        end;
    end;

    trigger OnModifyRecord(): Boolean
    begin
        if GoPermissionType = GoPermissionType::read then begin
            Error(TgError999);
        end;
    end;

    trigger OnOpenPage()
    var
        LbFilterPers: Boolean;
    begin
        GuStdServices.TvUserPermissionCheckPage(CurrPage.ObjectId(false), GoPermissionType);
        if GoPermissionType = GoPermissionType::read then begin
            CurrPage.Editable(false);
            GbPermissionEnabled := false;
        end else begin
            GbPermissionEnabled := true;
        end;

        GrSetup.Get('1');
        GrSetup2.Get('1');
        GbHistoryEdit := GrSetup."GE/History editable";
        GbProtectedArea := false;
        if UpperCase(UserId) <> '' then begin
            GrUserLine.Reset;
            GrUserLine.SetRange(GrUserLine."User No.", UpperCase(UserId));
            if GrUserLine.Find('-') then begin
                if not GbHistoryEdit then begin
                    GbHistoryEdit := GrUserLine."EM/History editable";
                end;
                GbProtectedArea := GrUserLine."Access protected area";
            end;
        end;
        if UpperCase(UserId) <> '' then begin
            GrUserLineTM.Reset;
            GrUserLineTM.SetRange(GrUserLineTM."User No.", UpperCase(UserId));
            if GrUserLineTM.Find('-') then begin
                if GrUserLineTM.EmplHistory = GrUserLineTM.EmplHistory::blocked then begin
                    Error(TgError999);
                end;
            end;
        end;

        HIST1Editable := false;
        HIST2Editable := false;
        HIST3Editable := false;
        HIST4Editable := false;
        if GbHistoryEdit then begin
            HIST1Editable := true;
            HIST2Editable := true;
            HIST3Editable := true;
            HIST4Editable := true;
        end;

        Reset;
        FilterGroup(4);
        SetRange("Employee No.", GcEmplNo);
        SetRange("Empl. Field No.", TgConstHISTORY);
        FilterGroup(0);
    end;

    var
        GuStdServices: Codeunit "StandardServices/T";
        GrSetup: Record "TempVision Setup Vol.1/T";
        GrSetup2: Record "TempVision Setup Vol.2/T";
        GrUserLine: Record "User Line Vol.1/T";
        GrUserLineTM: Record "UserLine/TM";
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;
        GtTitle: Text[250];
        GcID: Code[10];
        GcEmplNo: Code[20];
        GcEmplFieldNo: Code[20];
        GtStatusFilter: Text[30];
        TgText001: Label 'Do you want to start the terminal transfer of the employee data?';
        TgError001: Label 'For this employee all modules are disabled.';
        TgError002: Label 'It is not possible to create an employee as stand-in and superior at the same time';
        TgError003: Label 'It is not possible to create an employee as stand-in and superior at the same time';
        TgError004: Label 'It is only possible to create an employee as superior just once';
        TgError005: Label 'It is only possible to create an employee as stand-in just once';
        GbHistoryEdit: Boolean;
        TgError006: Label 'Substitutes are not provided for the Time Corrections-Workflow';
        GbProtectedArea: Boolean;
        TgError007: Label 'Allocation of Terminals in the protected area not allowed';
        GdDefFrDate: Date;
        GdDefToDate: Date;
        TgError008: Label 'Employees %1 is already lent from %2 to %3 to %4 %5.';
        TgError999: Label 'Modifying not allowed for this user';
        TgConstHISTORY: Label 'HISTORY';
        [InDataSet]
        HIST1Editable: Boolean;
        [InDataSet]
        HIST2Editable: Boolean;
        [InDataSet]
        HIST3Editable: Boolean;
        [InDataSet]
        HIST4Editable: Boolean;

    [Scope('Internal')]
    procedure Def(PtTitle: Text[250]; PcID: Code[10]; PcEmplNo: Code[20]; PcEmplFieldNo: Code[20]; PtStatusFilter: Text[30])
    begin
        GtTitle := PtTitle;
        GcID := PcID;
        GcEmplNo := PcEmplNo;
        GcEmplFieldNo := PcEmplFieldNo;
        GtStatusFilter := PtStatusFilter;
    end;

    [Scope('Internal')]
    procedure Def1(PdFrDate: Date; PdToDate: Date)
    begin
        GdDefFrDate := PdFrDate;
        GdDefToDate := PdToDate;
    end;

    [Scope('Internal')]
    procedure Back(var BcEmplNo: Code[20]; var BcEmplFieldNo: Code[20]; var BiLineNo: Integer)
    begin
        BcEmplNo := "Employee No.";
        BcEmplFieldNo := "Empl. Field No.";
        BiLineNo := "Line No.";
    end;
}

