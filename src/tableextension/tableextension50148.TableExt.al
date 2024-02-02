tableextension 50148 HIStableextension50148 extends "KVSPSAJob Document Header"
{
    // #1..32
    // 
    // 006 KVS024  2020-05-04  stw     1109         New Field Ship-to Contact No.
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-12  stw     195          New Field 90000 "Job No. Filter" Code20
    //                         932          Insert new fields
    //                                       50000 "Purchaser Code" (Code10)
    //                                       50001 "Your order" (Text20)
    //                                       50002 "Order No." (Text20)
    //                                       50003 "Total Gross Weight" (Decimal)
    //                                       50004 "Shipping Contact" (Text50)
    //                         1109         New Field Ship-to Contact No.
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 KVS024  2020-05-04  stw     1109         New Field Ship-to Contact No.
    fields
    {
        field(50000; "HISPurchaser Code"; Code[20])
        {
            Caption = 'Purchaser Code';
            DataClassification = ToBeClassified;
            Description = 'KVS001.stw';
            TableRelation = "Salesperson/Purchaser";
        }
        field(50001; "HISYour order"; Text[20])
        {
            Caption = 'Your order';
            DataClassification = ToBeClassified;
            Description = 'KVS001.stw';
        }
        field(50002; "HISOrder No."; Text[20])
        {
            Caption = 'Order No.';
            DataClassification = ToBeClassified;
            Description = 'KVS001.stw';
        }
        field(50003; "HISTotal Gross Weight"; Decimal)
        {
            CalcFormula = Sum("KVSPSAJob Document Line"."HISTotal Gross Weight" WHERE("Document Type" = FIELD("Document Type"),
                                                                              "Document No." = FIELD("No."),
                                                                              Type = CONST(Item)));
            Caption = 'Total Gross Weight';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50004; "HISShipping Contact"; Text[100])
        {
            Caption = 'Shipping Contact';
            DataClassification = ToBeClassified;
            Description = 'KVS001.stw';
        }
        field(50010; "HISShip-to Contact No."; Code[20])
        {
            Caption = 'Ship-to Contact No.';
            DataClassification = ToBeClassified;
            Description = 'HIS068';
            TableRelation = Contact;

            trigger OnValidate()
            var
                rContact: Record Contact;
            begin
                // HIS068.DAKO++
                if rContact.Get("HISShip-to Contact No.") then begin
                    "Ship-to Name" := rContact.Name;
                    "Ship-to Name 2" := rContact."Name 2";
                    //"Ship-to Name 3" := rContact."Name 3";
                    "Ship-to Address" := rContact.Address;
                    "Ship-to Address 2" := rContact."Address 2";
                    "Ship-to City" := rContact.City;
                    "Ship-to Country/Region Code" := rContact."Country/Region Code";
                    "Ship-to County" := rContact.County;
                    "Ship-to Post Code" := rContact."Post Code";
                    "Ship-to Code" := '';
                end;
                // HIS068.DAKO--
            end;
        }
        field(90000; "HISJob No. Filter"; Code[20])
        {
            CalcFormula = Lookup("KVSPSAJob Document Header"."Job No." WHERE("Job No." = FIELD("Job No.")));
            Caption = 'Job No. Filter';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
    }


    //Unsupported feature: Code Modification on "GetNoSeriesCode(PROCEDURE 5025855)".

    //procedure GetNoSeriesCode();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    if "Document Type" = "Document Type"::"Internal Job Order" then
      exit(JobSetup."Int. Order Nos.")
    else
      exit(JobSetup."Job Shipment Nos.");
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    // HIS376.DAKO++
    if "No. Series" <> '' then
      exit("No. Series");
    // HIS376.DAKO--
    #1..4
    */
    //end;


    //Unsupported feature: Code Modification on "PrintDocument(PROCEDURE 5025851)".

    //procedure PrintDocument();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    DocumentPrint.PrintJobDocuments(Rec);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    // HIS069.DAKO++ + KVS001.stw
    OnBeforePrint(Rec);
    // HIS069.DAKO-- + KVS001.stw
    DocumentPrint.PrintJobDocuments(Rec);
    */
    //end;

    local procedure _KVSF_()
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePrint(var JobDocumentHeaderVar: Record "KVSPSAJob Document Header")
    begin
    end;
}

