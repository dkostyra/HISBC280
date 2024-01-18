pageextension 50291 HISpageextension50291 extends "CRK Part Account Lines Subform"
{
    Caption = 'TE-Part Account Lines Subform';
    layout
    {
        modify("Voucher No.")
        {
            ApplicationArea = ALL;
        }
        modify("Voucher Type")
        {
            ApplicationArea = ALL;
        }
        modify(Description)
        {
            ApplicationArea = ALL;
        }
        modify(Date)
        {
            ApplicationArea = ALL;
        }
        modify("Time From")
        {
            ApplicationArea = ALL;
        }
        modify("Time Until")
        {
            ApplicationArea = ALL;
        }
        modify("Country Code")
        {
            ApplicationArea = ALL;
        }
        modify("Reason Code")
        {
            ApplicationArea = ALL;
            Visible = ReasonCodeVisible;
        }
        modify("Paid By")
        {
            ApplicationArea = ALL;
        }
        modify(Quantity)
        {
            ApplicationArea = ALL;
        }
        modify("Voucher Amount")
        {
            ApplicationArea = ALL;
        }
        modify(Amount)
        {
            ApplicationArea = ALL;
        }
        modify("Currency Code")
        {
            ApplicationArea = ALL;
        }
        modify("Currency Factor")
        {
            ApplicationArea = ALL;
        }
        modify("Amount (LCY)")
        {
            ApplicationArea = ALL;
        }
        modify("Paid Amount (LCY)")
        {
            ApplicationArea = ALL;
        }
        modify("Total Liable Tax (LCY)")
        {
            ApplicationArea = ALL;
        }
        modify("Tax Free Amount (LCY)")
        {
            ApplicationArea = ALL;
        }
        modify("Liable To Tax")
        {
            ApplicationArea = ALL;
        }
        modify("Tachometer Departure")
        {
            ApplicationArea = ALL;
        }
        modify("Tachometer Arrival")
        {
            ApplicationArea = ALL;
        }
        modify("Charged Job Amount (LCY)")
        {
            ApplicationArea = ALL;
        }
        modify("VAT %")
        {
            ApplicationArea = ALL;
        }
        modify("VAT Amount (LCY)")
        {
            ApplicationArea = ALL;
        }
        modify("Total Amount (LCY)")
        {
            ApplicationArea = ALL;
        }
        modify("Total Paid Amount (LCY)")
        {
            ApplicationArea = ALL;
        }
        modify("Total Charged Job Amount (LCY)")
        {
            ApplicationArea = ALL;
        }
        modify("Total Taxfree Amount (LCY)")
        {
            ApplicationArea = ALL;
        }
        modify("G/L Account")
        {
            ApplicationArea = ALL;
        }
        modify("Post Type")
        {
            ApplicationArea = ALL;
        }
        modify("Business Posting Group")
        {
            ApplicationArea = ALL;
        }
        modify("VAT Business Posting Group")
        {
            ApplicationArea = ALL;
        }
        modify("Product Posting Group")
        {
            ApplicationArea = ALL;
        }
        modify("VAT Product Posting Group")
        {
            ApplicationArea = ALL;
        }
        modify("Shortcut Dimension 1 Code")
        {
            ApplicationArea = ALL;
            Visible = ShortcutDimension1CodeVisible;
        }
        modify("Shortcut Dimension 2 Code")
        {
            ApplicationArea = ALL;
            Visible = ShortcutDimension2CodeVisible;
        }
        modify("Shortcutdimcode[3]")
        {
            ApplicationArea = ALL;
        }
        modify("Shortcutdimcode[4]")
        {
            ApplicationArea = ALL;
        }
        modify("Shortcutdimcode[5]")
        {
            ApplicationArea = ALL;
        }
        modify("Shortcutdimcode[6]")
        {
            ApplicationArea = ALL;
        }
        modify("Shortcutdimcode[7]")
        {
            ApplicationArea = ALL;
        }
        modify("Shortcutdimcode[8]")
        {
            ApplicationArea = ALL;
        }
        modify("Job No./Customer")
        {
            ApplicationArea = ALL;
            Visible = JobVisible;
        }
        modify("Job-Integration")
        {
            ApplicationArea = ALL;
            Visible = JobIntegrationVisible AND FALSE;
            Editable = JobIntegrationEditable;
        }
        modify("Job Task Code")
        {
            ApplicationArea = ALL;
            Visible = JobTaskVisible;
        }
        modify("Job Line Type")
        {
            ApplicationArea = ALL;
        }
        modify(Chargeable)
        {
            ApplicationArea = ALL;
        }
        modify("Job Item")
        {
            ApplicationArea = ALL;
        }
        modify("Job Item Variant Code")
        {
            ApplicationArea = ALL;
        }
        modify("Phase Code")
        {
            ApplicationArea = ALL;
        }
        modify("Task Code")
        {
            ApplicationArea = ALL;
        }

        //Unsupported feature: Property Deletion (ToolTipML) on ""Voucher No."(Control 60)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Voucher Type"(Control 2)".


        //Unsupported feature: Property Deletion (ToolTipML) on "Description(Control 4)".


        //Unsupported feature: Property Deletion (ToolTipML) on "Date(Control 6)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Time From"(Control 28)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Time Until"(Control 30)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Country Code"(Control 26)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Reason Code"(Control 64)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Paid By"(Control 32)".


        //Unsupported feature: Property Deletion (ToolTipML) on "Quantity(Control 24)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Voucher Amount"(Control 1113400004)".


        //Unsupported feature: Property Deletion (ToolTipML) on "Amount(Control 54)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Currency Code"(Control 56)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Currency Factor"(Control 66)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Amount (LCY)"(Control 8)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Paid Amount (LCY)"(Control 10)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Total Liable Tax (LCY)"(Control 1113400026)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Tax Free Amount (LCY)"(Control 12)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Liable To Tax"(Control 14)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Tachometer Departure"(Control 1113400000)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Tachometer Arrival"(Control 1113400002)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Charged Job Amount (LCY)"(Control 16)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""VAT %"(Control 34)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""VAT Amount (LCY)"(Control 58)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Total Amount (LCY)"(Control 18)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Total Paid Amount (LCY)"(Control 20)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Total Charged Job Amount (LCY)"(Control 62)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Total Taxfree Amount (LCY)"(Control 22)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""G/L Account"(Control 36)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Post Type"(Control 38)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Business Posting Group"(Control 40)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""VAT Business Posting Group"(Control 42)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Product Posting Group"(Control 44)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""VAT Product Posting Group"(Control 46)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Shortcut Dimension 1 Code"(Control 48)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Shortcut Dimension 2 Code"(Control 50)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Shortcutdimcode[3]"(Control 1113400006)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Shortcutdimcode[4]"(Control 1113400014)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Shortcutdimcode[5]"(Control 1113400016)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Shortcutdimcode[6]"(Control 1113400010)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Shortcutdimcode[7]"(Control 1113400012)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Shortcutdimcode[8]"(Control 1113400008)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Job No./Customer"(Control 52)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Job-Integration"(Control 1113400011)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Job Task Code"(Control 1140000)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Job Line Type"(Control 1140002)".


        //Unsupported feature: Property Deletion (Visible) on "Chargeable(Control 1113400030)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Job Item"(Control 1113400018)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Job Item Variant Code"(Control 1113400020)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Phase Code"(Control 1113400022)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Task Code"(Control 1113400024)".

        modify(Splitting)
        {
            Visible = false;
        }
        addafter("Step Code")
        {
            field(HISNoOfDocuments; NoOfDocuments)
            {
                ApplicationArea = All;
                Caption = 'Document uploaded';
                Editable = false;

                trigger OnDrillDown()
                begin
                    CurrPage.Update();
                    Rec.DrillDownNoOfDocuments();
                    CalcFields(NoOfDocuments);
                    CurrPage.Update();
                end;
            }
            field(HISEntertainmentDocExists; EntertainmentDocExists)
            {
                ApplicationArea = All;
                Caption = 'Entertainement / Cursomer Gifts';
                Editable = false;

                trigger OnDrillDown()
                begin
                    Rec.StartEntertainmentEntry();
                end;
            }
            field(HISHasSplitting; HasSplitting)
            {
                ApplicationArea = All;
            }
        }
        moveafter("Job-Integration"; "Job Line Type")
    }
    actions
    {

        //Unsupported feature: Property Deletion (ToolTipML) on ""<Action1113400007>"(Action 1113400005)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""<Action1113400005>"(Action 1113400007)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""<Action1113400012>"(Action 1113400003)".

        addafter("<Action1113400012>")
        {
            action(HISCustomerGifts)
            {
                ApplicationArea = All;
                Caption = 'Entertainment / Gifts';
                Image = DepositSlip;

                trigger OnAction()
                begin
                    PartAccountLineHooks.StartEntertainmentEntry(Rec);
                end;
            }
            group(HISDocuments)
            {
                Caption = 'Documents';
                Image = ElectronicDoc;
                Visible = NOT ScanDocumentVisible;
                action("HISDokument hochladen")
                {
                    ApplicationArea = All;
                    Caption = 'Upload Document';
                    Image = Insert;

                    trigger OnAction()
                    begin
                        DocScanHook.LoadDocumentPartAccLine(Rec);
                    end;
                }
                action("HISDokument anzeigen")
                {
                    ApplicationArea = All;
                    Caption = 'Show Document';
                    Enabled = OneDocumentAvailable;
                    Image = ShowSelected;

                    trigger OnAction()
                    begin
                        DocScanHook.ShowDocumentPartAccLine(Rec);
                    end;
                }
                action("Dokument löschen")
                {
                    ApplicationArea = All;
                    Caption = 'Delete Document';
                    Enabled = OneDocumentAvailable;
                    Image = Delete;

                    trigger OnAction()
                    begin
                        DocScanHook.DeleteDocumentPartAccLine(Rec);
                    end;
                }
                action(HISManageDocuments)
                {
                    ApplicationArea = All;
                    Caption = 'Manage Documents';
                    Image = ElectronicDoc;

                    trigger OnAction()
                    begin
                        Rec.DrillDownNoOfDocuments();
                    end;
                }
            }
        }
    }


    //Unsupported feature: Property Modification (Id) on "TESetup(Variable 1105400000)".

    //var
    //>>>> ORIGINAL VALUE:
    //TESetup : 1105400000;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //TESetup : 1113400009;
    //Variable type has not been exported.

    var
        PartAccountLineHooks: Codeunit "CRK Part Account Line Hooks";
        DocScanHook: Codeunit "CRK Document Hooks";
        PageManagement: Codeunit "CRK Page Management";

    var
        [InDataSet]
        ShortcutDimension1CodeVisible: Boolean;
        [InDataSet]
        ShortcutDimension2CodeVisible: Boolean;
        [InDataSet]
        JobVisible: Boolean;
        [InDataSet]
        ReasonCodeVisible: Boolean;
        [InDataSet]
        ShortcutDimension1CodeEditable: Boolean;
        [InDataSet]
        ShortcutDimension2CodeEditable: Boolean;
        [InDataSet]
        JobEditable: Boolean;
        [InDataSet]
        ReasonCodeEditable: Boolean;
        JobIntegrationVisible: Boolean;
        JobIntegrationEditable: Boolean;
        JobTaskVisible: Boolean;
        JobTaskEditable: Boolean;
        JobLineTypeVisible: Boolean;
        JobLineTypeEditable: Boolean;
        Allocation: Boolean;
        OneDocumentAvailable: Boolean;
        EntertainmentDocExists: Boolean;
        ScanDocumentVisible: Boolean;


        //Unsupported feature: Code Insertion on "OnAfterGetCurrRecord".

        //trigger OnAfterGetCurrRecord()
        //begin
        /*
        CalcFields(NoOfDocuments);
        OneDocumentAvailable := NoOfDocuments = 1;
        */
        //end;


        //Unsupported feature: Code Modification on "OnAfterGetRecord".

        //trigger OnAfterGetRecord()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        ShowShortcutDimCode(Shortcutdimcode);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        ShowShortcutDimCode(Shortcutdimcode);
        CalcFields(HasEntertainmentEntry);
        EntertainmentDocExists := HasEntertainmentEntry;
        */
        //end;


        //Unsupported feature: Code Insertion on "OnInit".

        //trigger OnInit()
        //Parameters and return type have not been exported.
        //begin
        /*
        Allocation := true;
        */
        //end;


        //Unsupported feature: Code Insertion on "OnNewRecord".

        //trigger OnNewRecord(BelowxRec: Boolean)
        //begin
        /*
        CalcFields(HasEntertainmentEntry);
        EntertainmentDocExists := HasEntertainmentEntry;
        CalcFields(NoOfDocuments);
        OneDocumentAvailable := NoOfDocuments = 1;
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
        #4..22
          CalcFields("Group Authorization");
          CalcFields("Employee Authorization");
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..25

        SetFieldVisibility();
        */
        //end;

    procedure SetFieldVisibility()
    var
        tesetup: Record "CRK Setup";
    begin
        tesetup.Get;
        if tesetup."Splitting Unvisible" then
            Allocation := false;
        ScanDocumentVisible := tesetup."Scan Document Unvisible";

        PageManagement.SetFieldVisibilities(DATABASE::"CRK Part Account Line", FieldNo("Shortcut Dimension 1 Code"), ShortcutDimension1CodeVisible, ShortcutDimension1CodeEditable);
        PageManagement.SetFieldVisibilities(DATABASE::"CRK Part Account Line", FieldNo("Shortcut Dimension 2 Code"), ShortcutDimension2CodeVisible, ShortcutDimension2CodeEditable);
        PageManagement.SetFieldVisibilities(DATABASE::"CRK Part Account Line", FieldNo("Job No./Customer"), JobVisible, JobEditable);
        PageManagement.SetFieldVisibilities(DATABASE::"CRK Part Account Line", FieldNo("Job-Integration"), JobIntegrationVisible, JobIntegrationEditable);
        PageManagement.SetFieldVisibilities(DATABASE::"CRK Part Account Line", FieldNo("Job Line Type"), JobLineTypeVisible, JobLineTypeEditable);
        PageManagement.SetFieldVisibilities(DATABASE::"CRK Part Account Line", FieldNo("Job Task Code"), JobTaskVisible, JobTaskEditable);
        PageManagement.SetFieldVisibilities(DATABASE::"CRK Part Account Line", FieldNo("Reason Code"), ReasonCodeVisible, ReasonCodeEditable);

        //in dieser Page soll der Schreibschutz ignoriert werden...
        ShortcutDimension1CodeEditable := true;
        ShortcutDimension2CodeEditable := true;
        JobEditable := true;
        JobIntegrationEditable := true;
        JobLineTypeEditable := true;
        JobTaskEditable := true;
        ReasonCodeEditable := true;
    end;
}

