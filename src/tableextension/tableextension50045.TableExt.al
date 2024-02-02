tableextension 50045 HIStableextension50045 extends "Requisition Line"
{
    // #1..139
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-09  stw     195          New Field 90000 "Job No. Filter" Code20, Vendor NAme
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS146  2020-10-29  DAKO    HIS146       New Fields "Ship-to Vendor No.", "Ship-to Vendor Address", "Ship-to Customer No.", "Ship-to Vendor Address", "Ship-to Job Address"
    //                                              New Key Worksheet Template Name,Journal Batch Name,Vendor No.,Sell-to Customer No.,Ship-to Code,Order Address Code,
    //                                                      Ship-to Vendor No.,Ship-to Vendor Address,Ship-to Customer No.,Ship-to Customer Address,Currency Code,Ref. Order Type,Ref. Order Status,Ref. Order No.,Location Code,Transfer-from Code
    //                                              New Key Worksheet Template Name,Journal Batch Name,Vendor No.,Sell-to Customer No.,Ship-to Code,Order Address Code,
    //                                                      Ship-to Vendor No.,Ship-to Vendor Address,Ship-to Customer No.,Ship-to Customer Address,Currency Code,Location Code,Transfer-from Code,Blanket Order No.,Blanket Order Line No.
    // 002 HIS216  2021-02-26  DAKO    200046442    Fieldlength of "Vendor Item No."  = 30
    // 003 HIS259  2021-05-17  DAKO    200044608    New Fields "Causer of Demand", "Causer of Demand Name"
    fields
    {
        modify("Vendor Item No.")
        {

            //Unsupported feature: Property Modification (Data type) on ""Vendor Item No."(Field 22)".

            Description = 'HIS: Length extended';
        }


        //Unsupported feature: Code Modification on ""Vendor No."(Field 9).OnValidate".

        //trigger "(Field 9)()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        CheckActionMessageNew;
        "Order Address Code" := '';
        if "Vendor No." <> '' then
        #4..55
          BANFPurchPriceCalcMgt.FindReqLinePricePseudoItem(Rec,FieldNo("No."));
        end;
        //stop zpe-003.mmi
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..58

        // START KVS001.stw
        CalcFields("Vendor Name");
        // STOP KVS001.stw
        */
        //end;
        field(50000; "HISCustomer Reference"; Code[30])
        {
            Caption = 'Customer Reference';
            DataClassification = CustomerContent;
            Description = 'HIS146.DAKO';
            TableRelation = "HISCustomer Reference"."Customer Reference No.";

            trigger OnLookup()
            var
                rJob: Record Job;
                rCustRef: Record "HISCustomer Reference";
                fCustRef: Page "HISCustomer References";
            begin
                // HIS126.DAKO++
                rJob.Get("KVSPSAJob No.");
                FilterGroup(2);
                rCustRef.SetRange("Job No.", rJob."No.");
                FilterGroup(0);
                rCustRef.SetRange(Treated, false);
                fCustRef.LookupMode := true;
                fCustRef.SetTableView(rCustRef);
                if fCustRef.RunModal = ACTION::LookupOK then begin
                    fCustRef.GetRecord(rCustRef);
                    "HISCustomer Reference" := rCustRef."Customer Reference No.";
                end;
                // HIS126.DAKO--
            end;
        }
        field(50001; "HISShip-to Vendor No."; Code[20])
        {
            Caption = 'Ship-to Vendor No.';
            DataClassification = CustomerContent;
            Description = 'HIS146.DAKO';
            TableRelation = Vendor;

            trigger OnValidate()
            begin
                // HIS135.dako++
                "HISShip-to Customer No." := '';
                "HISShip-to Customer Address" := '';
                if "HISShip-to Vendor No." = '' then
                    "HISShip-to Vendor Address" := '';
                // HIS135.dako--
            end;
        }
        field(50002; "HISShip-to Vendor Address"; Code[10])
        {
            Caption = 'Ship-to Vendor Address';
            DataClassification = CustomerContent;
            Description = 'HIS146.DAKO';
            TableRelation = "Order Address".Code WHERE("Vendor No." = FIELD("HISShip-to Vendor No."));
        }
        field(50003; "HISShip-to Customer No."; Code[20])
        {
            Caption = 'Ship-to Customer No.';
            DataClassification = CustomerContent;
            Description = 'HIS146.DAKO';
            TableRelation = Customer;

            trigger OnValidate()
            begin
                // HIS135.dako++
                "HISShip-to Vendor No." := '';
                "HISShip-to Vendor Address" := '';
                if "HISShip-to Customer No." = '' then
                    "HISShip-to Customer Address" := '';
                // HIS135.dako--
            end;
        }
        field(50004; "HISShip-to Customer Address"; Code[10])
        {
            Caption = 'Ship-to Customer Address';
            DataClassification = CustomerContent;
            Description = 'HIS146.DAKO';
            TableRelation = "Ship-to Address".Code WHERE("Customer No." = FIELD("HISShip-to Customer No."));
        }
        field(50005; "HISShip-to Job Address"; Boolean)
        {
            Caption = 'Ship-to Job Address';
            DataClassification = CustomerContent;
            Description = 'HIS146.DAKO';

            trigger OnValidate()
            var
                lrJob: Record Job;
            begin
                // HIS146.dako++
                if "HISShip-to Job Address" then begin
                    TestField("KVSPSAJob No.");
                    lrJob.Get("KVSPSAJob No.");
                    Validate("HISShip-to Customer No.", lrJob."Sell-to Customer No.");
                    if lrJob."Ship-to Code" <> '' then
                        Validate("HISShip-to Customer Address", lrJob."Ship-to Code");
                end else
                    Validate("HISShip-to Customer No.", '');
                // HIS146.dako--
            end;
        }
        field(50006; "HISTo-Do No."; Code[10])
        {
            Caption = 'To-Do No.';
            DataClassification = CustomerContent;
            Description = 'HIS146.DAKO';
            Editable = true;

            trigger OnLookup()
            var
                JobBudgetLineLoc: Record "KVSPSA Job Budget Line";
                JobBudgetLinePageLoc: Page KVSPSAJobBudgetList;
            begin
                TestField("KVSPSAJob No.");
                JobBudgetLinePageLoc.LookupMode(true);

                JobBudgetLineLoc.SetCurrentKey("Job No.", Active, "To-Do No.");
                JobBudgetLineLoc.SetRange("Job No.", "KVSPSAJob No.");
                JobBudgetLineLoc.SetRange(Active, true);
                JobBudgetLinePageLoc.SetTableView(JobBudgetLineLoc);
                if "KVSPSATo-Do No." <> '' then begin
                    JobBudgetLineLoc.SetRange("To-Do No.", "KVSPSATo-Do No.");
                    if JobBudgetLineLoc.FindFirst then
                        JobBudgetLinePageLoc.SetRecord(JobBudgetLineLoc);
                    JobBudgetLineLoc.SetRange("To-Do No.");
                end;

                if JobBudgetLinePageLoc.RunModal = ACTION::LookupOK then begin
                    JobBudgetLinePageLoc.GetRecord(JobBudgetLineLoc);
                    Validate("KVSPSATo-Do No.", JobBudgetLineLoc."To-Do No.");
                end;
            end;

            trigger OnValidate()
            var
                JobBudgetLineLoc: Record "KVSPSA Job Budget Line";
                ResourceLoc: Record Resource;
                oldWorkTypeCodeLoc: Code[20];
            begin
            end;
        }
        field(50007; "HISVendor Name"; Text[100])
        {
            CalcFormula = Lookup(Vendor.Name WHERE("No." = FIELD("Vendor No.")));
            Caption = 'Vendor Name';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50030; "HISCauser of Demand"; Code[50])
        {
            Caption = 'Causer of Demand Code';
            DataClassification = EndUserIdentifiableInformation;
            Description = 'HIS259.DAKO';
            TableRelation = "User Setup"."User ID";
        }
        field(50031; "HISCauser of Demand Name"; Text[80])
        {
            CalcFormula = Lookup(User."Full Name" WHERE("User Name" = FIELD("HISCauser of Demand")));
            Caption = 'Causer of Demand Name';
            Description = 'HIS259.DAKO';
            Editable = false;
            FieldClass = FlowField;
        }
        field(90000; "HISJob No. Filter"; Code[20])
        {
            CalcFormula = Lookup("Requisition Line"."KVSPSAJob No." WHERE("KVSPSAJob No." = FIELD("KVSPSAJob No.")));
            Caption = 'Job No. Filter';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
    }
    // keys
    // {
    //     key(Key1; "Worksheet Template Name", "Journal Batch Name", "Vendor No.", "Sell-to Customer No.", "Ship-to Code", "Order Address Code", "Ship-to Vendor No.", "Ship-to Vendor Address", "Ship-to Customer No.", "Ship-to Customer Address", "Currency Code", "Ref. Order Type", "Ref. Order Status", "Ref. Order No.", "Location Code", "Transfer-from Code")
    //     {
    //     }
    //     key(Key2; "Worksheet Template Name", "Journal Batch Name", "Vendor No.", "Sell-to Customer No.", "Ship-to Code", "Order Address Code", "Ship-to Vendor No.", "Ship-to Vendor Address", "Ship-to Customer No.", "Ship-to Customer Address", "Currency Code", "Location Code", "Transfer-from Code", "Blanket Order No.", "Blanket Order Line No.")
    //     {
    //     }
    //     key(Key3; "Worksheet Template Name", "Journal Batch Name", "Job No.", "Vendor No.", "Sell-to Customer No.", "Ship-to Code", "Order Address Code", "Ship-to Vendor No.", "Ship-to Vendor Address", "Ship-to Customer No.", "Ship-to Customer Address", "Currency Code", "Ref. Order Type", "Ref. Order Status", "Ref. Order No.", "Location Code", "Transfer-from Code")
    //     {
    //     }
    //     key(Key4; "Worksheet Template Name", "Journal Batch Name", "Job No.", "Vendor No.", "Sell-to Customer No.", "Ship-to Code", "Order Address Code", "Ship-to Vendor No.", "Ship-to Vendor Address", "Ship-to Customer No.", "Ship-to Customer Address", "Currency Code", "Location Code", "Transfer-from Code", "Blanket Order No.", "Blanket Order Line No.")
    //     {
    //     }
    // }
}

