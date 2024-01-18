pageextension 50319 HISpageextension50319 extends "CRK Entry Voucher Lines Wizard"
{
    Caption = 'TE-Entry Part-Account Lines Subform';

    //Unsupported feature: Property Insertion (LinksAllowed) on ""CRK Entry Voucher Lines Wizard"(Page 5050325)".


    //Unsupported feature: Property Insertion (DelayedInsert) on ""CRK Entry Voucher Lines Wizard"(Page 5050325)".


    //Unsupported feature: Property Insertion (PopulateAllFields) on ""CRK Entry Voucher Lines Wizard"(Page 5050325)".

    layout
    {

        //Unsupported feature: Code Insertion (VariableCollection) on ""Voucher Type"(Control 2).OnLookup".

        //trigger (Variable: lLookupOk)()
        //Parameters and return type have not been exported.
        //begin
        /*
        */
        //end;


        //Unsupported feature: Code Modification on ""Voucher Type"(Control 2).OnLookup".

        //trigger OnLookup(var Text: Text): Boolean
        //>>>> ORIGINAL CODE:
        //begin
        /*
        TEVouchType.Reset;
        TEVouchType.SetRange(TEVouchType."Liable To Tax",false);
        TEVouchType.SetFilter(TEVouchType.Category,
          '%1|%2|%3|%4|%5',TEVouchType.Category::"Driving Expenses",TEVouchType.Category::Miscellaneous,TEVouchType.Category::"Staff Car",
          TEVouchType.Category::Entertainment,TEVouchType.Category::"Payment in Advance");
        if PAGE.RunModal(5050278,TEVouchType) = ACTION::LookupOK then
          Validate("Voucher Type",TEVouchType."No.");
        CurrPage.Update;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        PageMgt.LookupVoucherType("Voucher Type",lLookupOk);
        if lLookupOk = ACTION::LookupOK then begin
          Validate("Voucher Type");
          PageMgt.ErrorIfNotShowAtDocumentEntryVoucherType(Rec);
          PageMgt.MessageIfTaxLiableVoucherType(Rec);
        end;
        */
        //end;


        //Unsupported feature: Code Modification on ""Voucher Type"(Control 2).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if TEVouchType.Get("Voucher Type") then
          if TEVouchType."Liable To Tax" then
            Error (Text002);
        CurrPage.Update;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        PageMgt.ErrorIfNotShowAtDocumentEntryVoucherType(Rec);
        //PageMgt.ErrorIfTaxLiableVoucherType(Rec);
        PageMgt.MessageIfTaxLiableVoucherType(Rec);
        CurrPage.Update;
        */
        //end;

        //Unsupported feature: Property Deletion (ToolTipML) on ""Shortcutdimcode[3]"(Control 1113400010)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Shortcutdimcode[4]"(Control 1113400012)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Shortcutdimcode[5]"(Control 1113400004)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Shortcutdimcode[6]"(Control 1113400006)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Shortcutdimcode[7]"(Control 1113400008)".


        //Unsupported feature: Property Deletion (ToolTipML) on ""Shortcutdimcode[8]"(Control 50)".

        addafter(Task)
        {
            field(HISNoOfDocuments; NoOfDocuments)
            {
                ApplicationArea = All;
                Caption = 'Document uploaded';
                Editable = false;

                trigger OnLookup(var Text: Text): Boolean
                begin
                    CurrPage.Update(true);
                    Rec.DrillDownNoOfDocuments();
                    CurrPage.Update(false);
                end;
            }
            field(HISEntertainmentDocExists; EntertainmentDocExists)
            {
                ApplicationArea = All;
                Caption = 'Entertainement / Cursomer Gifts';
                Editable = false;

                trigger OnAssistEdit()
                begin
                    Rec.StartEntertainmentEntry();
                end;
            }
        }
    }
    actions
    {
        modify(ActionContainer1113400013)
        {

            //Unsupported feature: Property Modification (ActionType) on "ActionContainer1113400013(Action 1113400013)".


            //Unsupported feature: Property Modification (Name) on "ActionContainer1113400013(Action 1113400013)".


            //Unsupported feature: Property Insertion (Level) on "ActionContainer1113400013(Action 1113400013)".

            Caption = 'Documents';
            Visible = NOT ScanDocumentVisible;

            //Unsupported feature: Property Insertion (Image) on "ActionContainer1113400013(Action 1113400013)".

        }

        //Unsupported feature: Property Modification (ActionType) on "Documents(Action 1113400014)".


        //Unsupported feature: Property Modification (Name) on "Documents(Action 1113400014)".


        //Unsupported feature: Property Insertion (ActionContainerType) on "Documents(Action 1113400014)".

        modify("Dokument hochladen")
        {

            //Unsupported feature: Property Modification (Name) on ""Dokument hochladen"(Action 1113400009)".

            Caption = 'Show Document';

            //Unsupported feature: Property Modification (Image) on ""Dokument hochladen"(Action 1113400009)".

            Enabled = OneDocumentAvailable;
        }
        modify("Dokument anzeigen")
        {

            //Unsupported feature: Property Modification (Name) on ""Dokument anzeigen"(Action 1113400011)".

            Caption = 'Upload Document';

            //Unsupported feature: Property Modification (Image) on ""Dokument anzeigen"(Action 1113400011)".

        }
        modify("Dokument löschen")
        {

            //Unsupported feature: Property Modification (Name) on ""Dokument löschen"(Action 1113400005)".

            Caption = 'Manage Documents';

            //Unsupported feature: Property Modification (Image) on ""Dokument löschen"(Action 1113400005)".

        }
        modify(ManageDocuments)
        {

            //Unsupported feature: Property Modification (Name) on "ManageDocuments(Action 1113400007)".

            Caption = 'Delete Document';

            //Unsupported feature: Property Modification (Image) on "ManageDocuments(Action 1113400007)".

            Enabled = OneDocumentAvailable;
        }

        //Unsupported feature: Property Deletion (ActionContainerType) on "ActionContainer1113400013(Action 1113400013)".


        //Unsupported feature: Property Deletion (Level) on "Documents(Action 1113400014)".


        //Unsupported feature: Property Deletion (CaptionML) on "Documents(Action 1113400014)".


        //Unsupported feature: Property Deletion (Visible) on "Documents(Action 1113400014)".


        //Unsupported feature: Property Deletion (Image) on "Documents(Action 1113400014)".



        //Unsupported feature: Code Modification on ""Dokument hochladen"(Action 1113400009).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        DocScanHook.LoadDocumentPartAccLine(Rec);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        DocScanHook.ShowDocumentPartAccLine(Rec);
        */
        //end;


        //Unsupported feature: Code Modification on ""Dokument anzeigen"(Action 1113400011).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        DocScanHook.ShowDocumentPartAccLine(Rec);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        DocScanHook.LoadDocumentPartAccLine(Rec);
        */
        //end;

        //Unsupported feature: Property Deletion (Enabled) on ""Dokument anzeigen"(Action 1113400011)".



        //Unsupported feature: Code Modification on ""Dokument löschen"(Action 1113400005).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        DocScanHook.DeleteDocumentPartAccLine(Rec);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        Rec.DrillDownNoOfDocuments();
        */
        //end;

        //Unsupported feature: Property Deletion (Enabled) on ""Dokument löschen"(Action 1113400005)".



        //Unsupported feature: Code Insertion on ""Dokument löschen"(Action 1113400007)".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //begin
        /*
        DocScanHook.DeleteDocumentPartAccLine(Rec);
        */
        //end;

        //Unsupported feature: Property Deletion (RunObject) on "ManageDocuments(Action 1113400007)".


        //Unsupported feature: Property Deletion (RunPageLink) on "ManageDocuments(Action 1113400007)".

        addfirst(Documents)
        {
            action(HISCustomerGifts)
            {
                ApplicationArea = All;
                Caption = 'Entertainment / Gifts';
                Enabled = EntertainmentEnabled;
                Image = DepositSlip;

                trigger OnAction()
                begin
                    PartAccountLineHooks.StartEntertainmentEntry(Rec);
                end;
            }
        }
        moveafter(; Documents)
        moveafter(Documents; "Dokument anzeigen")
        moveafter("Dokument anzeigen"; ManageDocuments)
    }

    var
        lLookupOk: Action;

    var
        lVoucherType: Record "CRK Voucher Type";

    var
        lTEEmployee: Record "CRK Employee";
        lEmployee2: Code[20];


        //Unsupported feature: Property Modification (Id) on "Currency(Variable 1113400006)".

        //var
        //>>>> ORIGINAL VALUE:
        //Currency : 1113400006;
        //Variable type has not been exported.
        //>>>> MODIFIED VALUE:
        //Currency : 1113400007;
        //Variable type has not been exported.


        //Unsupported feature: Property Modification (Id) on "DocScanHook(Variable 1113400007)".

        //var
        //>>>> ORIGINAL VALUE:
        //DocScanHook : 1113400007;
        //Variable type has not been exported.
        //>>>> MODIFIED VALUE:
        //DocScanHook : 1113400006;
        //Variable type has not been exported.


        //Unsupported feature: Property Modification (Id) on "PageMgt(Variable 1113400008)".

        //var
        //>>>> ORIGINAL VALUE:
        //PageMgt : 1113400008;
        //Variable type has not been exported.
        //>>>> MODIFIED VALUE:
        //PageMgt : 1113400002;
        //Variable type has not been exported.

    var
        PartAccountLineHooks: Codeunit "CRK Part Account Line Hooks";

    var
        EntertainmentDocExists: Boolean;

    var
        NoModificationAllowedInPaymentInAdvanceErr: Label 'You are not allowed to make any changes in a voucher type with category "%1".';
        NoDeleteAllowedInPaymentInAdvanceErr: Label 'You are not allowed to delete a voucher type line with category "%1".';
        EntertainmentEnabled: Boolean;


        //Unsupported feature: Code Insertion (VariableCollection) on "OnAfterGetRecord".

        //trigger (Variable: lVoucherType)()
        //Parameters and return type have not been exported.
        //begin
        /*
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
        EntertainmentEnabled := lVoucherType.VoucherTypeIsEntertainment(Rec."Voucher Type");
        */
        //end;


        //Unsupported feature: Code Insertion on "OnDeleteRecord".

        //trigger OnDeleteRecord(): Boolean
        //begin
        /*
        if Rec."Vouch-Type Category" = Rec."Vouch-Type Category"::"Payment in advance" then
          Error(NoDeleteAllowedInPaymentInAdvanceErr,Rec."Vouch-Type Category");
        */
        //end;


        //Unsupported feature: Code Insertion on "OnModifyRecord".

        //trigger OnModifyRecord(): Boolean
        //begin
        /*
        if Rec."Vouch-Type Category" = Rec."Vouch-Type Category"::"Payment in advance" then
          Error(NoModificationAllowedInPaymentInAdvanceErr,Rec."Vouch-Type Category");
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


        //Unsupported feature: Code Insertion (VariableCollection) on "OnOpenPage".

        //trigger (Variable: lTEEmployee)()
        //Parameters and return type have not been exported.
        //begin
        /*
        */
        //end;


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        PageMgt.GetActionVisibilities(ScanDocumentVisible);

        //Returncode Warranty
        #4..6
        // 4 calculate warranty group

        FilterGroup(2);
        case TEEmployee.AuthorizationAccAndEntry(Employee2,"Account Group Filter") of
           2: SetRange("Employee No.",Employee2);
           3: SetRange("Employee Authorization",true);
           4: SetRange("Group Authorization",true);
        end;
        SetFilter("Account Group Filter","Account Group Filter");
        FilterGroup(0);

        CalcFields("Group Authorization");
        CalcFields("Employee Authorization");
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        PageMgt.SetDocumentEntryFilter(Rec);
        #1..9
        case lTEEmployee.AuthorizationAccAndEntry(lEmployee2,"Account Group Filter") of
           2: SetRange("Employee No.",lEmployee2);
        #12..19
        */
        //end;

        //Unsupported feature: Property Deletion (SourceTableView).

}

