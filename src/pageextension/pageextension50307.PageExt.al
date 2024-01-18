pageextension 50307 HISpageextension50307 extends "CRK Entry Part Account Sub"
{
    // #1..31
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-23  stw     217          New Action "Reisepauschalen"
    layout
    {
        modify("Travel-Type")
        {
            ShowMandatory = TravelTypeMandatory;
        }
        modify("Expenses Group")
        {
            ShowMandatory = ExpensesGroupMandatory;
        }
        modify(Destination)
        {
            ShowMandatory = DestinationMandatory;
        }
        modify("Travel-Purpose")
        {
            ShowMandatory = PurposeMandatory;
        }
        modify("Main Travel Instrument")
        {
            ShowMandatory = MeansMandatory;
        }
        modify("Shortcut Dimension 1 Code")
        {
            ShowMandatory = SC1Mandatory;
        }
        modify("Shortcut Dimension 2 Code")
        {
            ShowMandatory = SC2Mandatory;
        }
        modify("Job No./Customer")
        {
            ShowMandatory = JobMandatory;
        }
        modify("Job Task Code")
        {
            ShowMandatory = JobTaskMandatory;
        }
        modify("Job Line Type")
        {
            ShowMandatory = JobLineTypeMandatory;
        }
        modify(Kilometers)
        {
            ShowMandatory = KilometerMandatory;
        }
        modify("Reason Code")
        {
            ShowMandatory = ReasonCodeMandatory;
        }
        modify("Resource No.")
        {
            ShowMandatory = ResourceMandatory;
        }
        modify("Proposed Payment")
        {
            Editable = false;
        }
    }
    actions
    {

        //Unsupported feature: Property Modification (Name) on ""Travel Request"(Action 1907798404)".


        //Unsupported feature: Property Modification (Name) on ""Edit Travel"(Action 1906352004)".


        //Unsupported feature: Property Modification (Name) on ""<Action1901741704>"(Action 1901741704)".


        //Unsupported feature: Property Modification (Name) on ""Travel Course"(Action 1904905604)".


        //Unsupported feature: Property Modification (Name) on ""Staff Car"(Action 1113400011)".

        modify(Documents)
        {

            //Unsupported feature: Property Modification (ActionType) on "Documents(Action 1113400049)".


            //Unsupported feature: Property Modification (Name) on "Documents(Action 1113400049)".

            Caption = 'Recalculation meal deduction';
            Visible = RecalcMealDeductionVisible;

            //Unsupported feature: Property Modification (Image) on "Documents(Action 1113400049)".

            ToolTip = 'Recalculation of the meal deductions for all travels recorded on a date. The departure date of the line you are currently standing on is used as the date.';
            ApplicationArea = All;
        }
        modify("Dokument hochladen")
        {

            //Unsupported feature: Property Modification (Name) on ""Dokument hochladen"(Action 1113400033)".

            Caption = 'Show Document';

            //Unsupported feature: Property Modification (Image) on ""Dokument hochladen"(Action 1113400033)".

            Enabled = OneDocumentAvailable;
        }
        modify("Dokument anzeigen")
        {

            //Unsupported feature: Property Modification (Name) on ""Dokument anzeigen"(Action 1113400032)".

            Caption = 'Upload Document';

            //Unsupported feature: Property Modification (Image) on ""Dokument anzeigen"(Action 1113400032)".

        }
        modify("Dokument löschen")
        {

            //Unsupported feature: Property Modification (Name) on ""Dokument löschen"(Action 1113400031)".

            Caption = 'Manage Documents';

            //Unsupported feature: Property Modification (Image) on ""Dokument löschen"(Action 1113400031)".

        }
        modify(ManageDocuments)
        {

            //Unsupported feature: Property Modification (Name) on "ManageDocuments(Action 1113400029)".

            Caption = 'Delete Document';

            //Unsupported feature: Property Modification (Image) on "ManageDocuments(Action 1113400029)".

            Enabled = OneDocumentAvailable;
        }


        //Unsupported feature: Code Modification on ""Travel Request"(Action 1907798404).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        RequestOfficialJourney;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        RequestOfficialJourney();
        CurrPage.Update();
        */
        //end;


        //Unsupported feature: Code Modification on ""Staff Car"(Action 1113400011).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        AssignStaffCar();
        Rec.Get("Account No.","Part Account No.");
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        Rec.AssignStaffCar();
        Rec.Get("Account No.","Part Account No.");
        */
        //end;


        //Unsupported feature: Code Modification on "Dimensions(Action 1906691304).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        ShowDimensions;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        Rec.ShowDimensions;
        */
        //end;


        //Unsupported feature: Code Insertion on "RecalcMealDeduction(Action 1113400049)".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //begin
        /*
        PartAccountHooks.RecalculateMealDeductionSameDay(Rec);
        */
        //end;


        //Unsupported feature: Code Modification on ""Dokument hochladen"(Action 1113400033).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        DocScanHook.LoadDocumentPartAcc(Rec);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        DocScanHook.ShowDocumentPartAcc(Rec);
        */
        //end;


        //Unsupported feature: Code Modification on ""Dokument anzeigen"(Action 1113400032).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        DocScanHook.ShowDocumentPartAcc(Rec);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        DocScanHook.LoadDocumentPartAcc(Rec);
        */
        //end;

        //Unsupported feature: Property Deletion (Enabled) on ""Dokument anzeigen"(Action 1113400032)".



        //Unsupported feature: Code Modification on ""Dokument löschen"(Action 1113400031).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        DocScanHook.DeleteDocumentPartAcc(Rec);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        Rec.DrillDownNoOfDocuments();
        */
        //end;

        //Unsupported feature: Property Deletion (Enabled) on ""Dokument löschen"(Action 1113400031)".



        //Unsupported feature: Code Modification on "ManageDocuments(Action 1113400029).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        Rec.DrillDownNoOfDocuments();
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        DocScanHook.DeleteDocumentPartAcc(Rec);
        */
        //end;
        addafter("Staff Car")
        {
            group(HISDocuments)
            {
                Caption = 'Documents';
                Image = ElectronicDoc;
                Visible = NOT ScanDocumentVisible;
            }
        }
        addafter(ActionVoucherLines)
        {
            action(HISKVS_TravelExpenseFixRate_Freilei)
            {
                Caption = 'Travel Expense fixed rate Freileitung';
                Description = 'KVS New';
                Image = Travel;

                trigger OnAction()
                var
                    _KVSLoc_: Boolean;
                    CRKSetupLoc: Record "CRK Setup";
                    TravelExpensesMgtLoc: Codeunit "Travel Expenses Mgt.";
                begin
                    // START KVS001.stw
                    CRKSetupLoc.Get;
                    if CRKSetupLoc."Travel-Type Freileitung" <> Rec."Travel-Type" then begin
                        Error(C_KVS_TravelTypeErr, CRKSetupLoc."Travel-Type Freileitung");
                    end else begin
                        TravelExpensesMgtLoc.TEFixRates(Rec);
                    end;
                    // STOP KVS001.stw
                end;
            }
        }
        moveafter(EditTravelByWizard; "Travel Course")
        moveafter(TravelCourse; HotelAndMeals)
        moveafter(VoucherEntry; "Staff Car")
        moveafter(StaffCar; "Dokument anzeigen")
        moveafter("Dokument hochladen"; "Dokument hochladen")
        moveafter("Dokument anzeigen"; ManageDocuments)
        moveafter("Dokument löschen"; "Dokument löschen")
    }

    var
        SC1Mandatory: Boolean;

    var
        SC2Mandatory: Boolean;

    var
        JobMandatory: Boolean;

    var
        JobTaskMandatory: Boolean;

    var
        JobLineTypeMandatory: Boolean;

    var
        DestinationMandatory: Boolean;

    var
        TravelTypeMandatory: Boolean;

    var
        PurposeMandatory: Boolean;

    var
        ExpensesGroupMandatory: Boolean;

    var
        ResourceMandatory: Boolean;

    var
        KilometerMandatory: Boolean;

    var
        MeansMandatory: Boolean;

    var
        ReasonCodeMandatory: Boolean;

    var
        RecalcMealDeductionVisible: Boolean;
        C_KVS_TravelTypeErr: Label 'This function is only available for travel-type %1.';


        //Unsupported feature: Code Modification on "SetActionVisibilities(PROCEDURE 1113400010)".

        //procedure SetActionVisibilities();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        lSetup.Get;
        JobIndependentVisible := lSetup.ApprovalByJobManager;

        #4..11
        CommentsVisible := lSetup."Comments Unvisible";
        DimensionsVisible := lSetup."Dimensions Unvisible";
        ScanDocumentVisible := lSetup."Scan Document Unvisible";

        PageManagement.SetFieldVisibilities(DATABASE::"CRK Part Account",FieldNo("Shortcut Dimension 1 Code"),SC1Visible,SC1Editable);
        PageManagement.SetFieldVisibilities(DATABASE::"CRK Part Account",FieldNo("Shortcut Dimension 2 Code"),SC2Visible,SC2Editable);
        #18..26
        PageManagement.SetFieldVisibilities(DATABASE::"CRK Part Account",FieldNo(Kilometers),KilometerVisible,KilometerEditable);
        PageManagement.SetFieldVisibilities(DATABASE::"CRK Part Account",FieldNo("Main Travel Instrument"),MeansVisible,MeansEditable);

        JobEditableMaster := JobEditable;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..14
        RecalcMealDeductionVisible := not lSetup.ReCalcMealDeductionUnvisible;
        #15..29
        PageManagement.SetFieldShowMandatory(DATABASE::"CRK Part Account",FieldNo("Shortcut Dimension 1 Code"),SC1Mandatory);
        PageManagement.SetFieldShowMandatory(DATABASE::"CRK Part Account",FieldNo("Shortcut Dimension 2 Code"),SC2Mandatory);
        PageManagement.SetFieldShowMandatory(DATABASE::"CRK Part Account",FieldNo("Job No./Customer"),JobMandatory);
        PageManagement.SetFieldShowMandatory(DATABASE::"CRK Part Account",FieldNo("Travel-Type"),TravelTypeMandatory);
        PageManagement.SetFieldShowMandatory(DATABASE::"CRK Part Account",FieldNo("Job Task Code"),JobTaskMandatory);
        PageManagement.SetFieldShowMandatory(DATABASE::"CRK Part Account",FieldNo("Job Line Type"),JobLineTypeMandatory);
        PageManagement.SetFieldShowMandatory(DATABASE::"CRK Part Account",FieldNo("Reason Code"),ReasonCodeMandatory);
        PageManagement.SetFieldShowMandatory(DATABASE::"CRK Part Account",FieldNo("Expenses Group"),ExpensesGroupMandatory);
        PageManagement.SetFieldShowMandatory(DATABASE::"CRK Part Account",FieldNo("Resource No."),ResourceMandatory);
        PageManagement.SetFieldShowMandatory(DATABASE::"CRK Part Account",FieldNo(Destination),DestinationMandatory);
        PageManagement.SetFieldShowMandatory(DATABASE::"CRK Part Account",FieldNo("Travel-Purpose"),PurposeMandatory);
        PageManagement.SetFieldShowMandatory(DATABASE::"CRK Part Account",FieldNo(Kilometers),KilometerMandatory);
        PageManagement.SetFieldShowMandatory(DATABASE::"CRK Part Account",FieldNo("Main Travel Instrument"),MeansMandatory);

        JobEditableMaster := JobEditable;
        */
        //end;
}

