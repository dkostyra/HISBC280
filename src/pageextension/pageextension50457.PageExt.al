pageextension 50457 HISpageextension50457 extends "JobAdvertiseList/TM"
{

    //Unsupported feature: Property Modification (ModifyAllowed) on ""JobAdvertiseList/TM"(Page 5056501)".


    //Unsupported feature: Property Insertion (ApplicationArea) on ""JobAdvertiseList/TM"(Page 5056501)".


    //Unsupported feature: Property Insertion (UsageCategory) on ""JobAdvertiseList/TM"(Page 5056501)".

    layout
    {
        modify("No.")
        {
            ApplicationArea = All;
        }
        modify("Line No.")
        {
            ApplicationArea = All;
        }
        modify(Description1)
        {
            ApplicationArea = All;
        }
        modify(Description2)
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
        modify(DimensionFromDate)
        {
            ApplicationArea = All;
        }
        modify(DimensionToDate)
        {
            ApplicationArea = All;
        }
        modify(Type)
        {
            ApplicationArea = All;
        }
        modify(WithArchivedAppl)
        {
            ApplicationArea = All;
        }
        modify(PeriodFromDate)
        {
            ApplicationArea = All;
        }
        modify(PeriodToDate)
        {
            ApplicationArea = All;
        }
        modify(EmploymentFromDate)
        {
            ApplicationArea = All;
        }
        modify(EmploymentToDate)
        {
            ApplicationArea = All;
        }
        modify(JobNo)
        {
            ApplicationArea = All;
        }
        modify(JobLineNo)
        {
            ApplicationArea = All;
        }
        modify(JobDescr)
        {
            ApplicationArea = All;
        }
        modify(PlaceNo)
        {
            ApplicationArea = All;
        }
        modify(PlaceLineNo)
        {
            ApplicationArea = All;
        }
        modify(PlaceDescr)
        {
            ApplicationArea = All;
        }
        modify(PlaceCosts)
        {
            ApplicationArea = All;
        }
        modify(SumCostsAdvertisement)
        {
            ApplicationArea = All;
        }
        modify(ReceivedApplications)
        {
            ApplicationArea = All;
        }
        modify(CostsperApplication)
        {
            ApplicationArea = All;
        }
    }
    var
        GuStdServices: Codeunit "StandardServices/T";

    var
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;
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
        GuApplServices.TMUserAccessCheck('P5056501');

        GrSetupTM.Get('1');

        #5..26
            end;
          until GrJobAdvert.Next = 0;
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
        #2..29
        */
        //end;
}

