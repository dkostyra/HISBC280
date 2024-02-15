#pragma implicitwith disable
pageextension 50290 HISpageextension50290 extends "CRK Account Subform"
{
    Caption = 'TE-Account Subform';
    layout
    {
        // modify("Travel No.")
        // {
        //     ApplicationArea = ALL;
        // }
        // modify("Travel-Type")
        // {
        //     ApplicationArea = ALL;
        //     ShowMandatory = TravelTypeMandatory;
        // }
        // modify("Departure-Place")
        // {
        //     ApplicationArea = ALL;
        // }
        // modify(Destination)
        // {
        //     ApplicationArea = ALL;
        //     Visible = DestinationVisible;
        //     Editable = DestinationEditable;
        //     ShowMandatory = DestinationMandatory;
        // }
        // modify("Travel-Purpose")
        // {
        //     ApplicationArea = ALL;
        //     Visible = PurposeVisible;
        //     Editable = PurposeEditable;
        //     ShowMandatory = PurposeMandatory;
        // }
        // modify(Routing)
        // {
        //     ApplicationArea = ALL;
        // }
        // modify("Departure Date")
        // {
        //     ApplicationArea = ALL;
        // }
        // modify("Departure Time")
        // {
        //     ApplicationArea = ALL;
        // }
        // modify("Arrival Date")
        // {
        //     ApplicationArea = ALL;
        // }
        // modify("Arrival Time")
        // {
        //     ApplicationArea = ALL;
        // }
        // modify("Account Type")
        // {
        //     ApplicationArea = ALL;
        // }
        // modify("Delegation Y/N")
        // {
        //     ApplicationArea = ALL;
        // }
        // modify("Total Amount (LCY)")
        // {
        //     ApplicationArea = ALL;
        // }
        // modify("Shortcut Dimension 1 Code")
        // {
        //     ApplicationArea = ALL;
        //     Visible = SC1Visible;
        //     Editable = SC1Editable;
        //     ShowMandatory = SC1Mandatory;
        // }
        // modify("Shortcut Dimension 2 Code")
        // {
        //     ApplicationArea = ALL;
        //     Visible = SC2Visible;
        //     Editable = SC2Editable;
        //     ShowMandatory = SC2Mandatory;
        // }
        // modify("Cost Transfer To")
        // {
        //     ApplicationArea = ALL;
        // }
        // modify("Job No./Customer")
        // {
        //     ApplicationArea = ALL;
        //     Visible = JobVisible;
        //     Editable = JobEditable;
        //     ShowMandatory = JobMandatory;
        // }
        // modify("Job-Integration")
        // {
        //     ApplicationArea = ALL;
        // }
        // modify("Job Task Code")
        // {
        //     ApplicationArea = ALL;
        //     Visible = JobTaskVisible AND FALSE;
        //     Editable = JobTaskEditable;
        //     ShowMandatory = JobTaskMandatory;
        // }
        // modify("Job Line Type")
        // {
        //     ApplicationArea = ALL;
        //     Visible = JobLineTypeVisible;
        //     Editable = JobLineTypeEditable;
        //     ShowMandatory = JobLineTypeMandatory;
        // }
        // modify("Task Code")
        // {

        //     //Unsupported feature: Property Modification (Name) on ""Task Code"(Control 1113400016)".

        //     ApplicationArea = ALL;

        //     //Unsupported feature: Property Modification (SourceExpr) on ""Task Code"(Control 1113400016)".

        //     Visible = ReasonCodeVisible;
        //     Editable = ReasonCodeEditable;
        //     ShowMandatory = ReasonCodeMandatory;
        // }
        // modify("Phase Code")
        // {

        //     //Unsupported feature: Property Modification (Name) on ""Phase Code"(Control 1113400014)".

        //     ApplicationArea = ALL;

        //     //Unsupported feature: Property Modification (SourceExpr) on ""Phase Code"(Control 1113400014)".

        //     Visible = KilometerVisible;

        //     //Unsupported feature: Property Modification (ImplicitType) on ""Phase Code"(Control 1113400014)".

        //     Editable = KilometerEditable;
        //     ShowMandatory = KilometerMandatory;
        // }
        // modify(NoOfDocuments)
        // {
        //     ApplicationArea = ALL;
        // }
        // modify(HasSplitting)
        // {
        //     ApplicationArea = ALL;
        // }
        // modify(ChangeWarning)
        // {
        //     Visible = false;
        // }

        // //Unsupported feature: Property Deletion (ToolTipML) on ""Travel No."(Control 2)".


        // //Unsupported feature: Property Deletion (ToolTipML) on ""Travel-Type"(Control 1113400000)".


        // //Unsupported feature: Property Deletion (ToolTipML) on ""Departure-Place"(Control 1113400002)".


        // //Unsupported feature: Property Deletion (ToolTipML) on "Destination(Control 1113400004)".


        // //Unsupported feature: Property Deletion (ToolTipML) on ""Travel-Purpose"(Control 4)".


        // //Unsupported feature: Property Deletion (ToolTipML) on "Routing(Control 1113400006)".

        // modify("Country Code")
        // {
        //     Visible = false;
        // }

        //Unsupported feature: Property Deletion (ToolTipML) on ""Departure Date"(Control 6)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Departure Time"(Control 12)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Arrival Date"(Control 8)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Arrival Time"(Control 14)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Account Type"(Control 22)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Delegation Y/N"(Control 1113400008)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Total Amount (LCY)"(Control 10)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Shortcut Dimension 1 Code"(Control 1113400010)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Shortcut Dimension 2 Code"(Control 1113400012)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Job No./Customer"(Control 16)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Job-Integration"(Control 1113400007)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Job Task Code"(Control 1140000)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Job Line Type"(Control 1140002)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Task Code"(Control 1113400016)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Phase Code"(Control 1113400014)".

        addfirst(Control1)
        {
            field(HISChangeWarning; Rec.ChangeWarning)
            {
                ApplicationArea = ALL;
                Visible = false;
            }
        }
        addafter("Travel-Type")
        {
            field("HISCountry Code"; Rec."Country Code")
            {
                ApplicationArea = All;

                trigger OnValidate()
                begin
                    CurrPage.Update;
                end;
            }
            field("HISExpenses Group"; Rec."Expenses Group")
            {
                ApplicationArea = All;
                Editable = ExpensesGroupEditable;
                ShowMandatory = ExpensesGroupMandatory;
                Visible = ExpensesGroupVisible;

                trigger OnValidate()
                begin
                    CurrPage.Update
                end;
            }
            field(HISDeparture; Rec.Departure)
            {
                ApplicationArea = All;
                Visible = true;
            }
            field("HISDeparture-Place Code"; Rec."Departure-Place Code")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
        addafter("Departure-Place")
        {
            field("HISDestination Code"; Rec."Destination Code")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
        addafter(Destination)
        {
            field("HISPurpose Code"; Rec."Purpose Code")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
        addafter("Cost Transfer To")
        {
            field(HISJobIndependent; Rec.JobIndependent)
            {
                ApplicationArea = ALL;
                Visible = JobIndependentVisible;
            }
        }
        addafter("KVSPSATC Work Package Code")
        {
            field("HISTask Code"; Rec."Task Code")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISPhase Code"; Rec."Phase Code")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
        addafter("Task Code")
        {
            field("HISResource No."; Rec."Resource No.")
            {
                ApplicationArea = ALL;
                Editable = ResourceEditable;
                ShowMandatory = ResourceMandatory;
                Visible = ResourceVisible;
            }
            field("HISProposed Payment"; Rec."Proposed Payment")
            {
                ApplicationArea = All;
                Editable = false;
                Visible = false;
            }
        }
        // moveafter("Work Package Code"; "Step Code")
        // moveafter("Step Code"; "Phase Code")
    }
    actions
    {
        // modify("<Action1113400028>")
        // {
        //     Visible = NOT HotelAndMealsVisible;
        // }
        // modify("Travel Course")
        // {
        //     Visible = NOT TravelCourseVisible;
        // }
        // modify(Splitting)
        // {
        //     Visible = NOT SplittingVisible;
        // }
        // modify(CommentsAct)
        // {
        //     Visible = NOT CommentsVisible;
        // }
        // modify(Dimensions)
        // {
        //     Visible = NOT DimensionsVisible;
        // }
        // modify(Documents)
        // {

        //     //Unsupported feature: Property Modification (ActionType) on "Documents(Action 1113400021)".


        //     //Unsupported feature: Property Modification (Name) on "Documents(Action 1113400021)".

        //     Caption = 'Staff Car';
        //     Visible = NOT StaffCarVisible;

        //     //Unsupported feature: Property Modification (Image) on "Documents(Action 1113400021)".

        //     ApplicationArea = All;
        // }
        // modify("Dokument löschen")
        // {

        //     //Unsupported feature: Property Modification (Name) on ""Dokument löschen"(Action 1113400013)".

        //     Caption = 'Upload Document';

        //     //Unsupported feature: Property Modification (Image) on ""Dokument löschen"(Action 1113400013)".

        // }


        //Unsupported feature: Code Modification on ""<Action1901741704>"(Action 1113400003).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //This functionality was copied from page #5050290. Unsupported part was commented. Please check it.
        {CurrPage.subformcontroltetravel.FORM.}
        ShowCard;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        ShowCard;
        */
        //end;

        //Unsupported feature: Property Deletion (ToolTipML) on ""<Action1901741704>"(Action 1113400003)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""<Action1113400028>"(Action 1113400005)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Travel Course"(Action 1905244804)".


        //Unsupported feature: Property Deletion (ToolTipML) on "Splitting(Action 1904905604)".


        //Unsupported feature: Property Deletion (ToolTipML) on "CommentsAct(Action 1907708904)".


        //Unsupported feature: Property Deletion (ToolTipML) on "Dimensions(Action 1905244904)".



        //Unsupported feature: Code Insertion on ""Staff Car"(Action 1113400021)".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //begin
        /*
        Rec.AssignStaffCar();
        Rec.Get("Account No.","Part Account No.");
        */
        //end;
        // modify("Dokument hochladen")
        // {
        //     Visible = false;
        // }


        //Unsupported feature: Code Modification on ""Dokument löschen"(Action 1113400013).OnAction".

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
        DocScanHook.LoadDocumentPartAcc(Rec);
        */
        //end;

        //Unsupported feature: Property Deletion (Enabled) on ""Dokument löschen"(Action 1113400013)".
        // ToDo : Show/delete Documents
        // addafter(Documents)
        // {
        //     group(HISDocuments)
        //     {
        //         Caption = 'Documents';
        //         Image = ElectronicDoc;
        //         Visible = NOT ScanDocumentVisible;
        //     }
        // }
        // addafter("Dokument anzeigen")
        // {
        //     action("Dokument löschen")
        //     {
        //         ApplicationArea = All;
        //         Caption = 'Delete Document';
        //         Enabled = OneDocumentAvailable;
        //         Image = Delete;

        //         trigger OnAction()
        //         begin
        //             DocScanHook.DeleteDocumentPartAcc(Rec);
        //         end;
        //     }
        // }
        addafter(Dimensions)
        {
            action("HISRecalculation meal deduction")
            {
                ApplicationArea = All;
                Caption = 'Recalculation meal deduction';
                Image = Recalculate;
                ToolTip = 'Recalculation of the meal deductions for all travels recorded on a date. The departure date of the line you are currently standing on is used as the date.';
                Visible = RecalcMealDeductionVisible;

                trigger OnAction()
                begin
                    // ToDo : Missing Functins "RecalculateMealDeductionSameDay"
                    //PartAccountHooks.RecalculateMealDeductionSameDay(Rec);
                end;
            }
        }
        // moveafter(ActionContainer1900000004; "Travel Course")
        // moveafter("Travel Course"; "<Action1113400028>")
        // moveafter("<Action1113400028>"; Documents)
        // moveafter("Staff Car"; "Dokument löschen")
        // moveafter("Dokument hochladen"; "Dokument anzeigen")
        // moveafter("Dokument anzeigen"; ManageDocuments)
    }


    //Unsupported feature: Property Modification (Id) on "TESetup(Variable 1105400000)".

    //var
    //>>>> ORIGINAL VALUE:
    //TESetup : 1105400000;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //TESetup : 1113400011;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Id) on "ScanDocumentVisible(Variable 1113400006)".

    //var
    //>>>> ORIGINAL VALUE:
    //ScanDocumentVisible : 1113400006;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //ScanDocumentVisible : 1113400004;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Id) on "DocScanHook(Variable 1113400004)".

    //var
    //>>>> ORIGINAL VALUE:
    //DocScanHook : 1113400004;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //DocScanHook : 1113400008;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Id) on "OneDocumentAvailable(Variable 1113400007)".

    //var
    //>>>> ORIGINAL VALUE:
    //OneDocumentAvailable : 1113400007;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //OneDocumentAvailable : 1113400009;
    //Variable type has not been exported.

    var
        PageManagement: Codeunit "CRK Page Management";
        PartAccountHooks: Codeunit "CRK Part Account Hooks";

    var
        Text010: Label 'Wollen Sie das Dokument überschreiben?';
        Text012: Label 'Wollen Sie das Dokument löschen?';

    var
        HotelAndMealsVisible: Boolean;
        TravelCourseVisible: Boolean;
        SplittingVisible: Boolean;
        StaffCarVisible: Boolean;
        CommentsVisible: Boolean;
        DimensionsVisible: Boolean;
        JobIndependentVisible: Boolean;

        SC1Editable: Boolean;

        SC2Editable: Boolean;

        SC1Visible: Boolean;
        SC1Mandatory: Boolean;

        SC2Visible: Boolean;
        SC2Mandatory: Boolean;
        JobEditable: Boolean;
        JobVisible: Boolean;
        JobMandatory: Boolean;
        JobTaskVisible: Boolean;
        JobTaskEditable: Boolean;
        JobTaskMandatory: Boolean;
        JobLineTypeVisible: Boolean;
        JobLineTypeEditable: Boolean;
        JobLineTypeMandatory: Boolean;
        DestinationEditable: Boolean;
        DestinationVisible: Boolean;
        DestinationMandatory: Boolean;
        TravelTypeEditable: Boolean;
        TravelTypeVisible: Boolean;
        TravelTypeMandatory: Boolean;
        PurposeEditable: Boolean;
        PurposeVisible: Boolean;
        PurposeMandatory: Boolean;
        ExpensesGroupEditable: Boolean;
        ExpensesGroupVisible: Boolean;
        ExpensesGroupMandatory: Boolean;
        ResourceEditable: Boolean;
        ResourceVisible: Boolean;
        ResourceMandatory: Boolean;
        KilometerVisible: Boolean;
        KilometerEditable: Boolean;
        KilometerMandatory: Boolean;
        ReasonCodeVisible: Boolean;
        ReasonCodeEditable: Boolean;
        ReasonCodeMandatory: Boolean;
        RecalcMealDeductionVisible: Boolean;


    //Unsupported feature: Code Insertion on "OnInit".

    //trigger OnInit()
    //Parameters and return type have not been exported.
    //begin
    /*
    SetActionVisibilities();
    */
    //end;

    local procedure "-- local Functions"()
    begin
    end;

    local procedure SetActionVisibilities()
    var
        lSetup: Record "CRK Setup";
    begin
        // ToDo : CRK Setup visibility
        // lSetup.Get;
        // JobIndependentVisible := lSetup.ApprovalByJobManager;

        // HotelAndMealsVisible := lSetup."Hotel and Meals Unvisible";
        // TravelCourseVisible := lSetup."Travel Course Unvisible";
        // SplittingVisible := lSetup."Splitting Unvisible";
        // StaffCarVisible := lSetup."Staff Car Unvisible";
        // CommentsVisible := lSetup."Comments Unvisible";
        // DimensionsVisible := lSetup."Dimensions Unvisible";
        // ScanDocumentVisible := lSetup."Scan Document Unvisible";
        // RecalcMealDeductionVisible := not lSetup.ReCalcMealDeductionUnvisible;

        // PageManagement.SetFieldVisibilities(DATABASE::"CRK Part Account", Rec.FieldNo("Shortcut Dimension 1 Code"), SC1Visible, SC1Editable);
        // PageManagement.SetFieldVisibilities(DATABASE::"CRK Part Account", Rec.FieldNo("Shortcut Dimension 2 Code"), SC2Visible, SC2Editable);
        // PageManagement.SetFieldVisibilities(DATABASE::"CRK Part Account", Rec.FieldNo("Job No./Customer"), JobVisible, JobEditable);
        // PageManagement.SetFieldVisibilities(DATABASE::"CRK Part Account", Rec.FieldNo("Travel-Type"), TravelTypeVisible, TravelTypeEditable);
        // PageManagement.SetFieldVisibilities(DATABASE::"CRK Part Account", Rec.FieldNo("Job Task Code"), JobTaskVisible, JobTaskEditable);
        // PageManagement.SetFieldVisibilities(DATABASE::"CRK Part Account", Rec.FieldNo("Job Line Type"), JobLineTypeVisible, JobLineTypeEditable);
        // PageManagement.SetFieldVisibilities(DATABASE::"CRK Part Account", Rec.FieldNo("Reason Code"), ReasonCodeVisible, ReasonCodeEditable);
        // PageManagement.SetFieldVisibilities(DATABASE::"CRK Part Account", Rec.FieldNo("Expenses Group"), ExpensesGroupVisible, ExpensesGroupEditable);
        // PageManagement.SetFieldVisibilities(DATABASE::"CRK Part Account", Rec.FieldNo("Resource No."), ResourceVisible, ResourceEditable);
        // PageManagement.SetFieldVisibilities(DATABASE::"CRK Part Account", Rec.FieldNo(Destination), DestinationVisible, DestinationEditable);
        // PageManagement.SetFieldVisibilities(DATABASE::"CRK Part Account", Rec.FieldNo("Travel-Purpose"), PurposeVisible, PurposeEditable);
        // PageManagement.SetFieldVisibilities(DATABASE::"CRK Part Account", Rec.FieldNo(Kilometers), KilometerVisible, KilometerEditable);

        // //in dieser Page soll der Schreibschutz ignoriert werden...
        // SC1Editable := true;
        // SC2Editable := true;
        // JobEditable := true;
        // TravelTypeEditable := true;
        // JobTaskEditable := true;
        // JobLineTypeEditable := true;
        // ReasonCodeEditable := true;
        // ExpensesGroupEditable := true;
        // ResourceEditable := true;
        // DestinationEditable := true;
        // PurposeEditable := true;
        // KilometerEditable := true;

        // PageManagement.SetFieldShowMandatory(DATABASE::"CRK Part Account", Rec.FieldNo("Shortcut Dimension 1 Code"), SC1Mandatory);
        // PageManagement.SetFieldShowMandatory(DATABASE::"CRK Part Account", Rec.FieldNo("Shortcut Dimension 2 Code"), SC2Mandatory);
        // PageManagement.SetFieldShowMandatory(DATABASE::"CRK Part Account", Rec.FieldNo("Job No./Customer"), JobMandatory);
        // PageManagement.SetFieldShowMandatory(DATABASE::"CRK Part Account", Rec.FieldNo("Travel-Type"), TravelTypeMandatory);
        // PageManagement.SetFieldShowMandatory(DATABASE::"CRK Part Account", Rec.FieldNo("Job Task Code"), JobTaskMandatory);
        // PageManagement.SetFieldShowMandatory(DATABASE::"CRK Part Account", Rec.FieldNo("Job Line Type"), JobLineTypeMandatory);
        // PageManagement.SetFieldShowMandatory(DATABASE::"CRK Part Account", Rec.FieldNo("Reason Code"), ReasonCodeMandatory);
        // PageManagement.SetFieldShowMandatory(DATABASE::"CRK Part Account", Rec.FieldNo("Expenses Group"), ExpensesGroupMandatory);
        // PageManagement.SetFieldShowMandatory(DATABASE::"CRK Part Account", Rec.FieldNo("Resource No."), ResourceMandatory);
        // PageManagement.SetFieldShowMandatory(DATABASE::"CRK Part Account", Rec.FieldNo(Destination), DestinationMandatory);
        // PageManagement.SetFieldShowMandatory(DATABASE::"CRK Part Account", Rec.FieldNo("Travel-Purpose"), PurposeMandatory);
        // PageManagement.SetFieldShowMandatory(DATABASE::"CRK Part Account", Rec.FieldNo(Kilometers), KilometerMandatory);
    end;
}

#pragma implicitwith restore

