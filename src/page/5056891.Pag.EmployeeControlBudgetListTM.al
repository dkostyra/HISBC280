page 5056891 "EmployeeControlBudgetList/TM"
{
    ApplicationArea = All;
    Caption = 'Employee Budget List';
    DelayedInsert = true;
    PageType = List;
    SourceTable = "EmployeeControl/TM";
    SourceTableView = SORTING ("Employee No.", "Line No.")
                      ORDER(Ascending);
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1113500637)
            {
                ShowCaption = false;
                field("Employee No."; "Employee No.")
                {
                    ApplicationArea = All;
                    Caption = 'Employee No.';
                    Editable = false;
                }
                field(Name; Name)
                {
                    ApplicationArea = All;
                    Caption = 'Name';
                    Editable = false;

                    trigger OnDrillDown()
                    begin
                        //NOT ACTIVE BY TEMPRAS
                    end;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        //NOT ACTIVE BY TEMPRAS
                    end;
                }
                field(AttachmentExisting; AttachmentExisting)
                {
                    ApplicationArea = All;
                    Caption = 'Attachment Existing';
                    Style = StrongAccent;
                    StyleExpr = TRUE;

                    trigger OnAssistEdit()
                    begin
                        if Rec.AttachmentExisting = 0 then begin
                            exit;
                        end;
                        if (Rec."Employee No." = '') or (Rec."Line No." = 0) then begin
                            exit;
                        end;

                        GoRelatedInformation1 := GoRelatedInformation1::Attachment;
                        GoRelatedInformation2 := GoRelatedInformation;
                        Clear(GfPropertyList);
                        GfPropertyList.Def(Rec."Employee No.", Rec."Line No.", GoRelatedInformation1, GoRelatedInformation2, '', '', false);
                        GfPropertyList.LookupMode(true);
                        GfPropertyList.RunModal;
                    end;
                }
                field(PropertyNo; PropertyNo)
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
                field(PropertyLineNo; PropertyLineNo)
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
                field(PropertyDescription; PropertyDescription)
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
                field(DimensionFromDate1; DimensionFromDate)
                {
                    ApplicationArea = All;
                    Caption = 'Dimension From Date';

                    trigger OnValidate()
                    var
                        LoRelatedInformation: Option " ",Job,Position,"Function",Title,Profession,Denomination,"Special Skill/Project","Equipment/Payment in Kind","Individual Perspective",Education,Qualification,Certificate,Activity,Institute,Contract,"Status History",Attachment,Template,"Assessment Level",Task,Location,Language,"Professional Experience","Working Program",Favourites,Membership,Award,"General Info Type","Budget/Compensation",Reason,Interview,"General Info",Dimension,"Employee Relation Matrix","Competence-Group","Goal-Group","Potential-Group","Property-Group",All,"Job Matrix";
                    begin
                        if (Rec.DimensionFromDate <> 0D) and (Rec.DimensionToDate <> 0D) and
                           (Rec.DimensionFromDate > Rec.DimensionToDate) then begin
                            Error(TgError998);
                        end;
                    end;
                }
                field(DimensionToDate1; DimensionToDate)
                {
                    ApplicationArea = All;
                    Caption = 'Dimension To Date';

                    trigger OnValidate()
                    var
                        LoRelatedInformation: Option " ",Job,Position,"Function",Title,Profession,Denomination,"Special Skill/Project","Equipment/Payment in Kind","Individual Perspective",Education,Qualification,Certificate,Activity,Institute,Contract,"Status History",Attachment,Template,"Assessment Level",Task,Location,Language,"Professional Experience","Working Program",Favourites,Membership,Award,"General Info Type","Budget/Compensation",Reason,Interview,"General Info",Dimension,"Employee Relation Matrix","Competence-Group","Goal-Group","Potential-Group","Property-Group",All,"Job Matrix";
                    begin
                        if (Rec.DimensionFromDate <> 0D) and (Rec.DimensionToDate <> 0D) and
                           (Rec.DimensionFromDate > Rec.DimensionToDate) then begin
                            Error(TgError998);
                        end;
                    end;
                }
                field(DimensionCode1; DimensionCode)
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
                field(DimensionValue1; DimensionValue)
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
                field(DimensionValueDescription1; DimensionValueDescription)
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
                field(ClassPropertyNo; ClassPropertyNo)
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
                field(ClassPropertyLineNo; ClassPropertyLineNo)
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
                field(ClassPropertyDescr; ClassPropertyDescr)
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
                field(Comment; Comment)
                {
                    ApplicationArea = All;
                    Caption = 'Comment';
                }
                field(DateOfEntry; DateOfEntry)
                {
                    ApplicationArea = All;
                    Caption = 'Date Of Entry';
                }
                field(RefEmployeeStatus; RefEmployeeStatus)
                {
                    ApplicationArea = All;
                    Caption = 'Reference Employee Status';
                }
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
            group("<Action1113500135>")
            {
                Caption = 'F&unctions';
                action("<Action1113500166>")
                {
                    ApplicationArea = All;
                    Caption = 'Employee Card';
                    Enabled = GbPermissionEnabled;
                    Image = ExportSalesPerson;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        LoRelatedInformation: Option " ",Job,Position,"Function",Title,Profession,Denomination,"Special Skill/Project","Equipment/Payment in Kind","Individual Perspective",Education,Qualification,Certificate,Activity,Institute,Contract,"Status History",Attachment,Template,"Assessment Level",Task,Location,Language,"Professional Experience","Working Program",Favourites,Membership,Award,"General Info Type","Budget/Compensation",Reason,Interview,"General Info",Dimension,"Employee Relation Matrix","Competence-Group","Goal-Group","Potential-Group","Property-Group",All,"Job Matrix";
                    begin
                        if (Rec."Employee No." <> '') and (Rec."Line No." > 0) then begin
                            if GrEmployee.Get(Rec."Employee No.") then begin
                                GfEmployeeCard.Def(Rec."Employee No.", false);
                                GfEmployeeCard.Run;
                            end;
                        end else begin
                            Message(TgError106);
                        end;
                    end;
                }
                action("<Action1113500165>")
                {
                    ApplicationArea = All;
                    Caption = 'Property Card';
                    Enabled = GbPermissionEnabled;
                    Image = AddAction;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        LoRelatedInformation: Option " ",Job,Position,"Function",Title,Profession,Denomination,"Special Skill/Project","Equipment/Payment in Kind","Individual Perspective",Education,Qualification,Certificate,Activity,Institute,Contract,"Status History",Attachment,Template,"Assessment Level",Task,Location,Language,"Professional Experience","Working Program",Favourites,Membership,Award,"General Info Type","Budget/Compensation",Reason,Interview,"General Info",Dimension,"Employee Relation Matrix","Competence-Group","Goal-Group","Potential-Group","Property-Group",All,"Job Matrix";
                        LoGeneralInfoTypeDefault: Option " ",Salutation,Authority,"Education Major Subject","Complaint Facts","Complaint Activity","Complaint Consequence",Disabled;
                    begin
                        if (Rec."Employee No." <> '') and (Rec."Line No." > 0) then begin
                            if GrEmployee.Get(Rec."Employee No.") then begin
                                Clear(GfEmployeeControlBudgetCard);
                                GfEmployeeControlBudgetCard.Caption := Format(GrEmployee."No.") + ' ' + GrEmployee.Name + ' ' + TgText007;
                                GfEmployeeControlBudgetCard.Def(Rec."Employee No.", Rec."Line No.");
                                GfEmployeeControlBudgetCard.Run;
                            end;
                        end else begin
                            Message(TgError106);
                        end;
                    end;
                }
                action("<Action1113500254>")
                {
                    ApplicationArea = All;
                    Caption = 'All Processes';
                    Enabled = GbPermissionEnabled;
                    Image = ListPage;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        Rec.SetRange(Rec.RefEmployeeStatus);
                    end;
                }
                action("<Action1113500253>")
                {
                    ApplicationArea = All;
                    Caption = 'Only active Employee';
                    Enabled = GbPermissionEnabled;
                    Image = BankAccountRec;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        Rec.SetRange(Rec.RefEmployeeStatus, Rec.RefEmployeeStatus::active);
                    end;
                }
            }
            group("<Action41>")
            {
                Caption = '&Attachment';
                Enabled = GbPermissionEnabled;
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

    trigger OnClosePage()
    var
        LiI: Integer;
        LoProcessingType: Option " ","Employee Competence/Goal/Potential/Property","Employee Dimension","Employee Relation Matrix","Employee Property";
        LoDimensionRefEmployeeTableOpt: Option " ",Company,Department,"Organization Unit 1","Organization Unit 2","Organization Unit 3","Organization Unit 4","Organization Unit 5","Organization Unit 6","Organization Unit 7","Organization Unit 8","Organization Unit 9","Organization Unit 10";
        LoPropertyType: Option " ",Job,Position,"Function",Title,Profession,Denomination,"Special Skill/Project","Equipment/Payment in Kind","Individual Perspective",Education,Qualification,Certificate,Activity,Institute,Contract,"Status History",Attachment,Template,"Assessment Level",Task,Location,Language,"Professional Experience","Working Program",Favourites,Membership,Award,"General Info Type","Budget/Compensation",Reason,Interview,"General Info";
    begin
    end;

    trigger OnDeleteRecord(): Boolean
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

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    var
        LoRelatedInformation: Option " ",Job,Position,"Function",Title,Profession,Denomination,"Special Skill/Project","Equipment/Payment in Kind","Individual Perspective",Education,Qualification,Certificate,Activity,Institute,Contract,"Status History",Attachment,Template,"Assessment Level",Task,Location,Language,"Professional Experience","Working Program",Favourites,Membership,Award,"General Info Type","Budget/Compensation",Reason,Interview,"General Info",Dimension,"Employee Relation Matrix","Competence-Group","Goal-Group","Potential-Group","Property-Group",All,"Job Matrix";
        LbError: Boolean;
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

        if Rec.PropertyNo <> '' then begin
            if Rec.PropertyLineNo = 0 then begin
                Rec.PropertyLineNo := 1;
            end;
            Rec.ProcessingType := Rec.ProcessingType::"Employee Property";
            Rec.PropertyType := GoRelatedInformation;
        end;

        if Rec.DateOfEntry = 0D then begin
            Rec.DateOfEntry := Today;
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

        if Rec.PropertyNo <> '' then begin
            if Rec.PropertyLineNo = 0 then begin
                Rec.PropertyLineNo := 1;
                GrProperty1.Reset;
                GrProperty1.SetRange(GrProperty1."No.", Rec.PropertyNo);
                GrProperty1.SetRange(GrProperty1."Line No.", Rec.PropertyLineNo);
                if not GrProperty1.Find('-') then begin
                    Message(TgText060);
                end;
            end;
        end;

        if Rec.DateOfEntry = 0D then begin
            Rec.DateOfEntry := Today;
        end;
    end;

    trigger OnOpenPage()
    var
        LiLineNumber: Integer;
        LbFlag: Boolean;
        LbExit: Boolean;
        LiI: Integer;
        LoProcessingType: Option " ","Employee Competence/Goal/Potential/Property","Employee Dimension","Employee Relation Matrix","Employee Property";
        LoDimensionRefEmployeeTableOpt: Option " ",Company,Department,"Organization Unit 1","Organization Unit 2","Organization Unit 3","Organization Unit 4","Organization Unit 5","Organization Unit 6","Organization Unit 7","Organization Unit 8","Organization Unit 9","Organization Unit 10";
        LoPropertyType: Option " ",Job,Position,"Function",Title,Profession,Denomination,"Special Skill/Project","Equipment/Payment in Kind","Individual Perspective",Education,Qualification,Certificate,Activity,Institute,Contract,"Status History",Attachment,Template,"Assessment Level",Task,Location,Language,"Professional Experience","Working Program",Favourites,Membership,Award,"General Info Type","Budget/Compensation",Reason,Interview,"General Info";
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

        CreatePropDynFilter;

        GoRelatedInformation := GoRelatedInformation::"Budget/Compensation";
        GbDropZone := true;

        Rec.Reset;
        if (GrSetupTM.SortingEmployeeControl = 0) or
           (GrSetupTM.SortingEmployeeControl = GrSetupTM.SortingEmployeeControl::Ascending) then begin
            Rec.SetCurrentKey(Rec."Employee No.", Rec.ProcessingType, Rec.PropertyType, Rec."Line No.");
        end else begin
            if GrSetupTM.SortingEmployeeControl = GrSetupTM.SortingEmployeeControl::Descending then begin
                Rec.SetCurrentKey(Rec."Employee No.", Rec.ProcessingType, Rec.PropertyType, Rec.InternalDescendingLineNo);
            end else begin
                if GrSetupTM.SortingEmployeeControl = GrSetupTM.SortingEmployeeControl::"Date Ascending" then begin
                    Rec.SetCurrentKey(Rec."Employee No.", Rec.ProcessingType, Rec.PropertyType,
                      Rec.DimensionFromDate, Rec."Line No.");
                end else begin
                    if GrSetupTM.SortingEmployeeControl = GrSetupTM.SortingEmployeeControl::"Date Descending" then begin
                        Rec.SetCurrentKey(Rec."Employee No.", Rec.ProcessingType, Rec.PropertyType,
                          Rec.DimensionFromDate, Rec."Line No.");
                        Rec.Ascending(false);
                    end;
                end;
            end;
        end;
        Rec.FilterGroup(4);
        Rec.SetRange(Rec.ProcessingType, Rec.ProcessingType::"Employee Property");
        Rec.SetRange(Rec.PropertyType, GoRelatedInformation);

        if UpperCase(UserId) <> '' then begin
            GtDynFilter := '';
            GrUserLineTM.Reset;
            GrUserLineTM.SetRange(GrUserLineTM."User No.", UpperCase(UserId));
            if GrUserLineTM.Find('-') then begin
                GtDynFilter := '';
                if (GrUserLineTM.DimensionValueFrom1 <> '') and (GrUserLineTM.DimensionValueTo1 <> '') then begin
                    if GrUserLineTM.DimensionCodeNOT1 then begin
                        GtDynFilter := '<' + GrUserLineTM.DimensionValueFrom1 + '|' + '>' + GrUserLineTM.DimensionValueTo1;
                    end else begin
                        GtDynFilter := GrUserLineTM.DimensionValueFrom1 + '..' + GrUserLineTM.DimensionValueTo1;
                    end;
                end else begin
                    if GrUserLineTM.DimensionGroupNo1 <> '' then begin
                        GrDimGroupLine.Reset;
                        GrDimGroupLine.SetRange(GrDimGroupLine."Dimension Group No.", GrUserLineTM.DimensionGroupNo1);
                        if GrDimGroupLine.Find('-') then begin
                            repeat
                                if GrDimGroupLine.DimensionValue <> '' then begin
                                    if GrUserLineTM.DimensionCodeNOT1 then begin
                                        if StrLen(GtDynFilter + '|' + GrDimGroupLine.DimensionValue) <= 1024 then begin
                                            if GtDynFilter = '' then begin
                                                GtDynFilter := '<>' + GrDimGroupLine.DimensionValue;
                                            end else begin
                                                GtDynFilter := GtDynFilter + '&<>' + GrDimGroupLine.DimensionValue;
                                            end;
                                        end;
                                    end else begin
                                        if StrLen(GtDynFilter + '|' + GrDimGroupLine.DimensionValue) <= 1024 then begin
                                            if GtDynFilter = '' then begin
                                                GtDynFilter := GrDimGroupLine.DimensionValue;
                                            end else begin
                                                GtDynFilter := GtDynFilter + '|' + GrDimGroupLine.DimensionValue;
                                            end;
                                        end;
                                    end;
                                end;
                            until GrDimGroupLine.Next = 0;
                        end;
                    end;
                end;
                if GtDynFilter <> '' then begin
                    if GrUserLineTM.DimensionCode1 <> '' then begin
                        if GrUserLineTM.DimensionCode1 = GrSetupTM.DimensionCodeAccess1 then begin
                            Rec.SetFilter(Rec.DimensionCodeAccess1, GrSetupTM.DimensionCodeAccess1);
                            Rec.SetFilter(Rec.DimensionValueAccess1, GtDynFilter);
                        end else begin
                            if GrUserLineTM.DimensionCode1 = GrSetupTM.DimensionCodeAccess2 then begin
                                Rec.SetFilter(Rec.DimensionCodeAccess2, GrSetupTM.DimensionCodeAccess2);
                                Rec.SetFilter(Rec.DimensionValueAccess2, GtDynFilter);
                            end else begin
                                if GrUserLineTM.DimensionCode1 = GrSetupTM.DimensionCodeAccess3 then begin
                                    Rec.SetFilter(Rec.DimensionCodeAccess3, GrSetupTM.DimensionCodeAccess3);
                                    Rec.SetFilter(Rec.DimensionValueAccess3, GtDynFilter);
                                end else begin
                                    if GrUserLineTM.DimensionCode1 = GrSetupTM.DimensionCodeAccess4 then begin
                                        Rec.SetFilter(Rec.DimensionCodeAccess4, GrSetupTM.DimensionCodeAccess4);
                                        Rec.SetFilter(Rec.DimensionValueAccess4, GtDynFilter);
                                    end;
                                end;
                            end;
                        end;
                    end;
                end;
                GtDynFilter := '';
                if (GrUserLineTM.DimensionValueFrom2 <> '') and (GrUserLineTM.DimensionValueTo2 <> '') then begin
                    if GrUserLineTM.DimensionCodeNOT2 then begin
                        GtDynFilter := '<' + GrUserLineTM.DimensionValueFrom2 + '|' + '>' + GrUserLineTM.DimensionValueTo2;
                    end else begin
                        GtDynFilter := GrUserLineTM.DimensionValueFrom2 + '..' + GrUserLineTM.DimensionValueTo2;
                    end;
                end else begin
                    if GrUserLineTM.DimensionGroupNo2 <> '' then begin
                        GrDimGroupLine.Reset;
                        GrDimGroupLine.SetRange(GrDimGroupLine."Dimension Group No.", GrUserLineTM.DimensionGroupNo2);
                        if GrDimGroupLine.Find('-') then begin
                            repeat
                                if GrDimGroupLine.DimensionValue <> '' then begin
                                    if GrUserLineTM.DimensionCodeNOT2 then begin
                                        if StrLen(GtDynFilter + '|' + GrDimGroupLine.DimensionValue) <= 1024 then begin
                                            if GtDynFilter = '' then begin
                                                GtDynFilter := '<>' + GrDimGroupLine.DimensionValue;
                                            end else begin
                                                GtDynFilter := GtDynFilter + '&<>' + GrDimGroupLine.DimensionValue;
                                            end;
                                        end;
                                    end else begin
                                        if StrLen(GtDynFilter + '|' + GrDimGroupLine.DimensionValue) <= 1024 then begin
                                            if GtDynFilter = '' then begin
                                                GtDynFilter := GrDimGroupLine.DimensionValue;
                                            end else begin
                                                GtDynFilter := GtDynFilter + '|' + GrDimGroupLine.DimensionValue;
                                            end;
                                        end;
                                    end;
                                end;
                            until GrDimGroupLine.Next = 0;
                        end;
                    end;
                end;
                if GtDynFilter <> '' then begin
                    if GrUserLineTM.DimensionCode2 <> '' then begin
                        if GrUserLineTM.DimensionCode2 = GrSetupTM.DimensionCodeAccess1 then begin
                            Rec.SetFilter(Rec.DimensionCodeAccess1, GrSetupTM.DimensionCodeAccess1);
                            Rec.SetFilter(Rec.DimensionValueAccess1, GtDynFilter);
                        end else begin
                            if GrUserLineTM.DimensionCode2 = GrSetupTM.DimensionCodeAccess2 then begin
                                Rec.SetFilter(Rec.DimensionCodeAccess2, GrSetupTM.DimensionCodeAccess2);
                                Rec.SetFilter(Rec.DimensionValueAccess2, GtDynFilter);
                            end else begin
                                if GrUserLineTM.DimensionCode2 = GrSetupTM.DimensionCodeAccess3 then begin
                                    Rec.SetFilter(Rec.DimensionCodeAccess3, GrSetupTM.DimensionCodeAccess3);
                                    Rec.SetFilter(Rec.DimensionValueAccess3, GtDynFilter);
                                end else begin
                                    if GrUserLineTM.DimensionCode2 = GrSetupTM.DimensionCodeAccess4 then begin
                                        Rec.SetFilter(Rec.DimensionCodeAccess4, GrSetupTM.DimensionCodeAccess4);
                                        Rec.SetFilter(Rec.DimensionValueAccess4, GtDynFilter);
                                    end;
                                end;
                            end;
                        end;
                    end;
                end;
            end;
        end;
        Rec.FilterGroup(0);

        if GrSetupTM.DropZoneInactive then begin
            GbDropZone := false;
        end;
    end;

    var
        GfEmployeeList1TM: Page "EmployeeList1/TM";
        GfEmployeeCard: Page "EmployeeCard/TM";
        GfDimCodeList: Page "DimensionCodeList/TM";
        GfDimValueList: Page "DimensionValueList/TM";
        GfCGPGroupList: Page "CompGoalPotGroupList/TM";
        GfProperty: Page "PropertyListEdit/TM";
        GfPropertyList: Page "PropertyList/TM";
        GfPropGroupList: Page "PropertyGroupList/TM";
        GfEmployeeControlBudgetCard: Page "EmployeeControlBudgetCard/TM";
        Gu3TAutoMgt: Codeunit "File Management";
        GuStdServices: Codeunit "StandardServices/T";
        GuApplServices: Codeunit "ApplicationServices/TM";
        GrBLOBRef: Record TempBlob;
        GrEmployee: Record "Employee/T";
        GrEmployee1: Record "Employee/T";
        GrSetupTM: Record "TempVisionSetup/TM";
        GrUserLineTM: Record "UserLine/TM";
        GrDimGroupLine: Record "DimensionGroupLine/TM";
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
        GrEmplControlAdditive1: Record "EmployeeControlAdditive/TM";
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
        TgText052: Label 'Do you want to create new Favourite-Lines for this employee?';
        TgText053: Label 'Systeminfo: This property already has been assigned to Employee-No. %1 Name %2';
        TgText054: Label 'Should this document be attached to the Employee?';
        TgText055: Label 'TEMP';
        TgText060: Label 'The line number gets the default value 1 - a record for this property is not existing - please complete the property';
        TgText061: Label '<Dimension Code> and <Dimension Value> are required - please complete';
        TgText062: Label '<Employee Structure Type> and <Employee No Related> are required - please complete';
        TgText063: Label '<Employee Relation Assessment Type> and <Assessor No Related> are required - please complete';
        TgText064: Label 'Compentences, Goals or Potentials are required - please complete';
        TgText065: Label 'Do you want to assign the Attachment %1 to Property %2 Number %3 Line-No. %4 Description %5?';
        TgText066: Label 'Do you want to assign the Attachment %1 to the Competence/Goal/Potential/Property-Group Type %2 Number %3 Description %4?';
        TgText090: Label 'This function is only available for the favourite entries';
        TgText091: Label 'This function is only available for favourite entries of properties';
        TgText092: Label 'The Property-No. and/or the Line-No. are already existing, please delete them first of all';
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
        TgError106: Label 'Invalid Record';
        TgError107: Label 'Selection invalid';
        TgError108: Label 'It is not allowed to modify this property at this point';
        TgError997: Label 'Modifying this property not allowed for this user';
        TgError998: Label 'Date invalid';
        GrEmplAppl: Record "EmployeeApplication/TM";
        GrEmplApplLine: Record "EmployeeApplicationLine/TM";
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;
        GoRelatedInformation: Option " ",Job,Position,"Function",Title,Profession,Denomination,"Special Skill/Project","Equipment/Payment in Kind","Individual Perspective",Education,Qualification,Certificate,Activity,Institute,Contract,"Status History",Attachment,Template,"Assessment Level",Task,Location,Language,"Professional Experience","Working Program",Favourites,Membership,Award,"General Info Type","Budget/Compensation",Reason,Interview,"General Info",Dimension,"Employee Relation Matrix","Competence-Group","Goal-Group","Potential-Group","Property-Group",All,"Job Matrix";
        GoRelatedInformation1: Option " ",Job,Position,"Function",Title,Profession,Denomination,"Special Skill/Project","Equipment/Payment in Kind","Individual Perspective",Education,Qualification,Certificate,Activity,Institute,Contract,"Status History",Attachment,Template,"Assessment Level",Task,Location,Language,"Professional Experience","Working Program",Favourites,Membership,Award,"General Info Type","Budget/Compensation",Reason,Interview,"General Info",Dimension,"Employee Relation Matrix","Competence-Group","Goal-Group","Potential-Group","Property-Group",All,"Job Matrix";
        GoRelatedInformation2: Option " ",Job,Position,"Function",Title,Profession,Denomination,"Special Skill/Project","Equipment/Payment in Kind","Individual Perspective",Education,Qualification,Certificate,Activity,Institute,Contract,"Status History",Attachment,Template,"Assessment Level",Task,Location,Language,"Professional Experience","Working Program",Favourites,Membership,Award,"General Info Type","Budget/Compensation",Reason,Interview,"General Info",Dimension,"Employee Relation Matrix","Competence-Group","Goal-Group","Potential-Group","Property-Group",All,"Job Matrix";
        GtDropZone: Text[1024];
        [InDataSet]
        GbDropZone: Boolean;
        GtPropDynFilter: Text[1024];
        GtDynFilter: Text[1024];
        TgError999: Label 'Modifying not allowed for this user';

    [Scope('Internal')]
    procedure PropertyNoValidate()
    var
        LoRelatedInformation: Option " ",Job,Position,"Function",Title,Profession,Denomination,"Special Skill/Project","Equipment/Payment in Kind","Individual Perspective",Education,Qualification,Certificate,Activity,Institute,Contract,"Status History",Attachment,Template,"Assessment Level",Task,Location,Language,"Professional Experience","Working Program",Favourites,Membership,Award,"General Info Type","Budget/Compensation",Reason,Interview,"General Info",Dimension,"Employee Relation Matrix","Competence-Group","Goal-Group","Potential-Group","Property-Group",All,"Job Matrix";
    begin
        //PropertyNoValidate

        if (Rec.PropertyNo <> '') and (Rec.PropertyLineNo <> 0) then begin
            PropertyValidateLookup;
        end;
        PropertyCalcfields;
    end;

    [Scope('Internal')]
    procedure PropertyNoLookup()
    var
        LoRelatedInformation: Option " ",Job,Position,"Function",Title,Profession,Denomination,"Special Skill/Project","Equipment/Payment in Kind","Individual Perspective",Education,Qualification,Certificate,Activity,Institute,Contract,"Status History",Attachment,Template,"Assessment Level",Task,Location,Language,"Professional Experience","Working Program",Favourites,Membership,Award,"General Info Type","Budget/Compensation",Reason,Interview,"General Info",Dimension,"Employee Relation Matrix","Competence-Group","Goal-Group","Potential-Group","Property-Group",All,"Job Matrix";
        LcFilterDimensionValue: Code[20];
    begin
        //PropertyNoLookup

        GrProperty.Reset;
        GrProperty.SetRange(GrProperty.PropertyType, GoRelatedInformation);
        if (GrSetupTM.FilterLookupPropertyType1 = GoRelatedInformation) or
           (GrSetupTM.FilterLookupPropertyType2 = GoRelatedInformation) or
           (GrSetupTM.FilterLookupPropertyType3 = GoRelatedInformation) or
           (GrSetupTM.FilterLookupPropertyType4 = GoRelatedInformation) then begin
            if GrSetupTM.FilterLookupDimensionValue > 0 then begin
                GrEmplControl.Reset;
                GrEmplControl.SetRange(GrEmplControl."Employee No.", Rec."Employee No.");
                GrEmplControl.SetRange(GrEmplControl.ProcessingType, GrEmplControl.ProcessingType::"Employee Dimension");
                GrEmplControl.SetRange(GrEmplControl.DimensionRefEmployeeTableOpt, GrSetupTM.FilterLookupDimensionValue);
                GrEmplControl.SetRange(GrEmplControl.DimensionRefEmployeeTable, true);
                if GrEmplControl.Find('-') then begin
                    GrProperty.SetRange(GrProperty.PropertyDimensionValue, GrEmplControl.DimensionValue);
                end;
            end;
        end;
        Clear(GfProperty);
        GfProperty.Def(false, GoRelatedInformation, Rec.PropertyNo, '');
        GfProperty.SetTableView(GrProperty);
        GfProperty.LookupMode(true);
        if GfProperty.RunModal = ACTION::LookupOK then begin
            GfProperty.GetRecord(GrProperty);
            Rec.PropertyNo := GrProperty."No.";
            Rec.PropertyLineNo := GrProperty."Line No.";
            PropertyValidateLookup;
            PropertyCalcfields;
        end;
    end;

    [Scope('Internal')]
    procedure PropertyLineNoValidate()
    var
        LoRelatedInformation: Option " ",Job,Position,"Function",Title,Profession,Denomination,"Special Skill/Project","Equipment/Payment in Kind","Individual Perspective",Education,Qualification,Certificate,Activity,Institute,Contract,"Status History",Attachment,Template,"Assessment Level",Task,Location,Language,"Professional Experience","Working Program",Favourites,Membership,Award,"General Info Type","Budget/Compensation",Reason,Interview,"General Info",Dimension,"Employee Relation Matrix","Competence-Group","Goal-Group","Potential-Group","Property-Group",All,"Job Matrix";
    begin
        //PropertyLineNoValidate

        if (Rec.PropertyNo <> '') and (Rec.PropertyLineNo <> 0) then begin
            PropertyValidateLookup;
        end;
        PropertyCalcfields;
    end;

    [Scope('Internal')]
    procedure PropertyLineNoLookup()
    var
        LoRelatedInformation: Option " ",Job,Position,"Function",Title,Profession,Denomination,"Special Skill/Project","Equipment/Payment in Kind","Individual Perspective",Education,Qualification,Certificate,Activity,Institute,Contract,"Status History",Attachment,Template,"Assessment Level",Task,Location,Language,"Professional Experience","Working Program",Favourites,Membership,Award,"General Info Type","Budget/Compensation",Reason,Interview,"General Info",Dimension,"Employee Relation Matrix","Competence-Group","Goal-Group","Potential-Group","Property-Group",All,"Job Matrix";
        LcFilterDimensionValue: Code[20];
    begin
        //PropertyLineNoLookup

        GrProperty.Reset;
        GrProperty.SetRange(GrProperty.PropertyType, GoRelatedInformation);
        if (GrSetupTM.FilterLookupPropertyType1 = GoRelatedInformation) or
           (GrSetupTM.FilterLookupPropertyType2 = GoRelatedInformation) or
           (GrSetupTM.FilterLookupPropertyType3 = GoRelatedInformation) or
           (GrSetupTM.FilterLookupPropertyType4 = GoRelatedInformation) then begin
            if GrSetupTM.FilterLookupDimensionValue > 0 then begin
                GrEmplControl.Reset;
                GrEmplControl.SetRange(GrEmplControl."Employee No.", Rec."Employee No.");
                GrEmplControl.SetRange(GrEmplControl.ProcessingType, GrEmplControl.ProcessingType::"Employee Dimension");
                GrEmplControl.SetRange(GrEmplControl.DimensionRefEmployeeTableOpt, GrSetupTM.FilterLookupDimensionValue);
                GrEmplControl.SetRange(GrEmplControl.DimensionRefEmployeeTable, true);
                if GrEmplControl.Find('-') then begin
                    GrProperty.SetRange(GrProperty.PropertyDimensionValue, GrEmplControl.DimensionValue);
                end;
            end;
        end;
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
            PropertyValidateLookup;
            PropertyCalcfields;
        end;
    end;

    [Scope('Internal')]
    procedure PropertyValidateLookup()
    var
        LoRelatedInformation: Option " ",Job,Position,"Function",Title,Profession,Denomination,"Special Skill/Project","Equipment/Payment in Kind","Individual Perspective",Education,Qualification,Certificate,Activity,Institute,Contract,"Status History",Attachment,Template,"Assessment Level",Task,Location,Language,"Professional Experience","Working Program",Favourites,Membership,Award,"General Info Type","Budget/Compensation",Reason,Interview,"General Info",Dimension,"Employee Relation Matrix","Competence-Group","Goal-Group","Potential-Group","Property-Group",All,"Job Matrix";
        LiLineNumber: Integer;
    begin
        //PropertyValidateLookup

        GrProperty.Reset;
        GrProperty.SetRange(GrProperty."No.", Rec.PropertyNo);
        GrProperty.SetRange(GrProperty."Line No.", Rec.PropertyLineNo);
        if GrProperty.Find('-') then begin
            Rec.DimensionCode := GrProperty.PropertyDimensionCode;
            Rec.DimensionValue := GrProperty.PropertyDimensionValue;
            Rec.DimensionFromDate := GrProperty.PropertyDimensionFromDate;
            Rec.DimensionToDate := GrProperty.PropertyDimensionToDate;
        end;
    end;

    [Scope('Internal')]
    procedure PropertyCalcfields()
    var
        LoRelatedInformation: Option " ",Job,Position,"Function",Title,Profession,Denomination,"Special Skill/Project","Equipment/Payment in Kind","Individual Perspective",Education,Qualification,Certificate,Activity,Institute,Contract,"Status History",Attachment,Template,"Assessment Level",Task,Location,Language,"Professional Experience","Working Program",Favourites,Membership,Award,"General Info Type","Budget/Compensation",Reason,Interview,"General Info",Dimension,"Employee Relation Matrix","Competence-Group","Goal-Group","Potential-Group","Property-Group",All,"Job Matrix";
    begin
        //PropertyCalcfields

        Rec.CalcFields(Rec.PropertyDescription);
    end;

    [Scope('Internal')]
    procedure CreatePropDynFilter()
    var
        LbFav: Boolean;
        LbDim: Boolean;
        LbJob: Boolean;
        LbRel: Boolean;
        LbPos: Boolean;
        LbFunc: Boolean;
        LbTask: Boolean;
        LbAct: Boolean;
        LbContr: Boolean;
        LbHist: Boolean;
        LbEquip: Boolean;
        LbLang: Boolean;
        LbReason: Boolean;
        LbGenInfo: Boolean;
        LbBudg: Boolean;
        LbAttach: Boolean;
        LbAttachAppl: Boolean;
        LbInter: Boolean;
        LbQuali: Boolean;
        LbEdu: Boolean;
        LbWorkProg: Boolean;
        LbProf: Boolean;
        LbProfExp: Boolean;
        LbTitle: Boolean;
        LbSkill: Boolean;
        LbCert: Boolean;
        LbAward: Boolean;
        LbMember: Boolean;
        LbIndPers: Boolean;
        LbComp: Boolean;
        LbGoal: Boolean;
        LbPotent: Boolean;
        LbProp: Boolean;
    begin
        //CreateDynFilter

        GtPropDynFilter := '';

        LbFav := false;
        LbDim := false;
        LbJob := false;
        LbRel := false;
        LbPos := false;
        LbFunc := false;
        LbTask := false;
        LbAct := false;
        LbContr := false;
        LbHist := false;
        LbEquip := false;
        LbLang := false;
        LbReason := false;
        LbGenInfo := false;
        LbBudg := false;
        LbAttach := false;
        LbAttachAppl := false;
        LbInter := false;
        LbQuali := false;
        LbEdu := false;
        LbWorkProg := false;
        LbProf := false;
        LbProfExp := false;
        LbTitle := false;
        LbSkill := false;
        LbCert := false;
        LbAward := false;
        LbMember := false;
        LbIndPers := false;
        LbComp := false;
        LbGoal := false;
        LbPotent := false;
        LbProp := false;
        if UpperCase(UserId) <> '' then begin
            GrUserLineTM.Reset;
            GrUserLineTM.SetRange(GrUserLineTM."User No.", UpperCase(UserId));
            if GrUserLineTM.Find('-') then begin
                if GrUserLineTM.EmplFavourites = GrUserLineTM.EmplFavourites::blocked then begin
                    LbFav := true;
                end;
                if GrUserLineTM.EmplDimension = GrUserLineTM.EmplDimension::blocked then begin
                    LbDim := true;
                end;
                if GrUserLineTM.EmplJob = GrUserLineTM.EmplJob::blocked then begin
                    LbJob := true;
                end;
                if GrUserLineTM.EmplRelationMatrix = GrUserLineTM.EmplRelationMatrix::blocked then begin
                    LbRel := true;
                end;
                if GrUserLineTM.EmplPosition = GrUserLineTM.EmplPosition::blocked then begin
                    LbPos := true;
                end;
                if GrUserLineTM.EmplFunction = GrUserLineTM.EmplFunction::blocked then begin
                    LbFunc := true;
                end;
                if GrUserLineTM.EmplTask = GrUserLineTM.EmplTask::blocked then begin
                    LbTask := true;
                end;
                if GrUserLineTM.EmplActivity = GrUserLineTM.EmplActivity::blocked then begin
                    LbAct := true;
                end;
                if GrUserLineTM.EmplContract = GrUserLineTM.EmplContract::blocked then begin
                    LbContr := true;
                end;
                if GrUserLineTM.EmplStatusHistory = GrUserLineTM.EmplStatusHistory::blocked then begin
                    LbHist := true;
                end;
                if GrUserLineTM.EmplEquipmentPayment = GrUserLineTM.EmplEquipmentPayment::blocked then begin
                    LbEquip := true;
                end;
                if GrUserLineTM.EmplLanguage = GrUserLineTM.EmplLanguage::blocked then begin
                    LbLang := true;
                end;
                if GrUserLineTM.EmplReason = GrUserLineTM.EmplReason::blocked then begin
                    LbReason := true;
                end;
                if GrUserLineTM.EmplGeneralInfo = GrUserLineTM.EmplGeneralInfo::blocked then begin
                    LbGenInfo := true;
                end;
                if GrUserLineTM.EmplBudgetCompensation = GrUserLineTM.EmplBudgetCompensation::blocked then begin
                    LbBudg := true;
                end;
                if GrUserLineTM.EmplAttachment = GrUserLineTM.EmplAttachment::blocked then begin
                    LbAttach := true;
                end;
                if GrUserLineTM.EmplAttachmentApplication = GrUserLineTM.EmplAttachmentApplication::blocked then begin
                    LbAttachAppl := true;
                end;
                if GrUserLineTM.EmplInterview = GrUserLineTM.EmplInterview::blocked then begin
                    LbInter := true;
                end;
                if GrUserLineTM.EmplQualification = GrUserLineTM.EmplQualification::blocked then begin
                    LbQuali := true;
                end;
                if GrUserLineTM.EmplEducation = GrUserLineTM.EmplEducation::blocked then begin
                    LbEdu := true;
                end;
                if GrUserLineTM.EmplWorkingProgram = GrUserLineTM.EmplWorkingProgram::blocked then begin
                    LbWorkProg := true;
                end;
                if GrUserLineTM.EmplProfession = GrUserLineTM.EmplProfession::blocked then begin
                    LbProf := true;
                end;
                if GrUserLineTM.EmplProfessionalExperience = GrUserLineTM.EmplProfessionalExperience::blocked then begin
                    LbProfExp := true;
                end;
                if GrUserLineTM.EmplTitle = GrUserLineTM.EmplTitle::blocked then begin
                    LbTitle := true;
                end;
                if GrUserLineTM.EmplSpecialSkillProject = GrUserLineTM.EmplSpecialSkillProject::blocked then begin
                    LbSkill := true;
                end;
                if GrUserLineTM.EmplCertificate = GrUserLineTM.EmplCertificate::blocked then begin
                    LbCert := true;
                end;
                if GrUserLineTM.EmplAward = GrUserLineTM.EmplAward::blocked then begin
                    LbAward := true;
                end;
                if GrUserLineTM.EmplMembership = GrUserLineTM.EmplMembership::blocked then begin
                    LbMember := true;
                end;
                if GrUserLineTM.EmplIndividualPerspective = GrUserLineTM.EmplIndividualPerspective::blocked then begin
                    LbIndPers := true;
                end;
                if GrUserLineTM.EmplCompetenceGroup = GrUserLineTM.EmplCompetenceGroup::blocked then begin
                    LbComp := true;
                end;
                if GrUserLineTM.EmplGoalGroup = GrUserLineTM.EmplGoalGroup::blocked then begin
                    LbGoal := true;
                end;
                if GrUserLineTM.EmplPotentialGroup = GrUserLineTM.EmplPotentialGroup::blocked then begin
                    LbPotent := true;
                end;
                if GrUserLineTM.EmplPropertyGroup = GrUserLineTM.EmplPropertyGroup::blocked then begin
                    LbProp := true;
                end;
            end;
        end;

        if LbFav then begin
            if GtPropDynFilter = '' then begin
                GtPropDynFilter := '<>25';
            end else begin
                GtPropDynFilter := GtPropDynFilter + '&<>25';
            end;
        end;
        if LbDim then begin
            if GtPropDynFilter = '' then begin
                GtPropDynFilter := '<>33';
            end else begin
                GtPropDynFilter := GtPropDynFilter + '&<>33';
            end;
        end;
        if LbJob then begin
            if GtPropDynFilter = '' then begin
                GtPropDynFilter := '<>1';
            end else begin
                GtPropDynFilter := GtPropDynFilter + '&<>1';
            end;
        end;
        if LbRel then begin
            if GtPropDynFilter = '' then begin
                GtPropDynFilter := '<>34';
            end else begin
                GtPropDynFilter := GtPropDynFilter + '&<>34';
            end;
        end;
        if LbPos then begin
            if GtPropDynFilter = '' then begin
                GtPropDynFilter := '<>2';
            end else begin
                GtPropDynFilter := GtPropDynFilter + '&<>2';
            end;
        end;
        if LbFunc then begin
            if GtPropDynFilter = '' then begin
                GtPropDynFilter := '<>3';
            end else begin
                GtPropDynFilter := GtPropDynFilter + '&<>3';
            end;
        end;
        if LbTask then begin
            if GtPropDynFilter = '' then begin
                GtPropDynFilter := '<>20';
            end else begin
                GtPropDynFilter := GtPropDynFilter + '&<>20';
            end;
        end;
        if LbAct then begin
            if GtPropDynFilter = '' then begin
                GtPropDynFilter := '<>13';
            end else begin
                GtPropDynFilter := GtPropDynFilter + '&<>13';
            end;
        end;
        if LbContr then begin
            if GtPropDynFilter = '' then begin
                GtPropDynFilter := '<>15';
            end else begin
                GtPropDynFilter := GtPropDynFilter + '&<>15';
            end;
        end;
        if LbHist then begin
            if GtPropDynFilter = '' then begin
                GtPropDynFilter := '<>16';
            end else begin
                GtPropDynFilter := GtPropDynFilter + '&<>16';
            end;
        end;
        if LbEquip then begin
            if GtPropDynFilter = '' then begin
                GtPropDynFilter := '<>8';
            end else begin
                GtPropDynFilter := GtPropDynFilter + '&<>8';
            end;
        end;
        if LbLang then begin
            if GtPropDynFilter = '' then begin
                GtPropDynFilter := '<>22';
            end else begin
                GtPropDynFilter := GtPropDynFilter + '&<>22';
            end;
        end;
        if LbReason then begin
            if GtPropDynFilter = '' then begin
                GtPropDynFilter := '<>30';
            end else begin
                GtPropDynFilter := GtPropDynFilter + '&<>30';
            end;
        end;
        if LbGenInfo then begin
            if GtPropDynFilter = '' then begin
                GtPropDynFilter := '<>32';
            end else begin
                GtPropDynFilter := GtPropDynFilter + '&<>32';
            end;
        end;
        if LbBudg then begin
            if GtPropDynFilter = '' then begin
                GtPropDynFilter := '<>29';
            end else begin
                GtPropDynFilter := GtPropDynFilter + '&<>29';
            end;
        end;
        if LbAttach then begin
            if GtPropDynFilter = '' then begin
                GtPropDynFilter := '<>17';
            end else begin
                GtPropDynFilter := GtPropDynFilter + '&<>17';
            end;
        end;
        if LbAttachAppl then begin
            if GtPropDynFilter = '' then begin
                GtPropDynFilter := '<>40';
            end else begin
                GtPropDynFilter := GtPropDynFilter + '&<>40';
            end;
        end;
        if LbInter then begin
            if GtPropDynFilter = '' then begin
                GtPropDynFilter := '<>31';
            end else begin
                GtPropDynFilter := GtPropDynFilter + '&<>31';
            end;
        end;
        if LbQuali then begin
            if GtPropDynFilter = '' then begin
                GtPropDynFilter := '<>11';
            end else begin
                GtPropDynFilter := GtPropDynFilter + '&<>11';
            end;
        end;
        if LbEdu then begin
            if GtPropDynFilter = '' then begin
                GtPropDynFilter := '<>10';
            end else begin
                GtPropDynFilter := GtPropDynFilter + '&<>10';
            end;
        end;
        if LbWorkProg then begin
            if GtPropDynFilter = '' then begin
                GtPropDynFilter := '<>24';
            end else begin
                GtPropDynFilter := GtPropDynFilter + '&<>24';
            end;
        end;
        if LbProf then begin
            if GtPropDynFilter = '' then begin
                GtPropDynFilter := '<>5';
            end else begin
                GtPropDynFilter := GtPropDynFilter + '&<>5';
            end;
        end;
        if LbProfExp then begin
            if GtPropDynFilter = '' then begin
                GtPropDynFilter := '<>23';
            end else begin
                GtPropDynFilter := GtPropDynFilter + '&<>23';
            end;
        end;
        if LbTitle then begin
            if GtPropDynFilter = '' then begin
                GtPropDynFilter := '<>4';
            end else begin
                GtPropDynFilter := GtPropDynFilter + '&<>4';
            end;
        end;
        if LbSkill then begin
            if GtPropDynFilter = '' then begin
                GtPropDynFilter := '<>7';
            end else begin
                GtPropDynFilter := GtPropDynFilter + '&<>7';
            end;
        end;
        if LbCert then begin
            if GtPropDynFilter = '' then begin
                GtPropDynFilter := '<>12';
            end else begin
                GtPropDynFilter := GtPropDynFilter + '&<>12';
            end;
        end;
        if LbAward then begin
            if GtPropDynFilter = '' then begin
                GtPropDynFilter := '<>27';
            end else begin
                GtPropDynFilter := GtPropDynFilter + '&<>27';
            end;
        end;
        if LbMember then begin
            if GtPropDynFilter = '' then begin
                GtPropDynFilter := '<>26';
            end else begin
                GtPropDynFilter := GtPropDynFilter + '&<>26';
            end;
        end;
        if LbIndPers then begin
            if GtPropDynFilter = '' then begin
                GtPropDynFilter := '<>9';
            end else begin
                GtPropDynFilter := GtPropDynFilter + '&<>9';
            end;
        end;
        if LbComp then begin
            if GtPropDynFilter = '' then begin
                GtPropDynFilter := '<>35';
            end else begin
                GtPropDynFilter := GtPropDynFilter + '&<>35';
            end;
        end;
        if LbGoal then begin
            if GtPropDynFilter = '' then begin
                GtPropDynFilter := '<>36';
            end else begin
                GtPropDynFilter := GtPropDynFilter + '&<>36';
            end;
        end;
        if LbPotent then begin
            if GtPropDynFilter = '' then begin
                GtPropDynFilter := '<>37';
            end else begin
                GtPropDynFilter := GtPropDynFilter + '&<>37';
            end;
        end;
        if LbProp then begin
            if GtPropDynFilter = '' then begin
                GtPropDynFilter := '<>38';
            end else begin
                GtPropDynFilter := GtPropDynFilter + '&<>38';
            end;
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

