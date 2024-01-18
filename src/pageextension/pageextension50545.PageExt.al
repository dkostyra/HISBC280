pageextension 50545 HISpageextension50545 extends "JobDescrPropGroupList/TM"
{
    layout
    {
        modify(PropertyGroupNo)
        {
            ApplicationArea = All;
        }
        modify(PropertyGroupLineNo)
        {
            ApplicationArea = All;
        }
        modify(Description)
        {
            ApplicationArea = All;
        }
        modify(Description2)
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
    }
    actions
    {
        modify("<Action1113500165>")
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
        GuApplServices.TMUserAccessCheck('P5056774');

        GrSetupTM.Get('1');

        #5..9
          if Rec.Find('-') then;
          FilterGroup(0);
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
        #2..12
        */
        //end;


        //Unsupported feature: Code Modification on "FillJobPropGroupLine(PROCEDURE 1000000001)".

        //procedure FillJobPropGroupLine();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if (GrSetupTM.BeginOfCurrentPeriod <> 0D) and (GrSetupTM.EndOfCurrentPeriod <> 0D) then begin
          if Confirm(TgText003,false) then begin
            Rec.DimensionFromDate := GrSetupTM.BeginOfCurrentPeriod;
        #4..16
          GrJobPropGroup.SetRange(GrJobPropGroup.JobDescriptionNo,Rec.JobDescriptionNo);
          GrJobPropGroup.SetRange(GrJobPropGroup.JobDescriptionLineNo,Rec.JobDescriptionLineNo);
          GrJobPropGroup.SetRange(GrJobPropGroup.PropertyGroupNo,Rec.PropertyGroupNo);
          if GrJobPropGroup.Find('+') then begin
            Rec.PropertyGroupLineNo := GrJobPropGroup.PropertyGroupLineNo + 100;
          end;
        end;
        #24..26
        GrJobPropGroupLine.SetRange(GrJobPropGroupLine.PropertyGroupNo,Rec.PropertyGroupNo);
        GrJobPropGroupLine.SetRange(GrJobPropGroupLine.PropertyGroupLineNo,Rec.PropertyGroupLineNo);
        if GrJobPropGroupLine.Find('-') then begin
          repeat
            GrJobPropGroupLine.DeleteAll;
          until GrJobPropGroupLine.Next = 0;
        end;
        GrPropGroupLine.Reset;
        GrPropGroupLine.SetRange(GrPropGroupLine.PropertyGroupNo,Rec.PropertyGroupNo);
        #36..66
          until GrPropGroupLine.Next = 0;
        end;
        CurrPage.Update;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..19
          if GrJobPropGroup.FindLast then begin
        #21..29
          GrJobPropGroupLine.DeleteAll;
        #33..69
        */
        //end;
}

