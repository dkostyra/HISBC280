pageextension 50288 HISpageextension50288 extends "CRK Account"
{
    // #1..15
    // 
    // ---------------------------------------------------------------
    // KUMAVISION AG  KVS
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001         2021-12-10  HHX24   1425         Add ECMBridge
    // 
    // 000         2022-07-14  HHX24/MFE            Merge from NAV2016
    Caption = 'TE-Account professional examination';
    layout
    {
        modify("No.")
        {
            ApplicationArea = ALL;
        }
        modify("Employee-No.")
        {
            ApplicationArea = ALL;
        }
        modify(Name)
        {
            ApplicationArea = ALL;
        }
        modify(Description)
        {
            ApplicationArea = ALL;
        }
        modify("Description 2")
        {
            ApplicationArea = ALL;
        }
        modify("Period Start Date")
        {
            ApplicationArea = ALL;
            Visible = PeriodStartDateVisible;
            Editable = PeriodStartDateEditable;
        }
        modify("Period Final Date")
        {
            ApplicationArea = ALL;
            Visible = PeriodFinalDateVisible;
            Editable = PeriodFinalDateEditable;
        }
        modify("Account Date")
        {
            ApplicationArea = ALL;
            Visible = AccountDateVisible;
            Editable = AccountDateEditable;
        }
        modify("Search Name")
        {
            ApplicationArea = ALL;
        }
        modify("Shortcut Dimension 1 Code")
        {
            ApplicationArea = ALL;
            Visible = ShortcutDimension1CodeVisible;
            Editable = ShortcutDimension1CodeEditable;
        }
        modify("Shortcut Dimension 2 Code")
        {
            ApplicationArea = ALL;
            Visible = ShortcutDimension2CodeVisible;
            Editable = ShortcutDimension2CodeEditable;
        }
        modify("Job No./ Customer")
        {
            ApplicationArea = ALL;
            Visible = JobVisible;
            Editable = JobEditable;
        }
        modify("Job-Integration")
        {
            ApplicationArea = ALL;
        }
        modify("Currency Code")
        {
            ApplicationArea = ALL;
            Visible = CurrencyCodeVisible;
            Editable = CurrencyCodeEditable;
        }
        modify("Country Code")
        {
            ApplicationArea = ALL;
            Visible = CountryCodeVisible;
            Editable = CountryCodeEditable;
        }
        modify("Account State")
        {
            ApplicationArea = ALL;
        }
        modify("Examination State")
        {
            ApplicationArea = ALL;
        }
        modify("Examination State 2")
        {
            ApplicationArea = ALL;
        }
        modify("Examination State 3")
        {
            ApplicationArea = ALL;
        }
        modify("Examination State 4")
        {
            ApplicationArea = ALL;
        }
        modify(SubformControllTETravel)
        {
            ApplicationArea = ALL;

            //Unsupported feature: Property Insertion (PartType) on "SubformControllTETravel(Control 8)".

        }
        modify("Voucher Type Lodging")
        {
            ApplicationArea = ALL;
        }
        modify("Voucher Type Boarding")
        {
            ApplicationArea = ALL;
        }
        modify("Voucher Type Driving")
        {
            ApplicationArea = ALL;
        }
        modify("Voucher Type Lodging Dep.")
        {
            ApplicationArea = ALL;
        }
        modify("Voucher Type Boarding Dep.")
        {
            ApplicationArea = ALL;
        }
        modify("Voucher Type Driving Dep.")
        {
            ApplicationArea = ALL;
        }
        modify("Travel-Type")
        {
            ApplicationArea = ALL;
            Visible = TravelTypeVisible;
            Editable = TravelTypeEditable;
        }
        modify("Expenses Group")
        {
            ApplicationArea = ALL;
            Visible = ExpensesGroupVisible;
            Editable = ExpensesGroupEditable;
        }
        modify("Resource No.")
        {
            ApplicationArea = ALL;
            Visible = ResourceVisible;
            Editable = ResourceEditable;
        }
        modify("Reason Code")
        {
            ApplicationArea = ALL;
            Visible = ReasonCodeVisible;
            Editable = ReasonCodeEditable;
        }
        modify("Job Task")
        {
            ApplicationArea = ALL;
            Visible = JobTaskVisible AND FALSE;
            Editable = JobTaskEditable;
        }
        modify("External Document-No.")
        {
            ApplicationArea = ALL;
        }
        modify("Post Description")
        {
            ApplicationArea = ALL;
        }
        modify("Posting Date")
        {
            ApplicationArea = ALL;
        }
        modify("Counter Balance Type")
        {
            ApplicationArea = ALL;
        }
        modify("Counter Balance No.")
        {
            ApplicationArea = ALL;
        }
        modify("Pay Date")
        {
            ApplicationArea = ALL;
        }
        modify("Total Amount (LCY)")
        {
            ApplicationArea = ALL;
        }
        modify("Total Payed (LCY)")
        {
            ApplicationArea = ALL;
        }
        modify("Total Charged Job (LCY)")
        {
            ApplicationArea = ALL;
        }
        modify("Modified By")
        {
            ApplicationArea = ALL;
        }
        modify("Last Date Modified")
        {
            ApplicationArea = ALL;
        }
        modify("Examined By")
        {
            ApplicationArea = ALL;
        }
        modify("Date Examined")
        {
            ApplicationArea = ALL;
        }
        modify("Examined By 2")
        {
            ApplicationArea = ALL;
        }
        modify("Date Examined 2")
        {
            ApplicationArea = ALL;
        }
        modify("Account Reset")
        {
            ApplicationArea = ALL;
        }
        modify("Examined By 3")
        {
            ApplicationArea = ALL;
        }
        modify("Date Examined 3")
        {
            ApplicationArea = ALL;
        }
        modify("Examined By 4")
        {
            ApplicationArea = ALL;
        }
        modify("Date Examined 4")
        {
            ApplicationArea = ALL;
        }

        //Unsupported feature: Property Modification (SubPageLink) on "Control1113400031(Control 1113400031)".


        //Unsupported feature: Property Modification (PagePartID) on "Control1113400031(Control 1113400031)".

        modify(Control1113400005)
        {
            ApplicationArea = ALL;
        }
        modify(Control1113400002)
        {
            ApplicationArea = ALL;
        }

        //Unsupported feature: Property Deletion (ToolTipML) on ""No."(Control 2)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Employee-No."(Control 4)".


        //Unsupported feature: Property Deletion (ToolTipML) on "Name(Control 47)".


        //Unsupported feature: Property Deletion (ToolTipML) on "Description(Control 51)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Description 2"(Control 30)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Period Start Date"(Control 32)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Period Final Date"(Control 42)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Account Date"(Control 14)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Search Name"(Control 6)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Shortcut Dimension 1 Code"(Control 56)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Shortcut Dimension 2 Code"(Control 58)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Job No./ Customer"(Control 60)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Job-Integration"(Control 1113400001)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Currency Code"(Control 34)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Country Code"(Control 74)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Account State"(Control 18)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Examination State"(Control 1000000000)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Voucher Type Lodging"(Control 36)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Voucher Type Boarding"(Control 38)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Voucher Type Driving"(Control 40)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Voucher Type Lodging Dep."(Control 81)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Voucher Type Boarding Dep."(Control 76)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Voucher Type Driving Dep."(Control 83)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Travel-Type"(Control 1113400013)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Expenses Group"(Control 62)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Resource No."(Control 48)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Reason Code"(Control 78)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Job Task"(Control 1140000)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""External Document-No."(Control 64)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Post Description"(Control 66)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Posting Date"(Control 68)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Counter Balance Type"(Control 28)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Counter Balance No."(Control 44)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Pay Date"(Control 1113400025)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Total Amount (LCY)"(Control 20)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Total Payed (LCY)"(Control 22)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Total Charged Job (LCY)"(Control 24)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Modified By"(Control 72)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Last Date Modified"(Control 70)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Examined By"(Control 1113400021)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Date Examined"(Control 1113400023)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Examined By 2"(Control 1113400035)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Date Examined 2"(Control 1113400037)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Account Reset"(Control 1113400017)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Examined By 3"(Control 1113400041)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Date Examined 3"(Control 1113400043)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Examined By 4"(Control 1113400047)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Date Examined 4"(Control 1113400049)".

        modify(Control1113400029)
        {
            Visible = false;
        }

        //Unsupported feature: Property Deletion (ProviderID) on "Control1113400031(Control 1113400031)".

        addfirst(FactBoxes)
        {
            part(FilePlan; FilePlan)
            {
                Caption = 'File Plan';
                Description = 'KVS002 Visible TRUE';
                Visible = true;
            }
        }
        addafter(Control1113400031)
        {
            part(Control1113400030; "CRK Part Account FactBox")
            {
                ApplicationArea = All;
                Provider = SubformControllTETravel;
                SubPageLink = "Account No." = FIELD ("Account No."),
                              "Part Account No." = FIELD ("Part Account No.");
            }
        }
    }
    actions
    {
        modify("&Splitting")
        {
            ApplicationArea = ALL;
        }

        //Unsupported feature: Property Modification (Name) on ""&Print"(Action 13)".


        //Unsupported feature: Property Modification (Name) on ""F&unction"(Action 1113400016)".


        //Unsupported feature: Property Modification (Name) on ""&Copy TE-Account"(Action 1113400015)".

        modify(Documents)
        {

            //Unsupported feature: Property Modification (Level) on "Documents(Action 1113400024)".


            //Unsupported feature: Property Modification (ActionType) on "Documents(Action 1113400024)".


            //Unsupported feature: Property Modification (Name) on "Documents(Action 1113400024)".

            Caption = 'Manage Documents';

            //Unsupported feature: Property Insertion (AccessByPermission) on "Documents(Action 1113400024)".

            ApplicationArea = All;
            Promoted = true;
            Visible = NOT DocumentUnvisible;
            PromotedIsBig = true;

            //Unsupported feature: Property Insertion (Image) on "Documents(Action 1113400024)".

            PromotedCategory = Category4;
        }
        modify("Manage Documents")
        {

            //Unsupported feature: Property Modification (Level) on ""Manage Documents"(Action 1113400026)".


            //Unsupported feature: Property Modification (ActionType) on ""Manage Documents"(Action 1113400026)".


            //Unsupported feature: Property Modification (Name) on ""Manage Documents"(Action 1113400026)".

            Caption = 'Documents';
        }

        //Unsupported feature: Property Modification (Name) on ""P&osting"(Action 1113400014)".


        //Unsupported feature: Property Modification (Name) on ""&Check and Correct"(Action 1113400011)".


        //Unsupported feature: Property Modification (Name) on ""&Test Report"(Action 1113400010)".


        //Unsupported feature: Property Modification (Name) on ""&Post Batch"(Action 1113400006)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Ac&count"(Action 1113400000)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""&Statistic"(Action 1113400003)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Co&mments"(Action 1113400007)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""&Dimensions"(Action 1113400004)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""&Splitting"(Action 1113400012)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""&Print"(Action 13)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""F&unction"(Action 1113400016)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""&Copy TE-Account"(Action 1113400015)".



        //Unsupported feature: Code Insertion on ""Manage Documents"(Action 1113400024)".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //begin
        /*
        Rec.DrillDownNoOfDocuments();
        */
        //end;

        //Unsupported feature: Property Deletion (AccessByPermission) on ""Manage Documents"(Action 1113400026)".


        //Unsupported feature: Property Deletion (ApplicationArea) on ""Manage Documents"(Action 1113400026)".


        //Unsupported feature: Property Deletion (RunObject) on ""Manage Documents"(Action 1113400026)".


        //Unsupported feature: Property Deletion (RunPageLink) on ""Manage Documents"(Action 1113400026)".


        //Unsupported feature: Property Deletion (Promoted) on ""Manage Documents"(Action 1113400026)".


        //Unsupported feature: Property Deletion (PromotedIsBig) on ""Manage Documents"(Action 1113400026)".


        //Unsupported feature: Property Deletion (Image) on ""Manage Documents"(Action 1113400026)".


        //Unsupported feature: Property Deletion (PromotedCategory) on ""Manage Documents"(Action 1113400026)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""P&osting"(Action 1113400014)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""&Check and Correct"(Action 1113400011)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""&Test Report"(Action 1113400010)".


        //Unsupported feature: Property Deletion (ToolTipML) on "PostAction(Action 1113400009)".


        //Unsupported feature: Property Deletion (ToolTipML) on "PostAndPrintAction(Action 1113400008)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""&Post Batch"(Action 1113400006)".

        moveafter("<Action86>"; "Manage Documents")
    }


    //Unsupported feature: Property Modification (Id) on "DocScanHook(Variable 1113400002)".

    //var
    //>>>> ORIGINAL VALUE:
    //DocScanHook : 1113400002;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //DocScanHook : 1113400004;
    //Variable type has not been exported.

    var
        Text010: Label 'Wollen Sie das Dokument überschreiben?';
        Text012: Label 'Wollen Sie das Dokument löschen?';
        [InDataSet]
        ShortcutDimension1CodeVisible: Boolean;
        [InDataSet]
        ShortcutDimension2CodeVisible: Boolean;
        [InDataSet]
        PeriodStartDateVisible: Boolean;
        [InDataSet]
        PeriodFinalDateVisible: Boolean;
        [InDataSet]
        AccountDateVisible: Boolean;
        [InDataSet]
        CountryCodeVisible: Boolean;
        [InDataSet]
        CurrencyCodeVisible: Boolean;
        [InDataSet]
        ShortcutDimension1CodeEditable: Boolean;
        [InDataSet]
        ShortcutDimension2CodeEditable: Boolean;
        [InDataSet]
        PeriodStartDateEditable: Boolean;
        [InDataSet]
        PeriodFinalDateEditable: Boolean;
        [InDataSet]
        AccountDateEditable: Boolean;
        [InDataSet]
        CountryCodeEditable: Boolean;
        [InDataSet]
        CurrencyCodeEditable: Boolean;
        ReasonCodeVisible: Boolean;
        ReasonCodeEditable: Boolean;
        ExpensesGroupVisible: Boolean;
        ExpensesGroupEditable: Boolean;
        ResourceVisible: Boolean;
        ResourceEditable: Boolean;
        TravelTypeVisible: Boolean;
        TravelTypeEditable: Boolean;
        DocumentUnvisible: Boolean;
        [InDataSet]
        JobVisible: Boolean;
        [InDataSet]
        JobEditable: Boolean;
        JobTaskVisible: Boolean;
        JobTaskEditable: Boolean;
        _ECMGlobal_: Boolean;
        GeneralLib: Codeunit "ECM Management";
        [InDataSet]
        FilePlanActive: Boolean;
        [InDataSet]
        QueryActive: Boolean;
        ECMBridge: Codeunit ECMBridge;


        //Unsupported feature: Code Modification on "OnAfterGetRecord".

        //trigger OnAfterGetRecord()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        CalcFields("Account Group Authorization");
        CalcFields("Employee Authorization");
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        CalcFields("Account Group Authorization");
        CalcFields("Employee Authorization");

        //Start KVS001
        if FilePlanActive then
          CurrPage.FilePlan.PAGE.InitECMBridge(TableName,GetPosition(false),0,0,false,CurrPage.ObjectId);
        // Stop KVS001
        */
        //end;


        //Unsupported feature: Code Insertion on "OnNextRecord".

        //trigger OnNextRecord()
        //Parameters and return type have not been exported.
        //begin
        /*
        // Start KVS001
        Next(Steps);
        if FilePlanActive then begin
          CurrPage.FilePlan.PAGE.InitECMBridge(TableName,GetPosition(false),0,0,true,CurrPage.ObjectId);
          CurrPage.FilePlan.PAGE.ArchiveActionFileplan();
        end;
        exit(Steps);
        // Stop KVS001
        */
        //end;


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //Returncode Warranty
        //1 no filter
        //2 Employee
        #4..28
          FilterGroup(0);
          CurrPage.SubformControllTETravel.PAGE.SetProof;
        end;

        TESetup.Get;
        case TESetup."Permission Steps Grant" of
        #35..72
              "Date Examined 4Visible" := false;
            end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..31
        SetFieldVisibility();
        #32..75

        // Start KVS001
        FilePlanActive := GeneralLib.ECMActive(ECMBridge.GetTableID(TableName),2);
        // QueryActive := GeneralLib.ECMActive(ECMBridge.GetTableID(TABLENAME),1);
        // Stopp KVS001
        */
        //end;

    procedure SetFieldVisibility()
    var
        lSetup: Record "CRK Setup";
        lPageManagement: Codeunit "CRK Page Management";
    begin
        lSetup.Get;
        DocumentUnvisible := lSetup."Scan Document Unvisible";

        lPageManagement.SetFieldVisibilities(DATABASE::"CRK Account", FieldNo("Shortcut Dimension 1 Code"), ShortcutDimension1CodeVisible, ShortcutDimension1CodeEditable);
        lPageManagement.SetFieldVisibilities(DATABASE::"CRK Account", FieldNo("Shortcut Dimension 2 Code"), ShortcutDimension2CodeVisible, ShortcutDimension2CodeEditable);
        lPageManagement.SetFieldVisibilities(DATABASE::"CRK Account", FieldNo("Period Start Date"), PeriodStartDateVisible, PeriodStartDateEditable);
        lPageManagement.SetFieldVisibilities(DATABASE::"CRK Account", FieldNo("Period Final Date"), PeriodFinalDateVisible, PeriodFinalDateEditable);
        lPageManagement.SetFieldVisibilities(DATABASE::"CRK Account", FieldNo("Account Date"), AccountDateVisible, AccountDateEditable);
        lPageManagement.SetFieldVisibilities(DATABASE::"CRK Account", FieldNo("Country Code"), CountryCodeVisible, CountryCodeEditable);
        lPageManagement.SetFieldVisibilities(DATABASE::"CRK Account", FieldNo("Currency Code"), CurrencyCodeVisible, CurrencyCodeEditable);
        lPageManagement.SetFieldVisibilities(DATABASE::"CRK Account", FieldNo("Job No./ Customer"), JobVisible, JobEditable);
        lPageManagement.SetFieldVisibilities(DATABASE::"CRK Account", FieldNo("Job Task"), JobTaskVisible, JobTaskEditable);
        lPageManagement.SetFieldVisibilities(DATABASE::"CRK Account", FieldNo("Reason Code"), ReasonCodeVisible, ReasonCodeEditable);
        lPageManagement.SetFieldVisibilities(DATABASE::"CRK Account", FieldNo("Expenses Group"), ExpensesGroupVisible, ExpensesGroupEditable);
        lPageManagement.SetFieldVisibilities(DATABASE::"CRK Account", FieldNo("Resource No."), ResourceVisible, ResourceEditable);
        lPageManagement.SetFieldVisibilities(DATABASE::"CRK Account", FieldNo("Travel-Type"), TravelTypeVisible, TravelTypeEditable);

        //in dieser Page soll der Schreibschutz ignoriert werden...
        ShortcutDimension1CodeEditable := true;
        ShortcutDimension2CodeEditable := true;
        PeriodStartDateEditable := true;
        PeriodFinalDateEditable := true;
        AccountDateEditable := true;
        CountryCodeEditable := true;
        CurrencyCodeEditable := true;
        JobEditable := true;
        JobTaskEditable := true;
        ReasonCodeEditable := true;
        ExpensesGroupEditable := true;
        ResourceEditable := true;
        TravelTypeEditable := true;
    end;
}

