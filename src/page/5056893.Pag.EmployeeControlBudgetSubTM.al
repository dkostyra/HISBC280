page 5056893 "HISEmployeeControlBudgetSub/TM"
{
    Caption = 'Employee Control Budget Sub';
    PageType = ListPart;
    SourceTable = "EmployeeControl/TM";
    SourceTableView = SORTING ("Employee No.", "Line No.")
                      ORDER(Ascending);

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

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        Clear(GfEmployeeList1TM);
                        GfEmployeeList1TM.Def(true, true, false, false);
                        GfEmployeeList1TM.LookupMode(true);
                        if GfEmployeeList1TM.RunModal = ACTION::LookupOK then begin
                            GfEmployeeList1TM.GetRecord(GrEmployee);
                            Rec."Employee No." := GrEmployee."No.";
                            if Rec."Employee No." <> '' then begin
                                GrEmplControl.Reset;
                                GrEmplControl.SetRange(GrEmplControl."Employee No.", Rec."Employee No.");
                                GrEmplControl.SetRange(GrEmplControl.PropertyNo, GcPropertyNo);
                                GrEmplControl.SetRange(GrEmplControl.PropertyLineNo, GiPropertyLineNo);
                                if GrEmplControl.Find('-') then begin
                                    Message(TgError008);
                                end;
                                Rec.CalcFields(Rec.Name);
                            end;
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        if Rec."Employee No." <> '' then begin
                            GrEmplControl.Reset;
                            GrEmplControl.SetRange(GrEmplControl."Employee No.", Rec."Employee No.");
                            GrEmplControl.SetRange(GrEmplControl.PropertyNo, GcPropertyNo);
                            GrEmplControl.SetRange(GrEmplControl.PropertyLineNo, GiPropertyLineNo);
                            if GrEmplControl.Find('-') then begin
                                Message(TgError008);
                            end;
                            Rec.CalcFields(Rec.Name);
                        end;
                    end;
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
                field(DimensionFromDate; DimensionFromDate)
                {
                    ApplicationArea = All;
                    Caption = 'From Date';

                    trigger OnValidate()
                    var
                        LoRelatedInformation: Option " ",Job,Position,"Function",Title,Profession,Denomination,"Special Skill/Project","Equipment/Payment in Kind","Individual Perspective",Education,Qualification,Certificate,Activity,Institute,Contract,"Status History",Attachment,Template,"Assessment Level",Task,Location,Language,"Professional Experience","Working Program",Favourites,Membership,Award,"General Info Type","Budget/Compensation",Reason,Interview,"General Info",Dimension,"Employee Relation Matrix","Competence-Group","Goal-Group","Potential-Group",All,"Job Matrix";
                    begin
                        if (Rec.DimensionFromDate <> 0D) and (Rec.DimensionToDate <> 0D) and
                           (Rec.DimensionFromDate > Rec.DimensionToDate) then begin
                            Error(TgError998);
                        end;
                    end;
                }
                field(DimensionToDate; DimensionToDate)
                {
                    ApplicationArea = All;
                    Caption = 'To Date';

                    trigger OnValidate()
                    var
                        LoRelatedInformation: Option " ",Job,Position,"Function",Title,Profession,Denomination,"Special Skill/Project","Equipment/Payment in Kind","Individual Perspective",Education,Qualification,Certificate,Activity,Institute,Contract,"Status History",Attachment,Template,"Assessment Level",Task,Location,Language,"Professional Experience","Working Program",Favourites,Membership,Award,"General Info Type","Budget/Compensation",Reason,Interview,"General Info",Dimension,"Employee Relation Matrix","Competence-Group","Goal-Group","Potential-Group",All,"Job Matrix";
                    begin
                        if (Rec.DimensionFromDate <> 0D) and (Rec.DimensionToDate <> 0D) and
                           (Rec.DimensionFromDate > Rec.DimensionToDate) then begin
                            Error(TgError998);
                        end;
                    end;
                }
                field(ClassPropertyNo; ClassPropertyNo)
                {
                    ApplicationArea = All;
                    Caption = 'Class Property No';

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        GoRelatedInformation1 := GoRelatedInformation1::"General Info";
                        Clear(GfPropertyList);
                        GfPropertyList.Def('', 0, GoRelatedInformation1, 0, 'ClassPropertyNo', '', false);
                        GfPropertyList.Def1(GoRelatedInformation);
                        GfPropertyList.LookupMode(true);
                        if GfPropertyList.RunModal = ACTION::LookupOK then begin
                            GfPropertyList.GetRecord(GrProperty);
                            Rec.ClassPropertyNo := GrProperty."No.";
                            Rec.ClassPropertyLineNo := GrProperty."Line No.";
                            Rec.CalcFields(Rec.ClassPropertyDescr);
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        if Rec.ClassPropertyNo = '' then begin
                            Rec.ClassPropertyLineNo := 0;
                            Rec.CalcFields(Rec.ClassPropertyDescr);
                        end;
                    end;
                }
                field(ClassPropertyLineNo; ClassPropertyLineNo)
                {
                    ApplicationArea = All;
                    Caption = 'Class Property LineNo';

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        GoRelatedInformation1 := GoRelatedInformation1::"General Info";
                        Clear(GfPropertyList);
                        GfPropertyList.Def('', 0, GoRelatedInformation1, 0, 'ClassPropertyNo', Rec.ClassPropertyNo, false);
                        GfPropertyList.Def1(GoRelatedInformation);
                        GfPropertyList.LookupMode(true);
                        if GfPropertyList.RunModal = ACTION::LookupOK then begin
                            GfPropertyList.GetRecord(GrProperty);
                            Rec.ClassPropertyNo := GrProperty."No.";
                            Rec.ClassPropertyLineNo := GrProperty."Line No.";
                            Rec.CalcFields(Rec.ClassPropertyDescr);
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        Rec.CalcFields(Rec.ClassPropertyDescr);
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
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    var
        LtText: Text[1024];
    begin
    end;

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
        LbExit: Boolean;
    begin
        LbExit := false;
        if UpperCase(UserId) <> '' then begin
            GrUserLineTM.Reset;
            GrUserLineTM.SetRange(GrUserLineTM."User No.", UpperCase(UserId));
            if GrUserLineTM.Find('-') then begin
                if GrUserLineTM.EmplBudgetCompensation <> GrUserLineTM.EmplBudgetCompensation::"read/write" then begin
                    if GoRelatedInformation = GoRelatedInformation::"Budget/Compensation" then begin
                        LbExit := true;
                    end;
                end;
            end;
        end;
        if LbExit then begin
            Error(TgError997);
        end;
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    var
        LoRelatedInformation: Option " ",Job,Position,"Function",Title,Profession,Denomination,"Special Skill/Project","Equipment/Payment in Kind","Individual Perspective",Education,Qualification,Certificate,Activity,Institute,Contract,"Status History",Attachment,Template,"Assessment Level",Task,Location,Language,"Professional Experience","Working Program",Favourites,Membership,Award,"General Info Type","Budget/Compensation",Reason,Interview,"General Info",Dimension,"Employee Relation Matrix","Competence-Group","Goal-Group","Potential-Group",All,"Job Matrix";
        LbError: Boolean;
        LiLineNumber: Integer;
        LbExit: Boolean;
    begin
        LbExit := false;
        if UpperCase(UserId) <> '' then begin
            GrUserLineTM.Reset;
            GrUserLineTM.SetRange(GrUserLineTM."User No.", UpperCase(UserId));
            if GrUserLineTM.Find('-') then begin
                if GrUserLineTM.EmplBudgetCompensation <> GrUserLineTM.EmplBudgetCompensation::"read/write" then begin
                    if GoRelatedInformation = GoRelatedInformation::"Budget/Compensation" then begin
                        LbExit := true;
                    end;
                end;
            end;
        end;
        if LbExit then begin
            Error(TgError997);
        end;

        if Rec."Employee No." = '' then begin
            Error(TgError050);
        end;
        if (GoRelatedInformation = 0) or (GcPropertyNo = '') or (GiPropertyLineNo = 0) then begin
            Error(TgError052);
        end;
        Rec.ProcessingType := Rec.ProcessingType::"Employee Property";
        Rec.PropertyType := GoRelatedInformation;
        Rec.PropertyNo := GcPropertyNo;
        Rec.PropertyLineNo := GiPropertyLineNo;

        LiLineNumber := 1;
        GrEmplControl.Reset;
        GrEmplControl.SetRange(GrEmplControl."Employee No.", Rec."Employee No.");
        if GrEmplControl.FindLast then begin
            LiLineNumber := GrEmplControl."Line No." + 1;
        end;
        Rec."Line No." := LiLineNumber;
        if Rec.DateOfEntry = 0D then begin
            Rec.DateOfEntry := Today;
        end;
    end;

    trigger OnModifyRecord(): Boolean
    var
        LoRelatedInformation: Option " ",Job,Position,"Function",Title,Profession,Denomination,"Special Skill/Project","Equipment/Payment in Kind","Individual Perspective",Education,Qualification,Certificate,Activity,Institute,Contract,"Status History",Attachment,Template,"Assessment Level",Task,Location,Language,"Professional Experience","Working Program",Favourites,Membership,Award,"General Info Type","Budget/Compensation",Reason,Interview,"General Info",Dimension,"Employee Relation Matrix","Competence-Group","Goal-Group","Potential-Group",All,"Job Matrix";
        LbExit: Boolean;
    begin
        LbExit := false;
        if UpperCase(UserId) <> '' then begin
            GrUserLineTM.Reset;
            GrUserLineTM.SetRange(GrUserLineTM."User No.", UpperCase(UserId));
            if GrUserLineTM.Find('-') then begin
                if GrUserLineTM.EmplBudgetCompensation <> GrUserLineTM.EmplBudgetCompensation::"read/write" then begin
                    if GoRelatedInformation = GoRelatedInformation::"Budget/Compensation" then begin
                        LbExit := true;
                    end;
                end;
            end;
        end;
        if LbExit then begin
            Error(TgError997);
        end;

        if (GoRelatedInformation = 0) or (GcPropertyNo = '') or (GiPropertyLineNo = 0) then begin
            Error(TgError052);
        end;
        Rec.ProcessingType := Rec.ProcessingType::"Employee Property";
        Rec.PropertyType := GoRelatedInformation;
        Rec.PropertyNo := GcPropertyNo;
        Rec.PropertyLineNo := GiPropertyLineNo;

        if Rec.DateOfEntry = 0D then begin
            Rec.DateOfEntry := Today;
        end;
    end;

    trigger OnOpenPage()
    var
        LiLineNumber: Integer;
        LbFlag: Boolean;
        LiI: Integer;
        LoProcessingType: Option " ","Employee Competence/Goal/Potential/Property","Employee Dimension","Employee Relation Matrix","Employee Property";
        LoDimensionRefEmployeeTableOpt: Option " ",Company,Department,"Organization Unit 1","Organization Unit 2","Organization Unit 3","Organization Unit 4","Organization Unit 5","Organization Unit 6","Organization Unit 7","Organization Unit 8","Organization Unit 9","Organization Unit 10";
        LoPropertyType: Option " ",Job,Position,"Function",Title,Profession,Denomination,"Special Skill/Project","Equipment/Payment in Kind","Individual Perspective",Education,Qualification,Certificate,Activity,Institute,Contract,"Status History",Attachment,Template,"Assessment Level",Task,Location,Language,"Professional Experience","Working Program",Favourites,Membership,Award,"General Info Type","Budget/Compensation",Reason,Interview,"General Info";
        LtText: Text[1024];
    begin
        GrSetupTM.Get('1');

        Rec.Reset;
        if (GrSetupTM.SortingEmployeeControl = 0) or
           (GrSetupTM.SortingEmployeeControl = GrSetupTM.SortingEmployeeControl::Ascending) then begin
            if (GoRelatedInformation = GoRelatedInformation::Dimension) or
               (GoRelatedInformation = GoRelatedInformation::All) then begin
                Rec.SetCurrentKey(Rec."Employee No.", Rec.ProcessingType, Rec.PropertyType,
                  Rec.DimensionRefEmployeeTableOpt, Rec."Line No.");
            end else begin
                Rec.SetCurrentKey(Rec."Employee No.", Rec.ProcessingType, Rec.PropertyType, Rec."Line No.");
            end;
        end else begin
            if GrSetupTM.SortingEmployeeControl = GrSetupTM.SortingEmployeeControl::Descending then begin
                if (GoRelatedInformation = GoRelatedInformation::Dimension) or
                   (GoRelatedInformation = GoRelatedInformation::All) then begin
                    Rec.SetCurrentKey(Rec."Employee No.", Rec.ProcessingType, Rec.PropertyType,
                      Rec.DimensionRefEmployeeTableOpt, Rec.InternalDescendingLineNo);
                end else begin
                    Rec.SetCurrentKey(Rec."Employee No.", Rec.ProcessingType, Rec.PropertyType, Rec.InternalDescendingLineNo);
                end;
            end else begin
                if GrSetupTM.SortingEmployeeControl = GrSetupTM.SortingEmployeeControl::"Date Ascending" then begin
                    if (GoRelatedInformation = GoRelatedInformation::Dimension) or
                       (GoRelatedInformation = GoRelatedInformation::All) then begin
                        Rec.SetCurrentKey(Rec."Employee No.", Rec.ProcessingType, Rec.PropertyType,
                          Rec.DimensionRefEmployeeTableOpt, Rec.DimensionFromDate, Rec."Line No.");
                    end else begin
                        Rec.SetCurrentKey(Rec."Employee No.", Rec.ProcessingType, Rec.PropertyType,
                          Rec.DimensionFromDate, Rec."Line No.");
                    end;
                end else begin
                    if GrSetupTM.SortingEmployeeControl = GrSetupTM.SortingEmployeeControl::"Date Descending" then begin
                        if GoRelatedInformation = GoRelatedInformation::All then begin
                            Rec.SetCurrentKey(Rec."Employee No.", Rec.ProcessingType, Rec.PropertyType,
                              Rec.DimensionRefEmployeeTableOpt, Rec.InternalDescendingLineNo);
                        end else begin
                            if GoRelatedInformation = GoRelatedInformation::Dimension then begin
                                Rec.SetCurrentKey(Rec."Employee No.", Rec.ProcessingType, Rec.PropertyType,
                                  Rec.DimensionRefEmployeeTableOpt, Rec.DimensionFromDate, Rec."Line No.");
                            end else begin
                                Rec.SetCurrentKey(Rec."Employee No.", Rec.ProcessingType, Rec.PropertyType,
                                  Rec.DimensionFromDate, Rec."Line No.");
                            end;
                            Rec.Ascending(false);
                        end;
                    end;
                end;
            end;
        end;
    end;

    var
        GfEmployeeList1TM: Page "EmployeeList1/TM";
        GfEmployeeCard: Page "EmployeeCard/TM";
        GfDimCodeList: Page "DimensionCodeList/TM";
        GfDimValueList: Page "DimensionValueList/TM";
        GfPropertyList: Page "PropertyList/TM";
        GfEmployeeControlCard: Page "EmployeeControlCard/TM";
        GuStdServices: Codeunit "StandardServices/T";
        GuApplServices: Codeunit "ApplicationServices/TM";
        Gu3TAutoMgt: Codeunit "File Management";
        GrBLOBRef: Record TempBlob;
        GrEmployee: Record "Employee/T";
        GrSetupTM: Record "TempVisionSetup/TM";
        GrUserLineTM: Record "UserLine/TM";
        GrDimCode: Record "DimensionCode/TM";
        GrDimCGP: Record "DimensionValue/TM";
        GrCGPGroup: Record "CompGoalPotGroup/TM";
        GrProperty: Record "Property/TM";
        GrProperty1: Record "Property/TM";
        GrEmplControl: Record "EmployeeControl/TM";
        GrEmplControl1: Record "EmployeeControl/TM";
        GrEmplControlAdditive: Record "EmployeeControlAdditive/TM";
        GrEmplControlAdditive1: Record "EmployeeControlAdditive/TM";
        GoRelatedInformation: Option " ",Job,Position,"Function",Title,Profession,Denomination,"Special Skill/Project","Equipment/Payment in Kind","Individual Perspective",Education,Qualification,Certificate,Activity,Institute,Contract,"Status History",Attachment,Template,"Assessment Level",Task,Location,Language,"Professional Experience","Working Program",Favourites,Membership,Award,"General Info Type","Budget/Compensation",Reason,Interview,"General Info",Dimension,"Employee Relation Matrix","Competence-Group","Goal-Group","Potential-Group","Property-Group",All,"Job Matrix";
        GoRelatedInformation1: Option " ",Job,Position,"Function",Title,Profession,Denomination,"Special Skill/Project","Equipment/Payment in Kind","Individual Perspective",Education,Qualification,Certificate,Activity,Institute,Contract,"Status History",Attachment,Template,"Assessment Level",Task,Location,Language,"Professional Experience","Working Program",Favourites,Membership,Award,"General Info Type","Budget/Compensation",Reason,Interview,"General Info",Dimension,"Employee Relation Matrix","Competence-Group","Goal-Group","Potential-Group","Property-Group",All,"Job Matrix";
        GcEmplNo: Code[20];
        GcPropertyNo: Code[20];
        GiPropertyLineNo: Integer;
        TgError008: Label 'The Employee already has been assigned';
        TgError050: Label 'Employee-No. invalid';
        TgError051: Label 'Record contains no exportable file!';
        TgError052: Label 'Property invalid';
        TgError105: Label 'Selection invalid';
        TgError106: Label 'Invalid Record';
        TgError107: Label 'Selection invalid';
        TgError108: Label 'It is not allowed to modify this property at this point';
        TgError997: Label 'Modifying this property not allowed for this user';
        TgError998: Label 'Date invalid';
        GbAccessLinkedPrograms: Boolean;

    [Scope('Internal')]
    procedure Def(PcPropertyNo: Code[20]; PiPropertyLineNo: Integer; PoRelatedInformation: Option " ",Job,Position,"Function",Title,Profession,Denomination,"Special Skill/Project","Equipment/Payment in Kind","Individual Perspective",Education,Qualification,Certificate,Activity,Institute,Contract,"Status History",Attachment,Template,"Assessment Level",Task,Location,Language,"Professional Experience","Working Program",Favourites,Membership,Award,"General Info Type","Budget/Compensation",Reason,Interview,"General Info",Dimension,"Employee Relation Matrix","Competence-Group","Goal-Group","Potential-Group","Property-Group",All,"Job Matrix"; PbAccessLinkedPrograms: Boolean)
    begin
        GcPropertyNo := PcPropertyNo;
        GiPropertyLineNo := PiPropertyLineNo;
        GoRelatedInformation := PoRelatedInformation;
        GbAccessLinkedPrograms := PbAccessLinkedPrograms;
    end;
}

