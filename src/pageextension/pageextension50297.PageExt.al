pageextension 50297 HISpageextension50297 extends "CRK Account Check-Up"
{
    layout
    {
        modify("Pay Type Certificate")
        {

            //Unsupported feature: Property Modification (Name) on ""Pay Type Certificate"(Control 1113400014)".

            Caption = 'Pay Type Certificate Reverse';

            //Unsupported feature: Property Modification (SourceExpr) on ""Pay Type Certificate"(Control 1113400014)".

            Visible = false;
            Editable = false;

            //Unsupported feature: Property Insertion (ImplicitType) on ""Pay Type Certificate"(Control 1113400014)".

        }
        modify("M-Certificate")
        {
            Editable = false;
        }
        modify("Pay Type")
        {
            Visible = false;
        }
        modify("Pay Type Tax")
        {
            Visible = false;
        }
        addafter(Duration)
        {
            field("HISPay Type"; "Pay Type")
            {
                ApplicationArea = ALL;
                Visible = false;
            }
            field("HISPay Type Reverse"; "Pay Type Reverse")
            {
                ApplicationArea = ALL;
                Visible = false;
            }
            field(HISPayTypeTaxFlat; PayTypeTaxFlat)
            {
                ApplicationArea = ALL;
                Caption = 'Pay Type Tax Flat';
                Editable = false;
                Visible = false;
            }
            field(HISPayTypeTaxFlatReverse; PayTypeTaxFlatReverse)
            {
                ApplicationArea = ALL;
                Caption = 'Pay Type Tax Flat Reverse';
                Editable = false;
                Visible = false;
            }
            field(HISPayTypeTaxRegular; PayTypeTaxRegular)
            {
                ApplicationArea = ALL;
                Caption = 'Pay Type Tax Regular';
                Editable = false;
                Visible = false;
            }
            field(HISPayTypeTaxRegularReverse; PayTypeTaxRegularReverse)
            {
                ApplicationArea = ALL;
                Caption = 'Pay Type Tax Regular Reverse';
                Editable = false;
                Visible = false;
            }
            field(HISPayTypeCertificate; PayTypeCertificate)
            {
                ApplicationArea = ALL;
                Caption = 'Pay Type Certificate';
                Editable = false;
                Visible = false;
            }
        }
        moveafter("Paid Amount (LCY)"; "Tax Free Amount (LCY)")
    }
    actions
    {


        //Unsupported feature: Code Insertion on ""Manage Documents"(Action 1113400019)".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //begin
        /*
        Rec.DrillDownNoOfDocuments();
        */
        //end;

        //Unsupported feature: Property Deletion (RunObject) on ""Manage Documents"(Action 1113400019)".


        //Unsupported feature: Property Deletion (RunPageLink) on ""Manage Documents"(Action 1113400019)".

    }

    var
        PayTypeTaxRegular: Code[20];
        PayTypeTaxRegularReverse: Code[20];
        PayTypeTaxFlat: Code[20];
        PayTypeTaxFlatReverse: Code[20];
        PayTypeCertificate: Code[20];
        PayTypeCertificateReverse: Code[20];


        //Unsupported feature: Code Modification on "OnAfterGetRecord".

        //trigger OnAfterGetRecord()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        TEAccount.Get("Account No.");
        if TETravel.Get("Account No.","Part Account No.") then begin
          Accountstext := StrSubstNo(Text000,
                             TEAccount.Name,TEAccount.Description,
                             TEAccount."Period Start Date",TEAccount."Period Final Date");
          Traveltext := StrSubstNo(Text001,
                       TETravel.Type,TETravel."Travel No.",TETravel."Travel-Purpose",
                       TETravel."Departure Date",Format(TETravel."Departure Time",5),
                       TETravel."Arrival Date",Format(TETravel."Arrival Time",5));
        end;
        "M-Certificate" := false;

        "Pay Type Tax" := '';
        "Pay Type Certificate" := '';

        if TEVouchtype.Get("Voucher Type") then begin
          if "Liable To Tax" then begin
            "Pay Type Tax" := TEVouchtype."Pay Type Tax Regular";
            TESetup.Get;
            "Pay Type Certificate" := TESetup."Pay Type Certificate";
            if TEVouchtype."Pay Type Certificate" <> '' then
              "Pay Type Certificate" := TEVouchtype."Pay Type Certificate";
            if TEVouchtype."M Certificate" then
              "M-Certificate" := true;
          end;
        end;
        ShowShortcutDimCode(Shortcutdimcode);
        CalcFields(HasEntertainmentEntry);
        EntertainmentDocExists := HasEntertainmentEntry;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..10

        PartAccountLineHooks.GetPayTypesAndMCertificate(Rec,"M-Certificate",PayTypeTaxRegular,PayTypeTaxRegularReverse,PayTypeTaxFlat,PayTypeTaxFlatReverse,PayTypeCertificate,PayTypeCertificateReverse);
        #27..29
        */
        //end;
}

