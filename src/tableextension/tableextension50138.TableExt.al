tableextension 50138 HIStableextension50138 extends "KVSPSA Job BudgetLine Template"
{
    // #1..31
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-11  stw     55           No Automatic Creation of Sales Budget
    //                         185          New Field 50610 Effort Type Code
    //                         697          New Fields: Purchase by Vendor, Direct Unit Cost (LCY)
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS301  2021-09-01  DAKO    200053730    New Field "Budget Calculation"
    fields
    {


        //Unsupported feature: Code Modification on "Quantity(Field 11).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //start psa04.ms
        if Quantity <> 0 then
          TestField("No.");

        PSPLineTemplate.Get("Template No.","PSP Template Line No.");
        if PSPLineTemplate."Invoicing Type" = PSPLineTemplate."Invoicing Type"::"without Calc." then
          "Invoicing Quantity" := 0
        else
          "Invoicing Quantity" := CalcInvoicingQuantity(Quantity);
        Validate("Invoicing Quantity");
        //stop psa04.ms
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..4
        // START KVS001.stw
        // PSPLineTemplate.GET("Template No.","PSP Template Line No.");
        // IF PSPLineTemplate."Invoicing Type" = PSPLineTemplate."Invoicing Type"::"without Calc." THEN
        //  "Invoicing Quantity" := 0
        // ELSE
        //  "Invoicing Quantity" := CalcInvoicingQuantity(Quantity);
        // VALIDATE("Invoicing Quantity");
        // STOP KVS001.stw
        //stop psa04.ms
        */
        //end;
        field(50000; "HISPurchase By Vendor"; Code[20])
        {
            Caption = 'Purchase By Vendor';
            DataClassification = ToBeClassified;
            Description = 'KVS001.stw';
            TableRelation = Vendor;

            trigger OnLookup()
            var
                VendLoc: Record Vendor;
                ExtPSAJobBudgetLineTemplLoc: Codeunit "Ext. PSA Job Budget Line Templ";
            begin
                // START KVS001.stw
                if ExtPSAJobBudgetLineTemplLoc.LookupVendor(Rec, VendLoc) then begin
                    Validate("HISPurchase By Vendor", VendLoc."No.");
                end;
                // STOP KVS001.stw
            end;
        }
        field(50001; "HISDirect Unit Cost (LCY)"; Decimal)
        {
            AutoFormatType = 2;
            Caption = 'Direct Unit Cost (LCY)';
            DataClassification = ToBeClassified;
            Description = 'KVS001.stw';
        }
        field(50050; "HISBudget Calculation"; Boolean)
        {
            Caption = 'Budget Calculation';
            DataClassification = ToBeClassified;
            Description = 'HIS301.DAKO';
        }
        field(50610; "HISEffort Type Code"; Code[20])
        {
            Caption = 'Effort Type Code';
            DataClassification = ToBeClassified;
            Description = 'KVS001.stw';
            TableRelation = "HISEffort Type";
        }
    }
}

