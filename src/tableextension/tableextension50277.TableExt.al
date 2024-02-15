tableextension 50277 HIStableextension50277 extends "CRK Setup"
{
    // #1..16
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-16  stw     0217         New Fields: 50000 - 50004
    // 002 2023-04-17  YZH     HOER46-21    New Fields: 50005 - 50008
    //                                      change captionML on field 50000 - 50003
    fields
    {
        modify(Period)
        {

            //Unsupported feature: Property Modification (InitValue) on "Period(Field 66)".

            Caption = 'Formula Periodstart';
        }
        modify("Detailfield Destination")
        {
            OptionCaption = 'Normal,Mandatory,Disabled,Invisible,Mandatory and disabled';

            //Unsupported feature: Property Modification (OptionString) on ""Detailfield Destination"(Field 186)".

        }
        modify("Detailfield Purpose")
        {
            OptionCaption = 'Normal,Mandatory,Disabled,Invisible,Mandatory and disabled';

            //Unsupported feature: Property Modification (OptionString) on ""Detailfield Purpose"(Field 187)".

        }
        modify("Mailadress Travelcounter")
        {
            Description = 'wird bei Dienstereiseantrag zusätzlich adressiert';
        }
        modify("EMail Applier")
        {
            Caption = 'additional recipients official travel';
            Description = 'für "Mail Prüfung an weitere Empfänger"';
        }

        //Unsupported feature: Property Insertion (Enabled) on ""EMail Carpark"(Field 528)".



        //Unsupported feature: Code Insertion on ""Gen. Journal Template Payroll"(Field 140)".

        //trigger OnLookup(var Text: Text): Boolean
        //begin
        /*
        WagePostingFacade.LookupTemplate("Gen. Journal Template Payroll");
        Validate("Gen. Journal Template Payroll");
        */
        //end;


        //Unsupported feature: Code Insertion on ""Gen. Journal Template Payroll"(Field 140)".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //begin
        /*
        WagePostingFacade.CheckTemplate("Gen. Journal Template Payroll");
        if "Gen. Journal Template Payroll" <> xRec."Gen. Journal Template Payroll" then
          "Gen. Reg. Journal Batch Payr." := '';
        */
        //end;

        //Unsupported feature: Property Deletion (Editable) on ""Gen. Journal Template Payroll"(Field 140)".



        //Unsupported feature: Code Modification on ""Pay Type M"(Field 1001).OnLookup".

        //trigger OnLookup(var Text: Text): Boolean
        //>>>> ORIGINAL CODE:
        //begin
        /*
        {IF "Payroll Version" = "Payroll Version"::Lessor THEN
          PayLessor.LookupPayType("Pay Type M");
        IF "Payroll Version" = "Payroll Version"::Napa THEN
          PayNapa.LookupPayType("Pay Type M"); }
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        WagePostingFacade.LookupPayType("Pay Type M");
        */
        //end;


        //Unsupported feature: Code Modification on ""Pay Type M"(Field 1001).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //CALCFIELDS("Payroll Version");
        {IF "Payroll Version" = "Payroll Version"::Lessor THEN
          PayLessor.CheckPayType("Pay Type M");
        IF "Payroll Version" = "Payroll Version"::Napa THEN
          PayNapa.CheckPayType("Pay Type M");}
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        WagePostingFacade.CheckPayType("Pay Type M");
        */
        //end;


        //Unsupported feature: Code Modification on "ObjectIDImportInterfaceData(Field 5040).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        CalcFields(ObjectIDImportInterfaceData);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        CalcFields(ObjectNameImportInterfaceData);
        */
        //end;


        //Unsupported feature: Code Modification on "ObjectIDProcessInterfaceData(Field 5060).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        CalcFields(ObjectIDProcessInterfaceData);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        CalcFields(ObjectNameProcessInterfaceData);
        */
        //end;
        // field(420; HISReasonMandRejectTravelRequest; Boolean)
        // {
        //     Caption = 'Reason mandatory if travel request is rejected';
        // }
        // field(430; HISReasonMandRejectFactExam; Boolean)
        // {
        //     Caption = 'Reason mandatory if factual examination is rejected';
        // }
        // field(750; HISPeriodendFormula; DateFormula)
        // {
        //     Caption = 'Formula Periodend';
        //     InitValue = 'CM';
        // }
        // field(1050; HISDateForPayrollTransfer; Option)
        // {
        //     Caption = 'Date for Payroll Transfer';
        //     Description = 'Welches Datum soll für die Lohnübertragung verwendet werden';
        //     OptionCaption = 'Account Date,Posting Date';
        //     OptionMembers = "Account Date","Posting Date";
        // }
        // field(3045; HISReCalcMealDeductionUnvisible; Boolean)
        // {
        //     Caption = 'Ignore recalculation meal deduction';
        // }
        field(50000; "HISDaily Total"; Decimal)
        {
            Caption = 'Daily Total (Arrival / departure days)';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
        }
        field(50001; "HISVoucherTypeLodging fix rate"; Code[20])
        {
            Caption = 'Voucher Type Lodging fix rate (Arrival / departure days)';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            TableRelation = "CRK Voucher Type";
        }
        field(50002; "HISVoucherType Lodging taxable"; Code[20])
        {
            Caption = 'Voucher Type Lodging fix rate taxable Freileit (Arrival / departure days)';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            TableRelation = "CRK Voucher Type";
        }
        field(50003; "HISVoucher Type Lodging taxed"; Code[20])
        {
            Caption = 'Voucher Type Lodging flat taxed Freileit (Arrival / departure days)';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            TableRelation = "CRK Voucher Type";
        }
        field(50004; "HISTravel-Type Freileitung"; Code[20])
        {
            Caption = 'Travel-Type Freileitung';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            TableRelation = "CRK Travel Type";
        }
        field(50005; "HISDaily Total 2"; Decimal)
        {
            Caption = 'Daily Total (during the travel)';
            DataClassification = ToBeClassified;
            Description = 'KVS002.YZH';
        }
        field(50006; "HISVouchTypeLodging fix rate 2"; Code[20])
        {
            Caption = 'Voucher Type Lodging fix rate (during the travel)';
            DataClassification = ToBeClassified;
            Description = 'KVS002.YZH';
            TableRelation = "CRK Voucher Type";
        }
        field(50007; "HISVoucherTypeLodgingtaxable 2"; Code[20])
        {
            Caption = 'Voucher Type Lodging fix rate taxable Freileit (during the travel)';
            DataClassification = ToBeClassified;
            Description = 'KVS002.YZH';
            TableRelation = "CRK Voucher Type";
        }
        field(50008; "HISVoucherType Lodging taxed 2"; Code[20])
        {
            Caption = 'Voucher Type Lodging flat taxed Freileit (during the travel)';
            DataClassification = ToBeClassified;
            Description = 'KVS002.YZH';
            TableRelation = "CRK Voucher Type";
        }
    }
    // ToDo : GetCaptions from OtherTableHooks
    procedure GetPeriodStartCaption() rCaption: Text
    begin
        //rCaption := OtherTableHooks.GetSetupPeriodStartDateCaption(Rec);
    end;

    procedure GetPeriodEndCaption() rCaption: Text
    begin
        //rCaption := OtherTableHooks.GetSetupPeriodEndDateCaption(Rec);
    end;

    procedure PayrollNeedPayTypes(): Boolean
    begin
        //exit(OtherTableHooks.PayrollNeedPayTypes());
    end;

    procedure PayrollNeedReversePayTypes(): Boolean
    begin
        //exit(OtherTableHooks.PayrollNeedReversePayTypes());
    end;

    var
    //OtherTableHooks: Codeunit "CRK Other Table Hooks";
}

