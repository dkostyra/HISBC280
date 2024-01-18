pageextension 50309 HISpageextension50309 extends "CRK Entry Part-Acc Lines Subf"
{
    // #1..16
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS116  2020-08-31  DAKO    HIS116       New Field "VAT product Posting Group"
    layout
    {
        addafter("Voucher Amount")
        {
            field("HISBusiness Posting Group"; "Business Posting Group")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISVAT Business Posting Group"; "VAT Business Posting Group")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISProduct Posting Group"; "Product Posting Group")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISVAT Product Posting Group"; "VAT Product Posting Group")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
        addafter("Job Task Code")
        {
            field("HISResource No."; "Resource No.")
            {
                ApplicationArea = All;
                Editable = ResourceEditable;
                Visible = ResourceVisible;
            }
        }
    }
    actions
    {
        modify(CustomerGifts)
        {
            Enabled = EntertainmentEnabled;
        }
    }

    var
        lVoucherType: Record "CRK Voucher Type";


        //Unsupported feature: Property Modification (Id) on "PageManagement(Variable 1113400003)".

        //var
        //>>>> ORIGINAL VALUE:
        //PageManagement : 1113400003;
        //Variable type has not been exported.
        //>>>> MODIFIED VALUE:
        //PageManagement : 1113400014;
        //Variable type has not been exported.


        //Unsupported feature: Property Modification (Id) on "DocScanHook(Variable 1113400014)".

        //var
        //>>>> ORIGINAL VALUE:
        //DocScanHook : 1113400014;
        //Variable type has not been exported.
        //>>>> MODIFIED VALUE:
        //DocScanHook : 1113400003;
        //Variable type has not been exported.

    var
        EntertainmentEnabled: Boolean;
        ResourceVisible: Boolean;
        ResourceEditable: Boolean;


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
        CalcFields(HasEntertainmentEntry);
        EntertainmentDocExists := HasEntertainmentEntry;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..3
        EntertainmentEnabled := lVoucherType.VoucherTypeIsEntertainment(Rec."Voucher Type");
        */
        //end;


        //Unsupported feature: Code Modification on "OnClosePage".

        //trigger OnClosePage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if CurrPage.LookupMode then
          CurrPage.SetSelectionFilter(SelectedLines);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if CurrPage.LookupMode() then
          CurrPage.SetSelectionFilter(SelectedLines);
        */
        //end;


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        SetFieldVisibility;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        SetFieldVisibility();
        */
        //end;


        //Unsupported feature: Code Modification on "SetFieldVisibility(PROCEDURE 1113400002)".

        //procedure SetFieldVisibility();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        tesetup.Get;
        if tesetup."Splitting Unvisible" then
          Allocation := false;
        #4..9
        PageManagement.SetFieldVisibilities(DATABASE::"CRK Part Account Line",FieldNo("Job Line Type"),JobLineTypeVisible,JobLineTypeEditable);
        PageManagement.SetFieldVisibilities(DATABASE::"CRK Part Account Line",FieldNo("Job Task Code"),JobTaskVisible,JobTaskEditable);
        PageManagement.SetFieldVisibilities(DATABASE::"CRK Part Account Line",FieldNo("Reason Code"),ReasonCodeVisible,ReasonCodeEditable);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..12
        PageManagement.SetFieldVisibilities(DATABASE::"CRK Part Account Line",FieldNo("Resource No."),ResourceVisible,ResourceEditable);
        */
        //end;
}

