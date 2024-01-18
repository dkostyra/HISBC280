pageextension 50466 HISpageextension50466 extends "JobDescriptionCard/TM"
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
        modify(Description2)
        {
            ApplicationArea = All;
        }
        modify(JobGroup)
        {
            ApplicationArea = All;
        }
        modify(RefJobGroupNo)
        {
            ApplicationArea = All;
        }
        modify(RefJobGroupLineNo)
        {
            ApplicationArea = All;
        }
        modify(RefJobGroupDescr)
        {
            ApplicationArea = All;
        }
        modify(NumOfResourcesAssignedActive)
        {
            ApplicationArea = All;
        }
        modify(NumOfResourcesAssignedTotal)
        {
            ApplicationArea = All;
        }
        modify(NumOfResourcesRequired)
        {
            ApplicationArea = All;
        }
        modify(NumOfResourcesBalance)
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
        modify(PositionNo)
        {
            ApplicationArea = All;
        }
        modify(PositionLineNo)
        {
            ApplicationArea = All;
        }
        modify(PositionDescr)
        {
            ApplicationArea = All;
        }
        modify(FunctionNo)
        {
            ApplicationArea = All;
        }
        modify(FunctionLineNo)
        {
            ApplicationArea = All;
        }
        modify(FunctionDescr)
        {
            ApplicationArea = All;
        }
        modify(PointsTotal)
        {

            //Unsupported feature: Property Modification (SourceExpr) on "PointsTotal(Control 1000000010)".


            //Unsupported feature: Property Modification (ImplicitType) on "PointsTotal(Control 1000000010)".

            ApplicationArea = All;
        }
        modify(PaymentGroup)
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
        modify(EmployeeControlSub)
        {
            ApplicationArea = All;
        }
        modify("Target Competence/Goal/Potential")
        {

            //Unsupported feature: Property Modification (Name) on ""Target Competence/Goal/Potential"(Control 1000000003)".

            ApplicationArea = All;
        }
        modify("<JobDescrPropGroupSub/TM>")
        {

            //Unsupported feature: Property Modification (Name) on ""<JobDescrPropGroupSub/TM>"(Control 1000000005)".

            ApplicationArea = All;
        }
        modify(JobDescrCGPGroupList)
        {
            Visible = false;
        }
        modify(JobDescrPropGroupList)
        {
            Visible = false;
        }
    }
    actions
    {
        modify("<Action4511113500180>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action4511113500181>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action1000000002>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action1000000001>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action4511113500184>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action16>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }

        //Unsupported feature: Code Modification on ""<Action16>"(Action 1113500093).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if Confirm(TgText002,false) then begin
          if (Rec."No." <> '') and (Rec."Line No." <> 0) then begin
            Clear(GfCopyTo);
        #4..25
                    GrJobCGPGroup1.SetRange(GrJobCGPGroup1.JobDescriptionNo,GfCopyTo.CopyBack);
                    GrJobCGPGroup1.SetRange(GrJobCGPGroup1.JobDescriptionLineNo,Rec."Line No.");
                    if GrJobCGPGroup1.Find('-') then begin
                      repeat
                        GrJobCGPGroup1.DeleteAll;
                      until GrJobCGPGroup1.Next = 0;
                    end;
                    GrJobCGPGroupLine1.Reset;
                    GrJobCGPGroupLine1.SetRange(GrJobCGPGroupLine1.JobDescriptionNo,GfCopyTo.CopyBack);
                    GrJobCGPGroupLine1.SetRange(GrJobCGPGroupLine1.JobDescriptionLineNo,Rec."Line No.");
                    if GrJobCGPGroupLine1.Find('-') then begin
                      repeat
                        GrJobCGPGroupLine1.DeleteAll;
                      until GrJobCGPGroupLine1.Next = 0;
                    end;
                    GrJobCGPGroup.Reset;
                    GrJobCGPGroup.SetRange(GrJobCGPGroup.JobDescriptionNo,Rec."No.");
        #43..63
                    GrJobPropGroup1.SetRange(GrJobPropGroup1.JobDescriptionNo,GfCopyTo.CopyBack);
                    GrJobPropGroup1.SetRange(GrJobPropGroup1.JobDescriptionLineNo,Rec."Line No.");
                    if GrJobPropGroup1.Find('-') then begin
                      repeat
                        GrJobPropGroup1.DeleteAll;
                      until GrJobPropGroup1.Next = 0;
                    end;
                    GrJobPropGroupLine1.Reset;
                    GrJobPropGroupLine1.SetRange(GrJobPropGroupLine1.JobDescriptionNo,GfCopyTo.CopyBack);
                    GrJobPropGroupLine1.SetRange(GrJobPropGroupLine1.JobDescriptionLineNo,Rec."Line No.");
                    if GrJobPropGroupLine1.Find('-') then begin
                      repeat
                        GrJobPropGroupLine1.DeleteAll;
                      until GrJobPropGroupLine1.Next = 0;
                    end;
                    GrJobPropGroup.Reset;
                    GrJobPropGroup.SetRange(GrJobPropGroup.JobDescriptionNo,Rec."No.");
        #81..108
            end;
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..28
                      GrJobCGPGroup1.DeleteAll;
        #32..36
                      GrJobCGPGroupLine1.DeleteAll;
        #40..66
                      GrJobPropGroup1.DeleteAll;
        #70..74
                      GrJobPropGroupLine1.DeleteAll;
        #78..111
        */
        //end;
        modify("<Action66>")
        {
            Visible = false;
        }
    }

    var
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;

    var
        TgError999: Label 'Modifying not allowed for this user';


        //Unsupported feature: Code Modification on "OnAfterGetRecord".

        //trigger OnAfterGetRecord()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        Rec.NumOfResourcesAssignedTotal := 0;
        Rec.NumOfResourcesAssignedActive := 0;
        Rec.NumOfResourcesBalance := 0;
        #4..56
        GrProperty.SetFilter(GrProperty.AssessmentMaxValueMarking,'>=%1',GiPoints);
        if GrProperty.Find('-') then begin
          GtPaymentGroup := GrProperty.PropertyDescription;
          GtPoints := Format(GiPoints);
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..59
        end;
        */
        //end;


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
        GuApplServices.TMUserAccessCheck('P5056510');

        GrSetupTM.Get('1');

        #5..13
          GrProperty.SetRange(GrProperty.AssessmentLevelSource,GrProperty.AssessmentLevelSource::Standard);
          GiAssessmentCount := GrProperty.Count;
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
        #2..16
        */
        //end;
}

