pageextension 50489 HISpageextension50489 extends "EmployeeApplicationSelect/TM"
{

    //Unsupported feature: Property Insertion (ApplicationArea) on ""EmployeeApplicationSelect/TM"(Page 5056718)".


    //Unsupported feature: Property Insertion (UsageCategory) on ""EmployeeApplicationSelect/TM"(Page 5056718)".

    layout
    {
        modify(AttachmentExisting)
        {
            ApplicationArea = All;
        }
        modify("Employee No.")
        {
            ApplicationArea = All;
        }
        modify("Line No.")
        {
            ApplicationArea = All;
        }
        modify(Applicant)
        {
            ApplicationArea = All;
        }
        modify(ProcessingStatus)
        {
            ApplicationArea = All;
        }
        modify(ApplicationProcessNo)
        {
            ApplicationArea = All;
        }
        modify(ApplicationProcessDescription)
        {
            ApplicationArea = All;
        }
        modify(EntryDate)
        {
            ApplicationArea = All;
        }
        modify(CurrentProcessingStatus)
        {
            ApplicationArea = All;
        }
        modify(WhereIsTheProcessEmplGrpNo)
        {
            ApplicationArea = All;
        }
        modify(WhereIsTheProcessEmplGrpDescr)
        {

            //Unsupported feature: Property Modification (ImplicitType) on "WhereIsTheProcessEmplGrpDescr(Control 1000000013)".

            ApplicationArea = All;
        }
        modify(WhereIsTheProcessFromWhen)
        {
            ApplicationArea = All;
        }
        modify(Type)
        {
            ApplicationArea = All;
        }
        modify(JobAdvertNo)
        {
            ApplicationArea = All;
        }
        modify(JobAdvertLineNo)
        {
            ApplicationArea = All;
        }
        modify(JobAdvertDescr)
        {
            ApplicationArea = All;
        }
        modify(SpeculativeJobDescrNo)
        {
            ApplicationArea = All;
        }
        modify(SpeculativeJobDescrLineNo)
        {
            ApplicationArea = All;
        }
        modify(SpeculativeJobDescrDescr)
        {
            ApplicationArea = All;
        }
        modify(OurInterestEngAssLevelDescr)
        {
            ApplicationArea = All;
        }
        modify(CurrentEmplStatus)
        {
            ApplicationArea = All;
        }
        modify(Specialist)
        {
            ApplicationArea = All;
        }
        modify(AptitudeDegreeAssLevelDescr)
        {
            ApplicationArea = All;
        }
        modify(DimensionCode)
        {
            ApplicationArea = All;
        }
        modify(DimensionValue)
        {
            ApplicationArea = All;
        }
        modify(DimensionValueDescription)
        {
            ApplicationArea = All;
        }
        modify(WorkflowNo)
        {
            ApplicationArea = All;
        }
        modify(WorkflowDescr)
        {
            ApplicationArea = All;
        }
        modify(Comment)
        {
            ApplicationArea = All;
        }
        modify(DateReminder)
        {
            ApplicationArea = All;
        }
        modify(DeciderEngagementEmplNo)
        {
            ApplicationArea = All;
        }
        modify(DeciderEngagementEmplName)
        {
            ApplicationArea = All;
        }
        modify(DeciderRejectionEmplNo)
        {
            ApplicationArea = All;
        }
        modify(DeciderRejectionEmplName)
        {
            ApplicationArea = All;
        }
        modify(RejectionByApplicant)
        {
            ApplicationArea = All;
        }
        modify(ProcessFinished)
        {
            ApplicationArea = All;
        }
        modify(EmployeeGroupAuthorization)
        {
            ApplicationArea = All;
        }
        addafter(WhereIsTheProcessEmplGrpDescr)
        {
            field(HISWhereIsTheProcessEmplName; WhereIsTheProcessEmplName)
            {
                ApplicationArea = All;
                Caption = 'WhereIsTheProcessEmplName';
            }
        }
    }
    actions
    {
        modify("<Action1113500003>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action1113500106>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action1113500004>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action1113500005>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action1113500007>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action1113500008>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action1113500009>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action1113500000>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action1113500002>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action1113500047>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action111135001>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action111135002>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action111135003>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action111135004>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action111135005>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action111135006>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action21135001061>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action211135001532>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action21113500154>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action21113500156>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action21113500157>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action21113500158>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action21113500159>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action21113500150>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action21113500151>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action21113500152>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action211135001>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action211135002>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action211135003>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action211135004>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action211135005>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action211135006>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action2111350368>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action2111350369>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
    }

    var
        GuStdServices: Codeunit "StandardServices/T";

    var
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;

    var
        TgError999: Label 'Modifying not allowed for this user';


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
        GuApplServices.TMUserAccessCheck('P5056718');

        GrSetupTM.Get('1');

        #5..106
            if GtDynFilter <> '' then begin
              Rec.SetFilter(Rec.EmployeeGroupAuthorization,GtDynFilter);
            end else begin
              Rec.SetFilter(Rec."Employee No.",'');
            end;
            FilterGroup(0);
          end else begin
        #114..124
        if (GrSetupTM.ApplicationAccessEmployeeGroup) and (GrUserLineTM.ApplicationFullAccess) then begin
          Rec.Reset;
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
        #2..109
              Rec.SetFilter(Rec."Employee No.",'SYSTEM_TM');
        #111..127
        */
        //end;
}

