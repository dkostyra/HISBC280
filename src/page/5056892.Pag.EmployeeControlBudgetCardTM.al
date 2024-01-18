page 5056892 "EmployeeControlBudgetCard/TM"
{
    Caption = 'Employee Budget Card';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    SourceTable = "EmployeeControl/TM";
    SourceTableView = SORTING ("Employee No.", "Line No.")
                      ORDER(Ascending);

    layout
    {
        area(content)
        {
            group("Equipment/Payment in Kind")
            {
                Caption = 'Equipment/Payment in Kind General';
                field(AttachmentExisting7; AttachmentExisting)
                {
                    ApplicationArea = All;
                    Caption = 'Attachment Existing';

                    trigger OnAssistEdit()
                    begin
                        ProcessAttachmentExisting;
                    end;
                }
                field(ProcessingType7; ProcessingType)
                {
                    ApplicationArea = All;
                    Caption = 'Processing Type';
                    Editable = false;

                    trigger OnValidate()
                    begin
                        if (Rec.ProcessingType > 0) and
                           (Rec.ProcessingType <> Rec.ProcessingType::"Employee Property") then begin
                            Rec.ProcessingType := Rec.ProcessingType::"Employee Property";
                        end;
                    end;
                }
                field(PropertyType7; PropertyType)
                {
                    ApplicationArea = All;
                    Caption = 'Property Type';
                    Editable = false;
                }
                field(PropertyNo7; PropertyNo)
                {
                    ApplicationArea = All;
                    Caption = 'Property No';

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        PropertyNoLookup;
                    end;

                    trigger OnValidate()
                    begin
                        PropertyNoValidate;
                    end;
                }
                field(PropertyLineNo7; PropertyLineNo)
                {
                    ApplicationArea = All;
                    Caption = 'Property LineNo';

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        PropertyLineNoLookup;
                    end;

                    trigger OnValidate()
                    begin
                        PropertyLineNoValidate;
                    end;
                }
                field(PropertyDescription7; PropertyDescription)
                {
                    ApplicationArea = All;
                    Caption = 'Property Description';

                    trigger OnDrillDown()
                    begin
                        //NOT ACTIVE BY TEMPRAS
                    end;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        //NOT ACTIVE BY TEMPRAS
                    end;
                }
                field(DimensionFromDate7; DimensionFromDate)
                {
                    ApplicationArea = All;
                    Caption = 'Dimension From Date';

                    trigger OnValidate()
                    begin
                        if (Rec.DimensionFromDate <> 0D) and (Rec.DimensionToDate <> 0D) and
                           (Rec.DimensionFromDate > Rec.DimensionToDate) then begin
                            Error(TgError998);
                        end;
                    end;
                }
                field(DimensionToDate7; DimensionToDate)
                {
                    ApplicationArea = All;
                    Caption = 'Dimension To Date';

                    trigger OnValidate()
                    begin
                        if (Rec.DimensionFromDate <> 0D) and (Rec.DimensionToDate <> 0D) and
                           (Rec.DimensionFromDate > Rec.DimensionToDate) then begin
                            Error(TgError998);
                        end;
                    end;
                }
                field(DimensionCode7; DimensionCode)
                {
                    ApplicationArea = All;
                    Caption = 'Dimension Code';

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        GrDimCode.Reset;
                        Clear(GfDimCodeList);
                        GfDimCodeList.SetTableView(GrDimCode);
                        GfDimCodeList.LookupMode(true);
                        if GfDimCodeList.RunModal = ACTION::LookupOK then begin
                            GfDimCodeList.GetRecord(GrDimCode);
                            Rec.DimensionCode := GrDimCode."No.";
                            Rec.DimensionValue := '';
                            Rec.CalcFields(Rec.DimensionValueDescription);
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        if Rec.DimensionCode <> xRec.DimensionCode then begin
                            Rec.DimensionValue := '';
                            Rec.CalcFields(Rec.DimensionValueDescription);
                        end;
                    end;
                }
                field(DimensionValue7; DimensionValue)
                {
                    ApplicationArea = All;
                    Caption = 'Dimension Value';

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        GrDimValue.Reset;
                        if Rec.DimensionCode <> '' then begin
                            GrDimValue.SetRange(GrDimValue.DimensionCode, Rec.DimensionCode);
                        end;
                        if not GrSetupTM.LookupInclDimensionBlocked then begin
                            GrDimValue.SetRange(GrDimValue.DimensionBlocked, false);
                        end;
                        Clear(GfDimValueList);
                        GfDimValueList.SetTableView(GrDimValue);
                        GfDimValueList.LookupMode(true);
                        if GfDimValueList.RunModal = ACTION::LookupOK then begin
                            GfDimValueList.GetRecord(GrDimValue);
                            Rec.DimensionCode := GrDimValue.DimensionCode;
                            Rec.DimensionValue := GrDimValue.DimensionValue;
                            Rec.CalcFields(Rec.DimensionValueDescription);
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        Rec.CalcFields(Rec.DimensionValueDescription);
                    end;
                }
                field(DimensionValueDescription7; DimensionValueDescription)
                {
                    ApplicationArea = All;
                    Caption = 'Dimension Value Description';

                    trigger OnDrillDown()
                    begin
                        //NOT ACTIVE BY TEMPRAS
                    end;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        //NOT ACTIVE BY TEMPRAS
                    end;
                }
                field(ClassPropertyNo7; ClassPropertyNo)
                {
                    ApplicationArea = All;
                    Caption = 'Class Property No';

                    trigger OnDrillDown()
                    begin
                        //NOT ACTIVE BY TEMPRAS
                    end;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        //NOT ACTIVE BY TEMPRAS
                    end;
                }
                field(ClassPropertyLineNo7; ClassPropertyLineNo)
                {
                    ApplicationArea = All;
                    Caption = 'Class Property LineNo';

                    trigger OnDrillDown()
                    begin
                        //NOT ACTIVE BY TEMPRAS
                    end;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        //NOT ACTIVE BY TEMPRAS
                    end;
                }
                field(ClassPropertyDescr7; ClassPropertyDescr)
                {
                    ApplicationArea = All;
                    Caption = 'Class Property Descr';

                    trigger OnDrillDown()
                    begin
                        //NOT ACTIVE BY TEMPRAS
                    end;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        //NOT ACTIVE BY TEMPRAS
                    end;
                }
                field(Budget; Budget)
                {
                    ApplicationArea = All;
                    Caption = 'Budget';
                }
                field(CompensationSalaryYearly; CompensationSalaryYearly)
                {
                    ApplicationArea = All;
                    Caption = 'CompensationSalaryYearly';
                }
                field(CompensationTotalSalaryMonthly; CompensationTotalSalaryMonthly)
                {
                    ApplicationArea = All;
                    Caption = 'CompensationTotalSalaryMonthly';
                }
                field(CompensationBonus; CompensationBonus)
                {
                    ApplicationArea = All;
                    Caption = 'CompensationBonus';
                }
                field(CompensationIncentives; CompensationIncentives)
                {
                    ApplicationArea = All;
                    Caption = 'CompensationIncentives';
                }
                field(CompensationHourlyWage; CompensationHourlyWage)
                {
                    ApplicationArea = All;
                    Caption = 'CompensationHourlyWage';
                }
                field(CompensationBaseSalaryMonthly; CompensationBaseSalaryMonthly)
                {
                    ApplicationArea = All;
                    Caption = 'CompensationBaseSalaryMonthly';
                }
                field(Comment7; Comment)
                {
                    ApplicationArea = All;
                    Caption = 'Comment';
                }
                field(DateOfEntry7; DateOfEntry)
                {
                    ApplicationArea = All;
                    Caption = 'Date Of Entry';
                }
            }
            group(Parameter)
            {
                Caption = 'Parameter';
                field(RecordDateModify; RecordDateModify)
                {
                    ApplicationArea = All;
                    Caption = 'Record Date Modify';
                }
                field(RecordTimeModify; RecordTimeModify)
                {
                    ApplicationArea = All;
                    Caption = 'Record Time Modify';
                }
                field(RecordUserNoModify; RecordUserNoModify)
                {
                    ApplicationArea = All;
                    Caption = 'Record UserNo Modify';
                }
            }
            part(EmployeeToDoSub; "EmployeeToDoSub/TM")
            {
                ApplicationArea = All;
                SubPageLink = "Employee No." = FIELD ("Employee No."),
                              PropertyType = FIELD (PropertyType);
                Visible = GbEmployeeToDo;
            }
            usercontrol("<GtDropZone>"; "TempVision.TMDropZoneAddIn")
            {
                ApplicationArea = All;
                Visible = GbDropZone;
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("<Action41>")
            {
                Caption = '&Attachment';
                action("<Action46>")
                {
                    ApplicationArea = All;
                    Caption = 'Import';
                    Ellipsis = true;
                    Enabled = GbPermissionEnabled;
                    Image = Import;
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        LoSource: Option EmplControl,EmplControlAdditive,SpecialProp,Application,Property;
                        LoRecPointer: Option EmplControl,EmplControlAdditive;
                    begin
                        LoSource := LoSource::SpecialProp;
                        LoRecPointer := LoRecPointer::EmplControl;
                        GuApplServices.FillBlobImport(LoSource, LoRecPointer, Rec, GrEmplControlAdditive, GrEmplAppl, GrProperty, GoRelatedInformation);
                        CurrPage.Update;
                    end;
                }
                action("<Action47>")
                {
                    ApplicationArea = All;
                    Caption = 'Export';
                    Ellipsis = true;
                    Enabled = GbPermissionEnabled;
                    Image = Export;
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        LtTempFileName: Text[260];
                    begin
                        //Export BLOB to file via dialog
                        Clear(GrBLOBRef);
                        if GrProperty.Get(Rec.PropertyNo, Rec.PropertyLineNo) then begin
                            GrProperty.CalcFields(GrProperty.AttachmentTemplateBLOB);
                            if (GrProperty.AttachmentTemplateFilename <> '') and (GrProperty.AttachmentTemplateBLOB.HasValue) then begin
                                LtTempFileName := GrProperty.AttachmentTemplateFilename;
                                GrBLOBRef.Blob := GrProperty.AttachmentTemplateBLOB;
                                LtTempFileName := Gu3TAutoMgt.BLOBExport(GrBLOBRef, LtTempFileName, true);
                            end else begin
                                Error(TgError051);
                            end;
                        end;
                    end;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        CurrPage.EmployeeToDoSub.PAGE.Def(Rec.DimensionFromDate, Rec.DimensionToDate,
          GoRelatedInformation, Rec.PropertyNo, Rec.PropertyLineNo);
    end;

    trigger OnDeleteRecord(): Boolean
    var
        LbExit: Boolean;
    begin
        if GoPermissionType = GoPermissionType::read then begin
            Error(TgError999);
        end;

        LbExit := false;
        if UpperCase(UserId) <> '' then begin
            GrUserLineTM.Reset;
            GrUserLineTM.SetRange(GrUserLineTM."User No.", UpperCase(UserId));
            if GrUserLineTM.Find('-') then begin
                if GrUserLineTM.EmplBudgetCompensation <> GrUserLineTM.EmplBudgetCompensation::"read/write" then begin
                    LbExit := true;
                end;
            end;
        end;
        if LbExit then begin
            Error(TgError997);
        end;
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    var
        LoRelatedInformation: Option " ",Job,Position,"Function",Title,Profession,Denomination,"Special Skill/Project","Equipment/Payment in Kind","Individual Perspective",Education,Qualification,Certificate,Activity,Institute,Contract,"Status History",Attachment,Template,"Assessment Level",Task,Location,Language,"Professional Experience","Working Program",Favourites,Membership,Award,"General Info Type","Budget/Compensation",Reason,Interview,"General Info",Dimension,"Employee Relation Matrix","Competence-Group","Goal-Group","Potential-Group","Property-Group",All,"Job Matrix";
        LbExit: Boolean;
    begin
        LbExit := false;
        if UpperCase(UserId) <> '' then begin
            GrUserLineTM.Reset;
            GrUserLineTM.SetRange(GrUserLineTM."User No.", UpperCase(UserId));
            if GrUserLineTM.Find('-') then begin
                if GrUserLineTM.EmplBudgetCompensation <> GrUserLineTM.EmplBudgetCompensation::"read/write" then begin
                    LbExit := true;
                end;
            end;
        end;
        if LbExit then begin
            Error(TgError997);
        end;
    end;

    trigger OnModifyRecord(): Boolean
    var
        LoRelatedInformation: Option " ",Job,Position,"Function",Title,Profession,Denomination,"Special Skill/Project","Equipment/Payment in Kind","Individual Perspective",Education,Qualification,Certificate,Activity,Institute,Contract,"Status History",Attachment,Template,"Assessment Level",Task,Location,Language,"Professional Experience","Working Program",Favourites,Membership,Award,"General Info Type","Budget/Compensation",Reason,Interview,"General Info",Dimension,"Employee Relation Matrix","Competence-Group","Goal-Group","Potential-Group","Property-Group",All,"Job Matrix";
        LbExit: Boolean;
    begin
        if GoPermissionType = GoPermissionType::read then begin
            Error(TgError999);
        end;

        LbExit := false;
        if UpperCase(UserId) <> '' then begin
            GrUserLineTM.Reset;
            GrUserLineTM.SetRange(GrUserLineTM."User No.", UpperCase(UserId));
            if GrUserLineTM.Find('-') then begin
                if GrUserLineTM.EmplBudgetCompensation <> GrUserLineTM.EmplBudgetCompensation::"read/write" then begin
                    LbExit := true;
                end;
            end;
        end;
        if LbExit then begin
            Error(TgError997);
        end;
    end;

    trigger OnOpenPage()
    var
        LbExit: Boolean;
    begin
        GuStdServices.TvUserPermissionCheckPage(CurrPage.ObjectId(false), GoPermissionType);
        if GoPermissionType = GoPermissionType::read then begin
            CurrPage.Editable(false);
            GbPermissionEnabled := false;
        end else begin
            GbPermissionEnabled := true;
        end;

        GrSetupTM.Get('1');

        LbExit := false;
        if UpperCase(UserId) <> '' then begin
            GrUserLineTM.Reset;
            GrUserLineTM.SetRange(GrUserLineTM."User No.", UpperCase(UserId));
            if GrUserLineTM.Find('-') then begin
                if GrUserLineTM.EmplBudgetCompensation = GrUserLineTM.EmplBudgetCompensation::blocked then begin
                    LbExit := true;
                end;
            end;
        end;
        if LbExit then begin
            Error(TgError997);
        end;

        if GcEmplNo <> '' then begin
            if GrEmployee.Get(GcEmplNo) then begin
            end;
        end;

        GoRelatedInformation := GoRelatedInformation::"Budget/Compensation";
        GbEmployeeToDo := true;
        GbDropZone := true;

        Rec.Reset;
        Rec.FilterGroup(4);
        Rec.SetRange(Rec."Employee No.", GcEmplNo);
        Rec.SetRange(Rec."Line No.", GiLineNo);
        Rec.FilterGroup(0);

        if GrSetupTM.EmployeeToDoInactive then begin
            GbEmployeeToDo := false;
        end;
        if GrSetupTM.DropZoneInactive then begin
            GbDropZone := false;
        end;
    end;

    var
        GfEmployeeList1TM: Page "EmployeeList1/TM";
        GfDimCodeList: Page "DimensionCodeList/TM";
        GfDimValueList: Page "DimensionValueList/TM";
        GfCGPGroupList: Page "CompGoalPotGroupList/TM";
        GfProperty: Page "PropertyListEdit/TM";
        GfPropertyList: Page "PropertyList/TM";
        GfPropGroupList: Page "PropertyGroupList/TM";
        GuStdServices: Codeunit "StandardServices/T";
        GuApplServices: Codeunit "ApplicationServices/TM";
        Gu3TAutoMgt: Codeunit "File Management";
        GrBLOBRef: Record TempBlob;
        GrEmployee: Record "Employee/T";
        GrEmployee1: Record "Employee/T";
        GrSetupTM: Record "TempVisionSetup/TM";
        GrUserLineTM: Record "UserLine/TM";
        GrDimCode: Record "DimensionCode/TM";
        GrDimValue: Record "DimensionValue/TM";
        GrCGPGroup: Record "CompGoalPotGroup/TM";
        GrCGPGroupLine: Record "CompGoalPotGroupLine/TM";
        GrProperty: Record "Property/TM";
        GrProperty1: Record "Property/TM";
        GrPropGroup: Record "PropertyGroup/TM";
        GrEmplControl: Record "EmployeeControl/TM";
        GrEmplControl1: Record "EmployeeControl/TM";
        GrEmplControlAdditive: Record "EmployeeControlAdditive/TM";
        GrEmplAppl: Record "EmployeeApplication/TM";
        GrEmplApplLine: Record "EmployeeApplicationLine/TM";
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;
        GoRelatedInformation: Option " ",Job,Position,"Function",Title,Profession,Denomination,"Special Skill/Project","Equipment/Payment in Kind","Individual Perspective",Education,Qualification,Certificate,Activity,Institute,Contract,"Status History",Attachment,Template,"Assessment Level",Task,Location,Language,"Professional Experience","Working Program",Favourites,Membership,Award,"General Info Type","Budget/Compensation",Reason,Interview,"General Info",Dimension,"Employee Relation Matrix","Competence-Group","Goal-Group","Potential-Group","Property-Group",All,"Job Matrix";
        GoRelatedInformation1: Option " ",Job,Position,"Function",Title,Profession,Denomination,"Special Skill/Project","Equipment/Payment in Kind","Individual Perspective",Education,Qualification,Certificate,Activity,Institute,Contract,"Status History",Attachment,Template,"Assessment Level",Task,Location,Language,"Professional Experience","Working Program",Favourites,Membership,Award,"General Info Type","Budget/Compensation",Reason,Interview,"General Info",Dimension,"Employee Relation Matrix","Competence-Group","Goal-Group","Potential-Group","Property-Group",All,"Job Matrix";
        GoRelatedInformation2: Option " ",Job,Position,"Function",Title,Profession,Denomination,"Special Skill/Project","Equipment/Payment in Kind","Individual Perspective",Education,Qualification,Certificate,Activity,Institute,Contract,"Status History",Attachment,Template,"Assessment Level",Task,Location,Language,"Professional Experience","Working Program",Favourites,Membership,Award,"General Info Type","Budget/Compensation",Reason,Interview,"General Info",Dimension,"Employee Relation Matrix","Competence-Group","Goal-Group","Potential-Group","Property-Group",All,"Job Matrix";
        GcEmplNo: Code[20];
        GiLineNo: Integer;
        TgText001: Label 'Job';
        TgText002: Label 'Position';
        TgText003: Label 'Function';
        TgText004: Label 'Title';
        TgText005: Label 'Profession';
        TgText006: Label 'Special Skill/Project';
        TgText007: Label 'Equipment/Payment in Kind';
        TgText008: Label 'Individual Perspective';
        TgText009: Label 'Education';
        TgText010: Label 'Qualification';
        TgText011: Label 'Certificate';
        TgText012: Label 'Activity';
        TgText013: Label 'Attachment';
        TgText014: Label 'Template';
        TgText015: Label 'Task';
        TgText016: Label 'Language';
        TgText017: Label 'Professional Experience';
        TgText018: Label 'Working Program';
        TgText019: Label 'Favourites';
        TgText020: Label 'Membership';
        TgText021: Label 'Award';
        TgText022: Label 'Budget/Compensation';
        TgText023: Label 'Reason';
        TgText024: Label 'Interview';
        TgText025: Label 'General Info';
        TgText026: Label 'Dimension';
        TgText027: Label 'Employee Relation Matrix';
        TgText030: Label 'Competence-Group';
        TgText031: Label 'Goal-Group';
        TgText032: Label 'Potential-Group';
        TgText048: Label 'Personal Signature assigned successfully';
        TgText051: Label 'Delete record?';
        TgText054: Label 'Should this document be attached to the Employee?';
        TgText055: Label 'TEMP';
        TgText065: Label 'Do you want to assign the Attachment %1 to Property %2 Number %3 Line-No. %4 Description %5?';
        TgText066: Label 'Do you want to assign the Attachment %1 to the Competence/Goal/Potential/Property-Group Type %2 Number %3 Description %4?';
        TgText099: Label 'You have to select a record';
        TgText100: Label 'The job already has been assigned to Employee No. %1 %2 - do you want to assign it a second time?';
        TgText101: Label 'Do you want to transfer the data of the job description to the employee? Existing data (jobs, positions, functions) will be deleted.';
        TgText102: Label 'Do you want to transfer the data of the job matrix to the employee?';
        TgText103: Label 'Done';
        TgText106: Label 'JO';
        TgText107: Label 'PO';
        TgText108: Label 'FU';
        TgText109: Label 'TI';
        TgText110: Label 'PR';
        TgText111: Label 'DE';
        TgText112: Label 'SP';
        TgText113: Label 'EP';
        TgText114: Label 'IP';
        TgText115: Label 'ED';
        TgText116: Label 'QU';
        TgText117: Label 'CE';
        TgText118: Label 'AC';
        TgText119: Label 'IN';
        TgText120: Label 'CO';
        TgText121: Label 'SH';
        TgText122: Label 'AT';
        TgText123: Label 'TE';
        TgText124: Label 'AL';
        TgText125: Label 'TA';
        TgText126: Label 'LO';
        TgText127: Label 'LA';
        TgText128: Label 'PE';
        TgText129: Label 'WP';
        TgText130: Label 'FA';
        TgText131: Label 'ME';
        TgText132: Label 'AW';
        TgText133: Label 'IT';
        TgText134: Label 'BC';
        TgText135: Label 'RE';
        TgText136: Label 'IV';
        TgText137: Label 'GI';
        TgError001: Label 'To assign a Personal Signature is only allowed when accessing via Soft-Terminal';
        TgError002: Label 'Insert not allowed for Employee-File Access';
        TgError003: Label 'Modify not allowed for Employee-File Access';
        TgError004: Label 'Delete not allowed for Employee-File Access';
        TgError005: Label 'Reading Employee-Table not successfully';
        TgError006: Label 'You are not allowed to assign a personal signature';
        TgError007: Label 'To assign a Personal Signature is not necessary';
        TgError008: Label 'DropZone/Import only possible for Properties and Competence/Goal/Potential-Groups';
        TgError009: Label 'DropZone/Import for Properties only possible with valid Property-No. and Line-No.';
        TgError010: Label 'DropZone/Import for Competence/Goal/Potential-Groups only possible with valid Type and Number';
        TgError050: Label 'Template could not be loaded!';
        TgError051: Label 'Record contains no exportable file!';
        TgError105: Label 'Selection invalid';
        TgError997: Label 'Modifying this property not allowed for this user';
        TgError998: Label 'Date invalid';
        [InDataSet]
        GbEmployeeToDo: Boolean;
        GtDropZone: Text[1024];
        [InDataSet]
        GbDropZone: Boolean;
        TgError999: Label 'Modifying not allowed for this user';

    [Scope('Internal')]
    procedure Def(PcEmplNo: Code[20]; PiLineNo: Integer)
    begin
        GcEmplNo := PcEmplNo;
        GiLineNo := PiLineNo;
    end;

    [Scope('Internal')]
    procedure PropertyNoValidate()
    begin
        //PropertyNoValidate

        if (Rec.PropertyNo <> '') and (Rec.PropertyLineNo <> 0) then begin
            if not PropertyValidateLookup then begin
                Rec.PropertyNo := '';
                Rec.PropertyLineNo := 0;
                Rec.CalcFields(Rec.PropertyDescription);
            end;
        end;
    end;

    [Scope('Internal')]
    procedure PropertyNoLookup()
    begin
        //PropertyNoLookup

        GrProperty.Reset;
        GrProperty.SetRange(GrProperty.PropertyType, GoRelatedInformation);
        Clear(GfProperty);
        GfProperty.Def(false, GoRelatedInformation, Rec.PropertyNo, '');
        GfProperty.SetTableView(GrProperty);
        GfProperty.LookupMode(true);
        if GfProperty.RunModal = ACTION::LookupOK then begin
            GfProperty.GetRecord(GrProperty);
            Rec.PropertyNo := GrProperty."No.";
            Rec.PropertyLineNo := GrProperty."Line No.";
            Rec.CalcFields(Rec.PropertyDescription);
            if not PropertyValidateLookup then begin
                Rec.PropertyNo := '';
                Rec.PropertyLineNo := 0;
                Rec.CalcFields(Rec.PropertyDescription);
            end;
        end;
    end;

    [Scope('Internal')]
    procedure PropertyLineNoValidate()
    begin
        //PropertyLineNoValidate

        if (Rec.PropertyNo <> '') and (Rec.PropertyLineNo <> 0) then begin
            if not PropertyValidateLookup then begin
                Rec.PropertyNo := '';
                Rec.PropertyLineNo := 0;
            end;
        end;
        Rec.CalcFields(Rec.PropertyDescription);
    end;

    [Scope('Internal')]
    procedure PropertyLineNoLookup()
    begin
        //PropertyLineNoLookup

        GrProperty.Reset;
        GrProperty.SetRange(GrProperty.PropertyType, GoRelatedInformation);
        if Rec.PropertyNo <> '' then begin
            GrProperty.SetRange(GrProperty."No.", Rec.PropertyNo);
        end;
        Clear(GfProperty);
        GfProperty.Def(false, GoRelatedInformation, Rec.PropertyNo, '');
        GfProperty.SetTableView(GrProperty);
        GfProperty.LookupMode(true);
        if GfProperty.RunModal = ACTION::LookupOK then begin
            GfProperty.GetRecord(GrProperty);
            Rec.PropertyNo := GrProperty."No.";
            Rec.PropertyLineNo := GrProperty."Line No.";
            Rec.CalcFields(Rec.PropertyDescription);
            if not PropertyValidateLookup then begin
                Rec.PropertyNo := '';
                Rec.PropertyLineNo := 0;
                Rec.CalcFields(Rec.PropertyDescription);
            end;
        end;
    end;

    [Scope('Internal')]
    procedure PropertyValidateLookup(): Boolean
    begin
        //PropertyValidateLookup

        exit(true);
    end;

    [Scope('Internal')]
    procedure GenerateNewCode() RcKey: Code[20]
    var
        LcCode: Code[20];
        LiCode: Integer;
        LiCodeMax: Integer;
        LcKey: Code[20];
        LcProperty: Code[2];
    begin
        LcProperty := '';
        LcProperty := TgText113;

        LcCode := '';
        LiCode := 0;
        LiCodeMax := 0;
        LcKey := '';
        GrProperty1.Reset;
        GrProperty1.SetRange(GrProperty1.PropertyType, GrProperty1.PropertyType::Attachment);
        if GrProperty1.Find('-') then begin
            repeat
                if StrLen(GrProperty1."No.") = 8 then begin
                    if PadStr(GrProperty1."No.", 2) = LcProperty then begin
                        LcCode := CopyStr(GrProperty1."No.", 3, 6);
                        LiCode := GuStdServices.TvCodeNumeric(LcCode);
                        if LiCode > LiCodeMax then begin
                            LiCodeMax := LiCode;
                        end;
                    end;
                end;
            until GrProperty1.Next = 0;
        end;
        LiCode := LiCodeMax + 1;
        LcCode := Format(LiCode);

        if StrLen(LcCode) <= 6 then begin
            if LcCode <> '' then begin
                if StrLen(LcCode) < 6 then begin
                    while StrLen(LcCode) < 6 do begin
                        LcCode := '0' + LcCode;
                    end;
                end;
                LcKey := LcProperty + LcCode;
            end else begin
                LcKey := LcProperty + '000001';
            end;
        end;

        if LcKey <> '' then begin
            RcKey := LcKey;
            exit(RcKey);
        end;
    end;

    [Scope('Internal')]
    procedure CreateReason(PcCode: Code[20]; PiLine: Integer)
    var
        LiLineNumber: Integer;
    begin
        GrEmplControl.Reset;
        GrEmplControl.SetRange(GrEmplControl."Employee No.", Rec."Employee No.");
        GrEmplControl.SetRange(GrEmplControl.ProcessingType, GrEmplControl.ProcessingType::"Employee Property");
        GrEmplControl.SetRange(GrEmplControl.DimensionFromDate, Rec.DimensionFromDate);
        GrEmplControl.SetRange(GrEmplControl.DimensionToDate, Rec.DimensionToDate);
        GrEmplControl.SetRange(GrEmplControl.PropertyType, GrEmplControl.PropertyType::Reason);
        GrEmplControl.SetRange(GrEmplControl.PropertyNo, PcCode);
        GrEmplControl.SetRange(GrEmplControl.PropertyLineNo, PiLine);
        if not GrEmplControl.Find('-') then begin
            LiLineNumber := 1;
            GrEmplControl.Reset;
            GrEmplControl.SetRange(GrEmplControl."Employee No.", Rec."Employee No.");
            if GrEmplControl.FindLast then begin
                LiLineNumber := GrEmplControl."Line No." + 1;
            end;
            GrEmplControl.Reset;
            GrEmplControl.Init;
            GrEmplControl."Employee No." := Rec."Employee No.";
            GrEmplControl."Line No." := LiLineNumber;
            GrEmplControl.Insert;
            GrEmplControl.ProcessingType := GrEmplControl.ProcessingType::"Employee Property";
            GrEmplControl.DimensionFromDate := Rec.DimensionFromDate;
            GrEmplControl.DimensionToDate := Rec.DimensionToDate;
            GrEmplControl.PropertyType := GrEmplControl.PropertyType::Reason;
            GrEmplControl.PropertyNo := PcCode;
            GrEmplControl.PropertyLineNo := PiLine;
            GrEmplControl.Modify(true);
        end;
    end;

    [Scope('Internal')]
    procedure EmployeeFileCheckChange(): Boolean
    begin
        if (Rec.ProcessingType <> xRec.ProcessingType) then begin
            exit(false);
        end;
        if (Rec.PropertyType <> xRec.PropertyType) then begin
            exit(false);
        end;
        if (Rec.PropertyNo <> xRec.PropertyNo) then begin
            exit(false);
        end;
        if (Rec.PropertyLineNo <> xRec.PropertyLineNo) then begin
            exit(false);
        end;
        if (Rec.PropertyDescription <> xRec.PropertyDescription) then begin
            exit(false);
        end;
        if (Rec.DimensionFromDate <> xRec.DimensionFromDate) then begin
            exit(false);
        end;
        if (Rec.DimensionToDate <> xRec.DimensionToDate) then begin
            exit(false);
        end;
        if (Rec.DimensionCode <> xRec.DimensionCode) then begin
            exit(false);
        end;
        if (Rec.DimensionValue <> xRec.DimensionValue) then begin
            exit(false);
        end;
        if (Rec.DimensionValueDescription <> xRec.DimensionValueDescription) then begin
            exit(false);
        end;
        if (Rec.ClassPropertyNo <> xRec.ClassPropertyNo) then begin
            exit(false);
        end;
        if (Rec.ClassPropertyLineNo <> xRec.ClassPropertyLineNo) then begin
            exit(false);
        end;
        if (Rec.DimensionRefEmployeeTable <> xRec.DimensionRefEmployeeTable) then begin
            exit(false);
        end;
        if (Rec.OutputOfficialDocuments <> xRec.OutputOfficialDocuments) then begin
            exit(false);
        end;
        if (Rec.JobStatusType <> xRec.JobStatusType) then begin
            exit(false);
        end;
        if (Rec.JobDescrJobGroup <> xRec.JobDescrJobGroup) then begin
            exit(false);
        end;
        if (Rec.JobDescrRefJobGroupNo <> xRec.JobDescrRefJobGroupNo) then begin
            exit(false);
        end;
        if (Rec.JobDescrRefJobGroupLineNo <> xRec.JobDescrRefJobGroupLineNo) then begin
            exit(false);
        end;
        if (Rec.JobPositionNo <> xRec.JobPositionNo) then begin
            exit(false);
        end;
        if (Rec.JobPositionLineNo <> xRec.JobPositionLineNo) then begin
            exit(false);
        end;
        if (Rec.JobFunctionNo <> xRec.JobFunctionNo) then begin
            exit(false);
        end;
        if (Rec.JobFunctionLineNo <> xRec.JobFunctionLineNo) then begin
            exit(false);
        end;
        if (Rec.JobFormerEmployer <> xRec.JobFormerEmployer) then begin
            exit(false);
        end;
        if (Rec.JobFormEmplCompanyName <> xRec.JobFormEmplCompanyName) then begin
            exit(false);
        end;
        if (Rec.JobFormEmplEnterprDescr <> xRec.JobFormEmplEnterprDescr) then begin
            exit(false);
        end;
        if (Rec.JobProposedByEmplNo <> xRec.JobProposedByEmplNo) then begin
            exit(false);
        end;
        if (Rec.JobProposedQualiLevelPercent <> xRec.JobProposedQualiLevelPercent) then begin
            exit(false);
        end;
        if (Rec.JobProposedDate <> xRec.JobProposedDate) then begin
            exit(false);
        end;
        if (Rec.JobPromotedByEmplNo <> xRec.JobPromotedByEmplNo) then begin
            exit(false);
        end;
        if (Rec.JobPromotedQualiLevelPercent <> xRec.JobPromotedQualiLevelPercent) then begin
            exit(false);
        end;
        if (Rec.JobPromotedDate <> xRec.JobPromotedDate) then begin
            exit(false);
        end;
        if (Rec.JobAcceptedBySupervisorEmplNo <> xRec.JobAcceptedBySupervisorEmplNo) then begin
            exit(false);
        end;
        if (Rec.JobAcceptedSVQualiLevelPercent <> xRec.JobAcceptedSVQualiLevelPercent) then begin
            exit(false);
        end;
        if (Rec.JobAcceptedSVDate <> xRec.JobAcceptedSVDate) then begin
            exit(false);
        end;
        if (Rec.JobAcceptedByJobHolderEmplNo <> xRec.JobAcceptedByJobHolderEmplNo) then begin
            exit(false);
        end;
        if (Rec.JobAcceptedJHQualiLevelPercent <> xRec.JobAcceptedJHQualiLevelPercent) then begin
            exit(false);
        end;
        if (Rec.JobAcceptedJHDate <> xRec.JobAcceptedJHDate) then begin
            exit(false);
        end;
        if (Rec.DimensionRefEmployeeTable <> xRec.DimensionRefEmployeeTable) then begin
            exit(false);
        end;
        if (Rec.PositionLeading <> xRec.PositionLeading) then begin
            exit(false);
        end;
        if (Rec.PositionFormerEmployer <> xRec.PositionFormerEmployer) then begin
            exit(false);
        end;
        if (Rec.OutputOfficialDocuments <> xRec.OutputOfficialDocuments) then begin
            exit(false);
        end;
        if (Rec.DimensionRefEmployeeTable <> xRec.DimensionRefEmployeeTable) then begin
            exit(false);
        end;
        if (Rec.FunctionFormerEmployer <> xRec.FunctionFormerEmployer) then begin
            exit(false);
        end;
        if (Rec.OutputOfficialDocuments <> xRec.OutputOfficialDocuments) then begin
            exit(false);
        end;
        if (Rec.DimensionRefEmployeeTable <> xRec.DimensionRefEmployeeTable) then begin
            exit(false);
        end;
        if (Rec.OutputOfficialDocuments <> xRec.OutputOfficialDocuments) then begin
            exit(false);
        end;
        if (Rec.EquipPayManufacturer <> xRec.EquipPayManufacturer) then begin
            exit(false);
        end;
        if (Rec.EquipPayModel <> xRec.EquipPayModel) then begin
            exit(false);
        end;
        if (Rec.EquipPaySerialNo <> xRec.EquipPaySerialNo) then begin
            exit(false);
        end;
        if (Rec.EquipPayLicenseNo <> xRec.EquipPayLicenseNo) then begin
            exit(false);
        end;
        if (Rec.EquipPayInventoryNo <> xRec.EquipPayInventoryNo) then begin
            exit(false);
        end;
        if (Rec.EquipPayPINCode <> xRec.EquipPayPINCode) then begin
            exit(false);
        end;
        if (Rec.EquipPayPUKCode <> xRec.EquipPayPUKCode) then begin
            exit(false);
        end;
        if (Rec.EquipPayPINCode2 <> xRec.EquipPayPINCode2) then begin
            exit(false);
        end;
        if (Rec.EquipPayPUKCode2 <> xRec.EquipPayPUKCode2) then begin
            exit(false);
        end;
        if (Rec.EquipPayFixedAssetNo <> xRec.EquipPayFixedAssetNo) then begin
            exit(false);
        end;
        if (Rec.EquipPayStatusNo <> xRec.EquipPayStatusNo) then begin
            exit(false);
        end;
        if (Rec.EquipPayStatusLineNo <> xRec.EquipPayStatusLineNo) then begin
            exit(false);
        end;
        if (Rec.EquipPayExclusiveAssignment <> xRec.EquipPayExclusiveAssignment) then begin
            exit(false);
        end;
        if (Rec.EquipPayLocationNo <> xRec.EquipPayLocationNo) then begin
            exit(false);
        end;
        if (Rec.EquipPayLocationLineNo <> xRec.EquipPayLocationLineNo) then begin
            exit(false);
        end;
        if (Rec.EquipPayPurchaseDate <> xRec.EquipPayPurchaseDate) then begin
            exit(false);
        end;
        if (Rec.EquipPayWarrantyExpiryDate <> xRec.EquipPayWarrantyExpiryDate) then begin
            exit(false);
        end;
        if (Rec.EquipPayVendorNo <> xRec.EquipPayVendorNo) then begin
            exit(false);
        end;
        if (Rec.EquipPayParkingArea <> xRec.EquipPayParkingArea) then begin
            exit(false);
        end;
        if (Rec.EquipPayIdentKey <> xRec.EquipPayIdentKey) then begin
            exit(false);
        end;
        if (Rec.EquipPayEmplNoHandingOut <> xRec.EquipPayEmplNoHandingOut) then begin
            exit(false);
        end;
        if (Rec.EquipPayDateOfHandingOut <> xRec.EquipPayDateOfHandingOut) then begin
            exit(false);
        end;
        if (Rec.EquipPayEmplNoApprove <> xRec.EquipPayEmplNoApprove) then begin
            exit(false);
        end;
        if (Rec.EquipPayDateOfApprove <> xRec.EquipPayDateOfApprove) then begin
            exit(false);
        end;
        if (Rec.EquipPayEmplNoTakeBack <> xRec.EquipPayEmplNoTakeBack) then begin
            exit(false);
        end;
        if (Rec.EquipPayDateOfTakeBack <> xRec.EquipPayDateOfTakeBack) then begin
            exit(false);
        end;
        if (Rec.EducationInstituteNo <> xRec.EducationInstituteNo) then begin
            exit(false);
        end;
        if (Rec.EducationInstituteLineNo <> xRec.EducationInstituteLineNo) then begin
            exit(false);
        end;
        if (Rec.EducationMajorSubjectNo <> xRec.EducationMajorSubjectNo) then begin
            exit(false);
        end;
        if (Rec.EducationMajorSubjectLineNo <> xRec.EducationMajorSubjectLineNo) then begin
            exit(false);
        end;
        if (Rec.EducationCertificateNo <> xRec.EducationCertificateNo) then begin
            exit(false);
        end;
        if (Rec.EducationCertificateLineNo <> xRec.EducationCertificateLineNo) then begin
            exit(false);
        end;
        if (Rec.CertificateInstituteNo <> xRec.CertificateInstituteNo) then begin
            exit(false);
        end;
        if (Rec.CertificateInstituteLineNo <> xRec.CertificateInstituteLineNo) then begin
            exit(false);
        end;
        if (Rec.CertificateMajorSubjectNo <> xRec.CertificateMajorSubjectNo) then begin
            exit(false);
        end;
        if (Rec.CertificateMajorSubjectLineNo <> xRec.CertificateMajorSubjectLineNo) then begin
            exit(false);
        end;
        if (Rec.DimensionRefEmployeeTable <> xRec.DimensionRefEmployeeTable) then begin
            exit(false);
        end;
        if (Rec.ContractWorkTimeFactorPercent <> xRec.ContractWorkTimeFactorPercent) then begin
            exit(false);
        end;
        if (Rec.ContractType <> xRec.ContractType) then begin
            exit(false);
        end;
        if (Rec.LanguageSkill <> xRec.LanguageSkill) then begin
            exit(false);
        end;
        if (Rec.ProfExpInternalExternal <> xRec.ProfExpInternalExternal) then begin
            exit(false);
        end;
        if (Rec.ProfExpTitleNo <> xRec.ProfExpTitleNo) then begin
            exit(false);
        end;
        if (Rec.ProfExpTitleLineNo <> xRec.ProfExpTitleLineNo) then begin
            exit(false);
        end;
        if (Rec.ProfExpJobNo <> xRec.ProfExpJobNo) then begin
            exit(false);
        end;
        if (Rec.ProfExpJobLineNo <> xRec.ProfExpJobLineNo) then begin
            exit(false);
        end;
        if (Rec.ProfExpPositionNo <> xRec.ProfExpPositionNo) then begin
            exit(false);
        end;
        if (Rec.ProfExpPositionLineNo <> xRec.ProfExpPositionLineNo) then begin
            exit(false);
        end;
        if (Rec.ProfExpFunctionNo <> xRec.ProfExpFunctionNo) then begin
            exit(false);
        end;
        if (Rec.ProfExpFunctionLineNo <> xRec.ProfExpFunctionLineNo) then begin
            exit(false);
        end;
        if (Rec.ProfExpCompanyName <> xRec.ProfExpCompanyName) then begin
            exit(false);
        end;
        if (Rec.ProfExpEnterpriseDescription <> xRec.ProfExpEnterpriseDescription) then begin
            exit(false);
        end;
        if (Rec.FavouritesPropertyType <> xRec.FavouritesPropertyType) then begin
            exit(false);
        end;
        if (Rec.FavouritesGenInfoDefault <> xRec.FavouritesGenInfoDefault) then begin
            exit(false);
        end;
        if (Rec.FavouritesGenInfoTypeNo <> xRec.FavouritesGenInfoTypeNo) then begin
            exit(false);
        end;
        if (Rec.FavouritesGenInfoTypeLineNo <> xRec.FavouritesGenInfoTypeLineNo) then begin
            exit(false);
        end;
        if (Rec.DimensionRefEmployeeTableOpt <> xRec.DimensionRefEmployeeTableOpt) then begin
            exit(false);
        end;
        if (Rec.DimensionRefEmployeeTable <> xRec.DimensionRefEmployeeTable) then begin
            exit(false);
        end;
        if (Rec.JobDescrJobGroup <> xRec.JobDescrJobGroup) then begin
            exit(false);
        end;
        if (Rec.FavouritesGenInfoDefault <> xRec.FavouritesGenInfoDefault) then begin
            exit(false);
        end;
        if (Rec.ContractWorkTimeFactorPercent <> xRec.ContractWorkTimeFactorPercent) then begin
            exit(false);
        end;
        if (Rec.StatusHistEmploymentDate <> xRec.StatusHistEmploymentDate) then begin
            exit(false);
        end;
        if (Rec.StatusHistLeavingDate <> xRec.StatusHistLeavingDate) then begin
            exit(false);
        end;
        if (Rec.StatusHistSeniorityDate <> xRec.StatusHistSeniorityDate) then begin
            exit(false);
        end;
        if (Rec.StatusHistEndTimeOfProbation <> xRec.StatusHistEndTimeOfProbation) then begin
            exit(false);
        end;
        if (Rec.DimensionRefEmployeeTable <> xRec.DimensionRefEmployeeTable) then begin
            exit(false);
        end;
        if (Rec.StatusHistEmployeeStatus <> xRec.StatusHistEmployeeStatus) then begin
            exit(false);
        end;
        if (Rec.StatusHistEmploymentDate <> xRec.StatusHistEmploymentDate) then begin
            exit(false);
        end;
        if (Rec.StatusHistReasonEmployNo <> xRec.StatusHistReasonEmployNo) then begin
            exit(false);
        end;
        if (Rec.StatusHistReasonEmployLineNo <> xRec.StatusHistReasonEmployLineNo) then begin
            exit(false);
        end;
        if (Rec.StatusHistLeavingDate <> xRec.StatusHistLeavingDate) then begin
            exit(false);
        end;
        if (Rec.StatusHistReasonLeaveNo <> xRec.StatusHistReasonLeaveNo) then begin
            exit(false);
        end;
        if (Rec.StatusHistReasonLeaveLineNo <> xRec.StatusHistReasonLeaveLineNo) then begin
            exit(false);
        end;
        if (Rec.StatusHistSeniorityDate <> xRec.StatusHistSeniorityDate) then begin
            exit(false);
        end;
        if (Rec.StatusHistEndTimeOfProbation <> xRec.StatusHistEndTimeOfProbation) then begin
            exit(false);
        end;
        if (Rec.MembershipType <> xRec.MembershipType) then begin
            exit(false);
        end;
        if (Rec.MembershipAssociation <> xRec.MembershipAssociation) then begin
            exit(false);
        end;
        if (Rec.MembershipTitleNo <> xRec.MembershipTitleNo) then begin
            exit(false);
        end;
        if (Rec.MembershipTitleLineNo <> xRec.MembershipTitleLineNo) then begin
            exit(false);
        end;
        if (Rec.MembershipJobNo <> xRec.MembershipJobNo) then begin
            exit(false);
        end;
        if (Rec.MembershipJobLineNo <> xRec.MembershipJobLineNo) then begin
            exit(false);
        end;
        if (Rec.MembershipPositionNo <> xRec.MembershipPositionNo) then begin
            exit(false);
        end;
        if (Rec.MembershipPositionLineNo <> xRec.MembershipPositionLineNo) then begin
            exit(false);
        end;
        if (Rec.MembershipFunctionNo <> xRec.MembershipFunctionNo) then begin
            exit(false);
        end;
        if (Rec.MembershipFunctionLineNo <> xRec.MembershipFunctionLineNo) then begin
            exit(false);
        end;
        if (Rec.AwardEmployeeNo <> xRec.AwardEmployeeNo) then begin
            exit(false);
        end;
        if (Rec.AwardEmployeeName <> xRec.AwardEmployeeName) then begin
            exit(false);
        end;
        if (Rec.AwardInstituteNo <> xRec.AwardInstituteNo) then begin
            exit(false);
        end;
        if (Rec.AwardInstituteLineNo <> xRec.AwardInstituteLineNo) then begin
            exit(false);
        end;
        if (Rec.AwardDate <> xRec.AwardDate) then begin
            exit(false);
        end;
        if (Rec.Budget <> xRec.Budget) then begin
            exit(false);
        end;
        if (Rec.CompensationBaseSalaryMonthly <> xRec.CompensationBaseSalaryMonthly) then begin
            exit(false);
        end;
        if (Rec.CompensationBonus <> xRec.CompensationBonus) then begin
            exit(false);
        end;
        if (Rec.CompensationIncentives <> xRec.CompensationIncentives) then begin
            exit(false);
        end;
        if (Rec.CompensationTotalSalaryMonthly <> xRec.CompensationTotalSalaryMonthly) then begin
            exit(false);
        end;
        if (Rec.CompensationSalaryYearly <> xRec.CompensationSalaryYearly) then begin
            exit(false);
        end;
        if (Rec.CompensationHourlyWage <> xRec.CompensationHourlyWage) then begin
            exit(false);
        end;
        if (Rec.DimensionRefEmployeeTable <> xRec.DimensionRefEmployeeTable) then begin
            exit(false);
        end;
        if (Rec.ReasonType <> xRec.ReasonType) then begin
            exit(false);
        end;
        if (Rec.DimensionRefEmployeeTable <> xRec.DimensionRefEmployeeTable) then begin
            exit(false);
        end;
        if (Rec.GeneralInfoDefault <> xRec.GeneralInfoDefault) then begin
            exit(false);
        end;
        if (Rec.GeneralInfoClassPropertyType <> xRec.GeneralInfoClassPropertyType) then begin
            exit(false);
        end;
        if (Rec.GeneralInfoTypeNo <> xRec.GeneralInfoTypeNo) then begin
            exit(false);
        end;
        if (Rec.GeneralInfoTypeLineNo <> xRec.GeneralInfoTypeLineNo) then begin
            exit(false);
        end;
        if (Rec.OutputOfficialDocuments <> xRec.OutputOfficialDocuments) then begin
            exit(false);
        end;
        if (Rec.GenInfoDisabledIssueAuthority <> xRec.GenInfoDisabledIssueAuthority) then begin
            exit(false);
        end;
        if (Rec.GenInfoDisabledCertNo <> xRec.GenInfoDisabledCertNo) then begin
            exit(false);
        end;
        if (Rec.GenInfoDisabledCertValidFrom <> xRec.GenInfoDisabledCertValidFrom) then begin
            exit(false);
        end;
        if (Rec.GenInfoDisabledCertValidTo <> xRec.GenInfoDisabledCertValidTo) then begin
            exit(false);
        end;
        if (Rec.GenInfoDisabledEqual <> xRec.GenInfoDisabledEqual) then begin
            exit(false);
        end;
        if (Rec.GenInfoDisabledPercent <> xRec.GenInfoDisabledPercent) then begin
            exit(false);
        end;
        if (Rec.GenInfoDisabledDimCode <> xRec.GenInfoDisabledDimCode) then begin
            exit(false);
        end;
        if (Rec.GenInfoDisabledDimValue <> xRec.GenInfoDisabledDimValue) then begin
            exit(false);
        end;
        if (Rec.GenInfoDisabledDimValueDescr <> xRec.GenInfoDisabledDimValueDescr) then begin
            exit(false);
        end;
        if (Rec.DimensionCode <> xRec.DimensionCode) then begin
            exit(false);
        end;
        if (Rec.DimensionValue <> xRec.DimensionValue) then begin
            exit(false);
        end;
        if (Rec.DimensionFromDate <> xRec.DimensionFromDate) then begin
            exit(false);
        end;
        if (Rec.DimensionToDate <> xRec.DimensionToDate) then begin
            exit(false);
        end;
        if (Rec.DimensionRefEmployeeTable <> xRec.DimensionRefEmployeeTable) then begin
            exit(false);
        end;
        if (Rec.DimensionRefEmployeeTableOpt <> xRec.DimensionRefEmployeeTableOpt) then begin
            exit(false);
        end;
        if (Rec.DimensionCurrentHead <> xRec.DimensionCurrentHead) then begin
            exit(false);
        end;
        if (Rec.DimensionHeadFromDate <> xRec.DimensionHeadFromDate) then begin
            exit(false);
        end;
        if (Rec.DimensionHeadToDate <> xRec.DimensionHeadToDate) then begin
            exit(false);
        end;
        if (Rec.DimensionCurrentHeadStandIn <> xRec.DimensionCurrentHeadStandIn) then begin
            exit(false);
        end;
        if (Rec.DimensionHeadStandInFromDate <> xRec.DimensionHeadStandInFromDate) then begin
            exit(false);
        end;
        if (Rec.DimensionHeadStandInToDate <> xRec.DimensionHeadStandInToDate) then begin
            exit(false);
        end;
        if (Rec.DimensionPriority <> xRec.DimensionPriority) then begin
            exit(false);
        end;
        if (Rec.DimensionMembershipPercent <> xRec.DimensionMembershipPercent) then begin
            exit(false);
        end;
        if (Rec.CompGoalPotPropType <> xRec.CompGoalPotPropType) then begin
            exit(false);
        end;
        if (Rec.DimensionFromDate <> xRec.DimensionFromDate) then begin
            exit(false);
        end;
        if (Rec.DimensionToDate <> xRec.DimensionToDate) then begin
            exit(false);
        end;
        if (Rec.CompGoalPotPropType <> xRec.CompGoalPotPropType) then begin
            exit(false);
        end;
        if (Rec.CompetenceGroupNo <> xRec.CompetenceGroupNo) then begin
            exit(false);
        end;
        if (Rec.DimensionFromDate <> xRec.DimensionFromDate) then begin
            exit(false);
        end;
        if (Rec.DimensionToDate <> xRec.DimensionToDate) then begin
            exit(false);
        end;
        if (Rec.CompGoalPotPropType <> xRec.CompGoalPotPropType) then begin
            exit(false);
        end;
        if (Rec.GoalGroupNo <> xRec.GoalGroupNo) then begin
            exit(false);
        end;
        if (Rec.DimensionFromDate <> xRec.DimensionFromDate) then begin
            exit(false);
        end;
        if (Rec.DimensionToDate <> xRec.DimensionToDate) then begin
            exit(false);
        end;
        if (Rec.CompGoalPotPropType <> xRec.CompGoalPotPropType) then begin
            exit(false);
        end;
        if (Rec.PotentialGroupNo <> xRec.PotentialGroupNo) then begin
            exit(false);
        end;
        if (Rec.DimensionFromDate <> xRec.DimensionFromDate) then begin
            exit(false);
        end;
        if (Rec.DimensionToDate <> xRec.DimensionToDate) then begin
            exit(false);
        end;
        if (Rec.CompGoalPotPropType <> xRec.CompGoalPotPropType) then begin
            exit(false);
        end;
        if (Rec.PropertyGroupNo <> xRec.PropertyGroupNo) then begin
            exit(false);
        end;
        if (Rec.DimensionFromDate <> xRec.DimensionFromDate) then begin
            exit(false);
        end;
        if (Rec.DimensionToDate <> xRec.DimensionToDate) then begin
            exit(false);
        end;
        if (Rec.DimensionRefEmployeeTable <> xRec.DimensionRefEmployeeTable) then begin
            exit(false);
        end;
        if (Rec.DimensionRefLastProcedure <> xRec.DimensionRefLastProcedure) then begin
            exit(false);
        end;
        if (Rec.DimensionRefStatusSync <> xRec.DimensionRefStatusSync) then begin
            exit(false);
        end;
        if (Rec.DimensionRefStatusActive <> xRec.DimensionRefStatusActive) then begin
            exit(false);
        end;
        if (Rec.EmployeeStructureType <> xRec.EmployeeStructureType) then begin
            exit(false);
        end;
        if (Rec.EmployeeNoRelated <> xRec.EmployeeNoRelated) then begin
            exit(false);
        end;
        if (Rec.CompGoalPotPropType <> xRec.CompGoalPotPropType) then begin
            exit(false);
        end;
        if (Rec.CompetenceGroupNo <> xRec.CompetenceGroupNo) then begin
            exit(false);
        end;
        if (Rec.GoalGroupNo <> xRec.GoalGroupNo) then begin
            exit(false);
        end;
        if (Rec.PotentialGroupNo <> xRec.PotentialGroupNo) then begin
            exit(false);
        end;
        if (Rec.PropertyGroupNo <> xRec.PropertyGroupNo) then begin
            exit(false);
        end;
        if (Rec.PersonalObjective <> xRec.PersonalObjective) then begin
            exit(false);
        end;
        if (Rec.Comment <> xRec.Comment) then begin
            exit(false);
        end;
        if (Rec.DateOfEntry <> xRec.DateOfEntry) then begin
            exit(false);
        end;

        exit(true);
    end;

    [Scope('Internal')]
    procedure ProcessAttachmentExisting()
    begin
        if Rec.AttachmentExisting = 0 then begin
            exit;
        end;
        if (Rec."Employee No." = '') or (Rec."Line No." = 0) or (Rec.PropertyType = 0) then begin
            exit;
        end;

        GoRelatedInformation1 := GoRelatedInformation1::Attachment;
        GoRelatedInformation2 := GoRelatedInformation;
        Clear(GfPropertyList);
        GfPropertyList.Def(Rec."Employee No.", Rec."Line No.", GoRelatedInformation1, GoRelatedInformation2, '', '', false);
        GfPropertyList.LookupMode(true);
        GfPropertyList.RunModal;
    end;

    [Scope('Internal')]
    procedure FileDropped(PiIndex: Integer; PtData: Text)
    var
        LoSource: Option EmplControl,EmplControlAdditive,SpecialProp,Application,Property;
        LoRecPointer: Option EmplControl,EmplControlAdditive;
    begin
        LoSource := LoSource::SpecialProp;
        LoRecPointer := LoRecPointer::EmplControl;
        GuApplServices.FillDropZone(PtData, LoSource, LoRecPointer, Rec, GrEmplControlAdditive, GrEmplAppl, GrProperty, GoRelatedInformation);
        //XXX GuApplServices.FillDropZoneJS(PtData,LoSource,LoRecPointer,Rec,GrEmplControlAdditive,GrEmplAppl,GrProperty,GoRelatedInformation);
        CurrPage.Update;
    end;
}

