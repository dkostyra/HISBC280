pageextension 50458 HISpageextension50458 extends "JobAdvertiseCard/TM"
{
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
        modify("Description 2")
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
        modify(PlaceNo1)
        {
            ApplicationArea = All;
        }
        modify(PlaceLineNo1)
        {
            ApplicationArea = All;
        }
        modify(PlaceDescr1)
        {
            ApplicationArea = All;
        }
        modify(PlaceCosts1)
        {
            ApplicationArea = All;
        }
        modify(PeriodFromDate1)
        {
            ApplicationArea = All;
        }
        modify(PeriodToDate1)
        {
            ApplicationArea = All;
        }
        modify(PlaceNo2)
        {
            ApplicationArea = All;
        }
        modify(PlaceLineNo2)
        {
            ApplicationArea = All;
        }
        modify(PlaceDescr2)
        {
            ApplicationArea = All;
        }
        modify(PlaceCosts2)
        {
            ApplicationArea = All;
        }
        modify(PeriodFromDate2)
        {
            ApplicationArea = All;
        }
        modify(PeriodToDate2)
        {
            ApplicationArea = All;
        }
        modify(PlaceNo3)
        {
            ApplicationArea = All;
        }
        modify(PlaceLineNo3)
        {
            ApplicationArea = All;
        }
        modify(PlaceDescr3)
        {
            ApplicationArea = All;
        }
        modify(PlaceCosts3)
        {
            ApplicationArea = All;
        }
        modify(PeriodFromDate3)
        {
            ApplicationArea = All;
        }
        modify(PeriodToDate3)
        {
            ApplicationArea = All;
        }
        modify(PlaceNo4)
        {
            ApplicationArea = All;
        }
        modify(PlaceLineNo4)
        {
            ApplicationArea = All;
        }
        modify(PlaceDescr4)
        {
            ApplicationArea = All;
        }
        modify(PlaceCosts4)
        {
            ApplicationArea = All;
        }
        modify(PeriodFromDate4)
        {
            ApplicationArea = All;
        }
        modify(PeriodToDate4)
        {
            ApplicationArea = All;
        }
        modify(PlaceNo5)
        {
            ApplicationArea = All;
        }
        modify(PlaceLineNo5)
        {
            ApplicationArea = All;
        }
        modify(PlaceDescr5)
        {
            ApplicationArea = All;
        }
        modify(PlaceCosts5)
        {
            ApplicationArea = All;
        }
        modify(PeriodFromDate5)
        {
            ApplicationArea = All;
        }
        modify(PeriodToDate5)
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
        modify(RecordDateModify)
        {
            ApplicationArea = All;
        }
        modify(RecordTimeModify)
        {
            ApplicationArea = All;
        }
        modify(RecordUserNoModify)
        {
            ApplicationArea = All;
        }
    }
    actions
    {
        modify("<Action20>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action16>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action1113500040>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }

        //Unsupported feature: Code Modification on ""<Action20>"(Action 1000000002).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GiRecordCounter := 0;
        GcUserID := UpperCase(UserId);
        if GcUserID = '' then
          GcUserID := '4711';

        GrVarRec.Reset;
        if GrVarRec.Find('-') then begin
          repeat
            GrVarRec.DeleteAll;
          until GrVarRec.Next = 0;
        end;

        GrEmplAppl.Reset;
        #14..20
        end else begin
          Message(TgText001);
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..7
          GrVarRec.DeleteAll;
        #11..23
        */
        //end;
    }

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
        GuApplServices.TMUserAccessCheck('P5056502');

        GrSetupTM.Get('1');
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

        GrSetupTM.Get('1');
        */
        //end;
}

