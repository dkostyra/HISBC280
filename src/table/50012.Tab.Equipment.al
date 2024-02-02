table 50012 HISEquipment
{
    // New Status "lost"

    Caption = 'Equipment';
    DataCaptionFields = "Equipment No.", Type, "No.", Description;
    DrillDownPageID = "HISEquipment List";
    LookupPageID = "HISEquipment List";

    fields
    {
        field(1; ID; Integer)
        {
            AutoIncrement = true;
            Caption = 'ID';
        }
        //field(2; Type; Option)
        field(2; Type; enum HISEquipmentTypes)
        {
            Caption = 'Type';
            // OptionCaption = ' ,Equipment,Resource,Dimension,Document,License,Occupational safety';
            // OptionMembers = " ",Equipment,Resource,Dimension,Document,License,"Occupational safety";

            trigger OnValidate()
            begin
                if Type <> Type::Dimension then
                    "Dimension Code" := '';

                if Type = Type::Document then begin
                    "Internal Test" := true;
                    Responsible := GetResourceFromUser;
                end;
            end;
        }
        field(3; "No."; Code[20])
        {
            Caption = 'No.';
            TableRelation = IF (Type = CONST(Equipment)) "Fixed Asset"."No."
            ELSE
            IF (Type = CONST(Resource)) Resource."No."
            ELSE
            IF (Type = CONST(Dimension)) "Dimension Value".Code WHERE("Dimension Code" = FIELD("Dimension Code"))
            ELSE
            IF (Type = CONST("Occupational safety")) Resource."No.";

            trigger OnValidate()
            var
                rFixAsset: Record "Fixed Asset";
                rResource: Record Resource;
                rDimMap: Record "HISDimension Mapping";
                rDimVal: Record "Dimension Value";
                rEquip: Record HISEquipment;
            begin
                if xRec."No." <> '' then
                    if not Confirm(txtChangeNo, false, "Equipment No.", xRec."No.") then
                        Error(txtBreak);
                if "No." <> '' then begin
                    rEquip.SetRange(Type, Type);
                    rEquip.SetRange("Dimension Code", "Dimension Code");
                    rEquip.SetRange("No.", "No.");
                    rEquip.SetFilter("Equipment No.", '<>%1', "Equipment No.");
                    if rEquip.FindFirst then
                        Error(txtAlreadyExists, Type, "Dimension Code", "No.");
                end;

                if Type in [Type::Equipment, Type::License] then begin
                    if rFixAsset.Get("No.") then begin
                        if (Description <> '') and (rFixAsset.Description <> '') then begin
                            if Confirm(txtOverwriteDescr, false, Description, rFixAsset.Description) then
                                Description := rFixAsset.Description;
                        end else
                            if Description = '' then
                                Description := rFixAsset.Description;
                        if "Vendor No." = '' then
                            "Vendor No." := rFixAsset."Vendor No.";
                        if "Serial No." = '' then
                            "Serial No." := rFixAsset."Serial No.";
                    end;
                end;

                if Type in [Type::Resource, Type::"Occupational safety"] then begin
                    if rResource.Get("No.") then begin
                        //rResource.CALCFIELDS("Agiles Substitute No.");
                        rResource.TestField(Blocked, false);
                        Description := rResource.Name;
                        Responsible := rResource."HISAgiles Substitute No.";
                    end;
                end;

                if Type = Type::Dimension then begin
                    rDimVal.Get("Dimension Code", "No.");
                    rDimVal.TestField(Blocked, false);
                    if rDimMap.Get("Dimension Code", "No.") then begin
                        if (Description <> '') and (rDimMap.Description <> '') then begin
                            if Confirm(txtOverwriteDescr, false, Description, rDimMap.Description) then
                                Description := rDimMap.Description;
                        end else
                            if Description = '' then
                                Description := rDimMap.Description;
                        if "Serial No. Manufacturer" = '' then
                            "Serial No. Manufacturer" := rDimMap.Number;
                        if rDimMap."Responsible Type" = rDimMap."Responsible Type"::Resource then
                            Responsible := rDimMap."Responsible Code";
                    end;
                end;
                //TestExistingEntries;
            end;
        }
        field(4; Description; Text[100])
        {
            Caption = 'Description';
        }
        field(5; "Dimension Code"; Code[20])
        {
            Caption = 'Dimension Code';
            TableRelation = Dimension.Code;

            trigger OnValidate()
            begin
                //TestExistingEntries;
            end;
        }
        field(6; "Equipment No."; Code[20])
        {
            Caption = 'Equipment No.';
            DataClassification = CustomerContent;
        }
        field(10; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            TableRelation = Vendor."No.";
        }
        field(11; "Vendor Name"; Text[100])
        {
            CalcFormula = Lookup(Vendor.Name WHERE("No." = FIELD("Vendor No.")));
            Caption = 'Vendor Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(12; Manufacturer; Text[50])
        {
            Caption = 'Manufacturer';
        }
        field(13; "Serial No."; Text[50])
        {
            Caption = 'Serial No.';
        }
        field(14; Model; Text[30])
        {
            Caption = 'Model';
        }
        field(15; "Serial No. Manufacturer"; Text[30])
        {
            Caption = 'Serial No. Manufacturer';
        }
        field(16; "Tool Type"; Text[30])
        {
            Caption = 'Tool Type';
        }
        field(17; Accessories; Text[250])
        {
            Caption = 'Detailed Description';
        }
        field(18; "Only internal use"; Boolean)
        {
            Caption = 'Only internal use';
        }
        field(19; "Purchase Price"; Decimal)
        {
            Caption = 'Purchase Price';
        }
        field(20; Responsible; Code[20])
        {
            Caption = 'Responsible';
            TableRelation = Resource."No.";

            trigger OnValidate()
            var
                rResource: Record Resource;
                DimMap: Record "HISDimension Mapping";
                Job: Record Job;
                JobList: Page "Job List";
            begin
                if rResource.Get(Responsible) then
                    "Responsible Name" := rResource.Name;
                if (Responsible <> '') and (Responsible <> xRec.Responsible) then begin
                    "Responsible from" := Today;
                    "Responsible to" := 0D;
                    Status_old := Status_old::"loaned out";
                    Status := Status::"loaned out";
                    "Block Reason" := 0;
                    "Location Code" := '';
                    Modify;
                    CreateNewHandOverEntry;
                    Commit;
                    if Type = Type::Dimension then begin
                        TestField("Dimension Code");
                        TestField("No.");
                        if DimMap.Get("Dimension Code", "No.") then begin
                            DimMap."Responsible Type" := DimMap."Responsible Type"::Resource;
                            DimMap.Validate("Responsible Code", Responsible);
                            if rResource."Global Dimension 1 Code" <> DimMap."Job Cost Center" then begin
                                Job.SetRange("Global Dimension 1 Code", rResource."Global Dimension 1 Code");
                                JobList.LookupMode(true);
                                JobList.SetTableView(Job);
                                if JobList.RunModal = ACTION::LookupOK then begin
                                    JobList.GetRecord(Job);
                                    DimMap.Validate("Job No.", Job."No.");
                                end;
                            end;
                            DimMap.Modify;
                        end;
                    end;
                end;
            end;
        }
        field(21; "Responsible Name"; Text[100])
        {
            Caption = 'Responsible Name';
            Editable = true;
        }
        field(22; Region; Text[30])
        {
            Caption = 'Region';
            TableRelation = "Country/Region".Name;
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(23; "Responsible from"; Date)
        {
            Caption = 'Respronsible from';

            trigger OnValidate()
            var
                rEqEntry: Record "HISEquipment Check Entry";
            begin
                if "Responsible from" <> 0D then begin
                    rEqEntry.SetRange("Equipment No.", "Equipment No.");
                    rEqEntry.SetRange("Entry Type", rEqEntry."Entry Type"::handover);
                    rEqEntry.SetRange("Handover to Resource No.", Responsible);
                    if rEqEntry.FindLast then begin
                        rEqEntry.Date := "Responsible from";
                        rEqEntry.Modify;
                    end;
                end;
            end;
        }
        field(24; "Responsible to"; Date)
        {
            Caption = 'Responsible to';
        }
        field(25; Repository; Text[50])
        {
            Caption = 'Repository';
        }
        field(26; "Assigned to Vehicle"; Code[20])
        {
            Caption = 'Assigned to Vehicle';
            TableRelation = "Dimension Value".Code WHERE("Dimension Code" = CONST('KFZ'));
        }
        field(27; "Order No."; Code[20])
        {
            Caption = 'Order No.';
            TableRelation = "Purchase Header"."No." WHERE("Document Type" = CONST(Order));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;

            trigger OnValidate()
            var
                irOrderHeader: Record "Purchase Header";
                irArchorderHeader: Record "Purchase Header Archive";
            begin
                if irOrderHeader.Get(irOrderHeader."Document Type"::Order, "Order No.") then begin
                    "Vendor No." := irOrderHeader."Buy-from Vendor No.";
                    "Acquisition date" := irOrderHeader."Document Date";
                end else
                    if irArchorderHeader.Get(irArchorderHeader."Document Type"::Order, "Order No.") then begin
                        "Vendor No." := irArchorderHeader."Buy-from Vendor No.";
                        "Acquisition date" := irArchorderHeader."Document Date";
                    end;
            end;
        }
        field(28; "Order Line No."; Integer)
        {
            Caption = 'Order Line No.';
            TableRelation = "Purchase Line"."Line No." WHERE("Document Type" = CONST(Order),
                                                              "Document No." = FIELD("Order No."));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;

            trigger OnValidate()
            var
                irOrderLine: Record "Purchase Line";
                irArchOrderLine: Record "Purchase Line Archive";
            begin
                if irOrderLine.Get(irOrderLine."Document Type"::Order, "Order No.", "Order Line No.") then begin
                    "Purchase Price" := irOrderLine."Unit Cost (LCY)";
                    if Description = '' then
                        Description := irOrderLine.Description;
                    if Model = '' then
                        Model := CopyStr(irOrderLine."Description 2", 1, 30);
                end else begin
                    if ("Order No." <> '') and ("Order Line No." <> 0) then begin
                        irArchOrderLine.SetRange("Document Type", irArchOrderLine."Document Type"::Order);
                        irArchOrderLine.SetRange("No.", "Order No.");
                        irArchOrderLine.SetRange("Line No.", "Order Line No.");
                        if irArchOrderLine.FindLast then begin
                            "Purchase Price" := irArchOrderLine."Unit Cost (LCY)";
                            if Description = '' then
                                Description := irArchOrderLine.Description;
                            if Model = '' then
                                Model := CopyStr(irArchOrderLine."Description 2", 1, 30);
                        end;
                    end;
                end;

            end;
        }
        field(30; "Acquisition date"; Date)
        {
            Caption = 'Acquisition date';
        }
        field(31; "Test Overdue"; Boolean)
        {
            CalcFormula = Exist("HISEquipment Check Entry" WHERE(Date = FIELD(FILTER("Date Filter")),
                                                               "Equipment No." = FIELD("Equipment No."),
                                                               Open = CONST(true)));
            Caption = 'Test overdue';
            Editable = false;
            FieldClass = FlowField;
        }
        field(32; "Latest Test Date"; Date)
        {
            CalcFormula = Max("HISEquipment Check Entry".Date WHERE("Equipment No." = FIELD("Equipment No."),
                                                                  "Entry Type" = CONST(test),
                                                                  Open = CONST(false)));
            Caption = 'Latest Test Date';
            Editable = false;
            FieldClass = FlowField;
        }
        field(33; "Next Test Date"; Date)
        {
            CalcFormula = Min("HISEquipment Check Entry".Date WHERE("Equipment No." = FIELD("Equipment No."),
                                                                  "Entry Type" = CONST(test),
                                                                  Open = CONST(true)));
            Caption = 'Next Test Date';
            Editable = false;
            FieldClass = FlowField;
        }
        field(34; "Next Test Type"; Code[10])
        {
            CalcFormula = Min("HISEquipment Check Entry"."Test Type" WHERE("Equipment No." = FIELD("Equipment No."),
                                                                         "Entry Type" = CONST(test),
                                                                         Open = CONST(true)));
            Caption = 'Next Test Type';
            Editable = false;
            FieldClass = FlowField;
        }
        //field(35; "Latest Test Result"; Option)
        field(35; "Latest Test Result"; enum HISEquipmentTestResults)
        {
            CalcFormula = Lookup("HISEquipment Check Entry"."Test Result" WHERE("Equipment No." = FIELD("Equipment No."),
                                                                              "Entry Type" = CONST(test),
                                                                              Open = CONST(false),
                                                                              Date = FIELD("Latest Test Date")));
            Caption = 'Latest Test Result';
            Editable = false;
            FieldClass = FlowField;
            // OptionCaption = ' ,not applicable,blocked,okay,not okay';
            // OptionMembers = " ","not applicable",blocked,okay,"not okay";
        }
        field(36; "Test Mandatory"; Boolean)
        {
            Caption = 'Test Mandatory';
        }
        field(37; Status_old; Option)
        {
            Caption = 'Status_old';
            Editable = false;
            OptionCaption = ' ,loaned out,under repair,scrapped,blocked,new,lost';
            OptionMembers = " ","loaned out","under repair",scrapped,blocked,new,lost;
        }
        field(38; "Posted Purchase Invoice No."; Code[20])
        {
            Caption = 'Posted Purchase Invoice No.';
            TableRelation = "Purch. Inv. Header"."No.";

            trigger OnValidate()
            var
                irPurchInvHeader: Record "Purch. Inv. Header";
            begin
                if irPurchInvHeader.Get("Posted Purchase Invoice No.") then begin
                    "Vendor No." := irPurchInvHeader."Buy-from Vendor No.";
                    "Acquisition date" := irPurchInvHeader."Document Date";
                end;
            end;
        }
        field(39; "Posted Purch. Invoice Line No."; Integer)
        {
            Caption = 'Posted Purch. Invoice Line No.';
            TableRelation = "Purch. Inv. Line"."Line No." WHERE("Document No." = FIELD("Posted Purchase Invoice No."));

            trigger OnValidate()
            var
                irPurchInvLine: Record "Purch. Inv. Line";
            begin
                if irPurchInvLine.Get("Posted Purchase Invoice No.", "Posted Purch. Invoice Line No.") then begin
                    "Purchase Price" := irPurchInvLine."Unit Cost (LCY)";
                    if Description = '' then
                        Description := irPurchInvLine.Description;
                    if Model = '' then
                        Model := CopyStr(irPurchInvLine."Description 2", 1, 30);
                    /*
                    IF "Order No." = '' THEN BEGIN
                      IF irPurchInvLine."Order No." <> '' THEN BEGIN
                        "Order No." := irPurchInvLine."Order No.";
                        "Order Line No." := irPurchInvLine."Order Line No.";
                      END;
                    END;
                    */
                end;

            end;
        }
        field(40; Picture; BLOB)
        {
            Caption = 'Picture';
            SubType = Bitmap;
        }
        field(41; "Date Filter"; Date)
        {
            Caption = 'Date Filter';
            FieldClass = FlowFilter;
        }
        field(42; "Path to Picture"; Text[250])
        {
        }
        field(50; "Category Code"; Code[20])
        {
            Caption = 'Category Code';
            TableRelation = "HISEquipment Category".Code;
        }
        field(51; "Category Description"; Text[50])
        {
            CalcFormula = Lookup("HISEquipment Category".Description WHERE(Code = FIELD("Category Code")));
            Caption = 'Caregory Description';
            FieldClass = FlowField;
        }
        field(60; "Internal Test"; Boolean)
        {
            Caption = 'Internal Test';
        }
        field(61; "Test Responsibility"; Code[20])
        {
            Caption = 'Test Responsibility';
            TableRelation = IF ("Internal Test" = CONST(false)) Vendor."No."
            ELSE
            IF ("Internal Test" = CONST(true)) Resource."No.";
        }
        field(65; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(70; "Cost Center Code"; Code[20])
        {
            CalcFormula = Lookup(Resource."Global Dimension 1 Code" WHERE("No." = FIELD(Responsible)));
            Caption = 'Cost Center Code';
            FieldClass = FlowField;
        }
        field(80; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            Editable = false;
            TableRelation = Location.Code;

            trigger OnValidate()
            var
                rEqEntry: Record "HISEquipment Check Entry";
                rLoc: Record Location;
                rResource: Record Resource;
            begin
                if rLoc.Get("Location Code") then begin
                    Responsible := rLoc."HISWhse. Clerk No.";
                    rLoc.CalcFields("HISWhse. Clerk Name");
                    "Responsible Name" := rLoc."HISWhse. Clerk Name";
                    "Responsible from" := Today;
                    "Responsible to" := 0D;
                    CreateNewHandOverEntry;
                end;
            end;
        }
        field(90; "Main Equipment No."; Integer)
        {
            Caption = 'Main Equipment No.';
            TableRelation = HISEquipment."Equipment No.";

            trigger OnValidate()
            begin
                if "Belongs to Equipment No." = "Equipment No." then
                    Error(MainEqNoErr, "Belongs to Equipment No.");
            end;
        }
        field(91; "Belongs to Equipment No."; Code[20])
        {
            Caption = 'Belongs to Equipment No.';
            DataClassification = CustomerContent;
            TableRelation = HISEquipment."Equipment No.";
        }
        field(92; "Guarantee Range"; DateFormula)
        {
            Caption = 'Guarantee Range';

            trigger OnValidate()
            begin
                "Guarantee Ending Date" := CalcDate("Guarantee Range", "Acquisition date");
            end;
        }
        field(93; "Guarantee Ending Date"; Date)
        {
            Caption = 'Guarantee Ending Date';
        }
        field(94; "Auto Resource Insert"; Boolean)
        {
            Caption = 'Auto Resource Insert';
            DataClassification = CustomerContent;
        }
        field(100; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            DataClassification = CustomerContent;
            TableRelation = "No. Series";
        }
        //field(110; Status; Option)
        field(110; Status; enum HISEquipmentStatus)
        {
            Caption = 'Status';
            DataClassification = ToBeClassified;
            // OptionCaption = 'ready,loaned out,under repair,blocked';
            // OptionMembers = ready,"loaned out","under repair",blocked;
        }
        //field(111; "Block Reason"; Option)
        field(111; "Block Reason"; enum HISEquipmentBlockReasons)
        {
            Caption = 'Block Reason';
            DataClassification = ToBeClassified;
            // OptionCaption = ' ,disposed,Loss,back to owner,sold,spare parts dispenser';
            // OptionMembers = " ",disposed,Loss,"back to owner",sold,"spare parts dispenser";

            trigger OnValidate()
            begin
                TestField(Status, Status::blocked);
            end;
        }
        field(5702; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            TableRelation = "Item Category";

            trigger OnValidate()
            begin

                //IF "Item Category Code" <> xRec."Item Category Code" THEN BEGIN
                //  IF NOT ProductGrp.GET("Item Category Code","Product Group Code") THEN
                //    VALIDATE("Product Group Code",'')
                //  ELSE
                //    VALIDATE("Product Group Code");
                //END;
            end;
        }
        field(5704; "Product Group Code"; Code[20])
        {
            Caption = 'Product Group Code';
            TableRelation = IF ("Item Category Code" = FILTER(<> '')) "Item Category".Code WHERE("Parent Category" = FIELD("Item Category Code"))
            ELSE
            IF ("Item Category Code" = CONST('')) "Item Category".Code WHERE("Parent Category" = FILTER(<> ''));

            trigger OnValidate()
            var
                MyNo2: Text;
                ItemCat: Record "Item Category";
            begin
                if ItemCat.Get("Product Group Code") then
                    if ItemCat."Parent Category" <> '' then
                        "Item Category Code" := ItemCat."Parent Category";
            end;
        }
        field(5706; "Item Category Description"; Text[100])
        {
            CalcFormula = Lookup("Item Category".Description WHERE(Code = FIELD("Item Category Code")));
            Caption = 'Item Category Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5708; "Product Group Description"; Text[100])
        {
            CalcFormula = Lookup("Item Category".Description WHERE(Code = FIELD("Product Group Code")));
            Caption = 'Product Group Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50000; "Archived ECM"; Boolean)
        {
            Caption = 'Archived in ECM';
        }
        field(50001; RecID; RecordID)
        {
            Caption = 'RecID';
            Description = 'TKFW6.0.3';
        }
        field(50002; RecIDtxt; Text[80])
        {
            Caption = 'RecID Text';
            Description = 'TKFW6.0.3';
        }
        field(50003; "Last Modified"; DateTime)
        {
            Caption = 'Last Modified';
        }
        field(50004; "Last Modified UserID"; Code[50])
        {
            Caption = 'Last Modified UserID';
            DataClassification = EndUserIdentifiableInformation;
            TableRelation = User."User Name";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(50005; "Insert Date"; DateTime)
        {
            Caption = 'Insert Date';
        }
        field(50006; "Insert UserID"; Code[50])
        {
            Caption = 'Insert UserID';
            DataClassification = EndUserIdentifiableInformation;
            TableRelation = User."User Name";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(50010; "Trigger Test Type"; Code[10])
        {
            Caption = 'Trigger Test Type';

            trigger OnValidate()
            var
                rTestType: Record "HISEquipment Test Type";
                rEqEntry: Record "HISEquipment Check Entry";
            begin
                if "Trigger Test Type" <> '' then begin
                    if "Trigger Date" <> 0D then begin
                        rTestType.Get("Trigger Test Type");
                        rEqEntry.SetRange("Equipment No.", "Equipment No.");
                        rEqEntry.SetRange("Test Type", rTestType.Code);
                        if rEqEntry.FindFirst then
                            exit;
                        rEqEntry.Init;
                        rEqEntry."Equipment No." := "Equipment No.";
                        rEqEntry."Entry Type" := rEqEntry."Entry Type"::test;
                        rEqEntry."Entry Date" := Today;
                        rEqEntry.Date := "Trigger Date";
                        rEqEntry."Test Type" := "Trigger Test Type";
                        rEqEntry.Open := true;
                        rEqEntry."User ID" := UserId;
                        rEqEntry.Insert(true);
                        if (rTestType."Test Mandatory") and ("Test Mandatory" = false) then begin
                            "Test Mandatory" := true;
                            Modify;
                        end;
                    end;
                end;
            end;
        }
        field(50011; "Trigger Date"; Date)
        {
            Caption = 'Trigger Date';
        }
        // field(50020; "Birth Date"; Date)
        // {
        //     CalcFormula = Lookup("Employee/T"."Date of Birth" WHERE("No." = FIELD("No.")));
        //     Caption = 'Birth Date';
        //     Editable = false;
        //     FieldClass = FlowField;
        // }
        field(50021; "Resource blocked"; Boolean)
        {
            CalcFormula = Lookup(Resource.Blocked WHERE("No." = FIELD("No.")));
            Caption = 'Resource blocked';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50022; "Area"; Text[50])
        {
            Caption = 'Area';
            FieldClass = Normal;
        }
        field(50023; Site; Text[50])
        {
            Caption = 'Site';
            FieldClass = Normal;
        }
        field(50024; "Resource Name"; Text[100])
        {
            CalcFormula = Lookup(Resource.Name WHERE("No." = FIELD("No.")));
            Caption = 'Resource Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50030; "Agiles Substitute No."; Code[50])
        {
            CalcFormula = Lookup(Resource."HISAgiles Substitute No." WHERE("No." = FIELD(Responsible)));
            Caption = 'Agiles Substitute No.';
            Editable = false;
            FieldClass = FlowField;
        }
        // field(50031; "Agiles Substitute Name"; Text[90])
        // {
        //     CalcFormula = Lookup("aWF - Employee".Name WHERE(Code = FIELD("Agiles Substitute No.")));
        //     Caption = 'Agiles Substitute Name';
        //     Editable = false;
        //     FieldClass = FlowField;
        // }
        field(50050; "Contract No."; Text[30])
        {
            Caption = 'Contract No.';
            DataClassification = ToBeClassified;
        }
        field(50051; "Contract monthly rate"; Decimal)
        {
            Caption = 'Contract monthly rate';
            DataClassification = ToBeClassified;
        }
        field(50052; "Contract Begin Date"; Date)
        {
            Caption = 'Contract Begin Date';
            DataClassification = ToBeClassified;
        }
        field(50053; "Contract Ending Date"; Date)
        {
            Caption = 'Contract Ending Date';
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                if ("Contract Ending Date" <> 0D) and ("Contract Latest Termination" <> EmptyDF) then
                    "Contract Latest Term. Date" := CalcDate("Contract Latest Termination", "Contract Ending Date");
            end;
        }
        field(50054; "Contractual Performance"; Decimal)
        {
            Caption = 'Contractual Performance p.a.';
            DataClassification = ToBeClassified;
        }
        field(50055; "Contractual Performance UoM"; Code[20])
        {
            Caption = 'Contractual Performance UoM';
            DataClassification = ToBeClassified;
            TableRelation = "Unit of Measure".Code;
        }
        field(50056; "Contract total running Time"; Decimal)
        {
            Caption = 'Contract total running Time (month)';
            DataClassification = ToBeClassified;
        }
        field(50057; "Contract running Time"; Decimal)
        {
            Caption = 'Contract running Time';
            DataClassification = ToBeClassified;
        }
        field(50058; "Contract Latest Termination"; DateFormula)
        {
            Caption = 'Contract Latest Termination';
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                if ("Contract Ending Date" <> 0D) and ("Contract Latest Termination" <> EmptyDF) then
                    "Contract Latest Term. Date" := CalcDate("Contract Latest Termination", "Contract Ending Date");
            end;
        }
        field(50059; "Contract Gross List Price"; Decimal)
        {
            Caption = 'Contract Gross List Price';
            DataClassification = ToBeClassified;
        }
        field(50060; "Contract Comment"; Text[250])
        {
            Caption = 'Contract Comment';
            DataClassification = ToBeClassified;
        }
        field(50061; "Contract First Registr. Date"; Date)
        {
            Caption = 'Contract First Registr. Date';
            DataClassification = ToBeClassified;
        }
        field(50062; "Contract Successor necessary"; Boolean)
        {
            Caption = 'Contract Successor necessary';
            DataClassification = ToBeClassified;
        }
        field(50063; "Order Successor to"; Date)
        {
            Caption = 'Order Successor to';
            DataClassification = ToBeClassified;
        }
        field(50064; "Succsessor ordered"; Boolean)
        {
            Caption = 'Succsessor ordered';
            DataClassification = ToBeClassified;
        }
        field(50065; "Successor Equipment No."; Code[20])
        {
            Caption = 'Successor Equipment No.';
            DataClassification = ToBeClassified;
            TableRelation = HISEquipment."Equipment No.";
        }
        field(50066; "Contract Latest Term. Date"; Date)
        {
            Caption = 'Contract Latest Term. Date';
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "Equipment No.")
        {
            Clustered = true;
        }
        key(Key2; ID)
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        rEqEntry: Record "HISEquipment Check Entry";
        rSpare: Record "HISEquipment Spare Part";
    begin
        // RecordLinkLib.DeleteRecordLinks(RecID);
        // rEqEntry.SetRange("Equipment No.", "Equipment No.");
        // rEqEntry.DeleteAll;
        // rSpare.SetRange("No.", "Equipment No.");
        // rSpare.DeleteAll;
    end;

    trigger OnInsert()
    var
        GLSetup: Record "General Ledger Setup";
    begin
        if "Equipment No." = '' then begin
            GLSetup.Get;
            GLSetup.TestField("HISEquipment Nos.");
            NoSeriesMgt.InitSeries(GLSetup."HISEquipment Nos.", xRec."No. Series", 0D, "Equipment No.", "No. Series");
        end;
        SetRecordID;
        "Insert Date" := CurrentDateTime;
        "Insert UserID" := UserId;
    end;

    trigger OnModify()
    begin
        SetRecordID;
        "Last Modified" := CurrentDateTime;
        "Last Modified UserID" := UserId;
    end;

    var
        txtAlreadyExists: Label '%1 %2 %3 already exists!';
        EntryExistsErr: Label '%1 %2 %3 cannot be changed because of existing entries!';
        txtOverwriteDescr: Label 'Do you want to overwrite Description %1 with %2?';
        txtChangeNo: Label 'Equipment %1 is already assigned to %2. Doc you really want to change the assignment?';
        txtBreak: Label 'Processing has been interrupted.';
        //RecordLinkLib: Codeunit "Record Link Lib";
        FixAssetExistsErr: Label 'Fixed Asset %1 already exists.';
        ResourceExistsErr: Label 'Resource %1 already exists.';
        DimensionExistsErr: Label 'Dimension %1 already exists.';
        ConfNoOfNew: Label 'Do you want to create %1 Equipment Records?';
        //ProductGrp: Record "Product Group";
        MainEqNoErr: Label 'It is not possible to assign Equipment No. %1 as Main Equipment.';
        fQtyInput: Page "HISQuantity Enter";
        txtInsertFromPurchorder: Label 'Please enter the Quantity of new Equipment Cards';
        NoSeriesMgt: Codeunit NoSeriesManagement;
        EmptyDF: DateFormula;

    local procedure CreateNewHandOverEntry()
    var
        rEQEntry: Record "HISEquipment Check Entry";
    begin
        rEQEntry.Init;
        rEQEntry."Equipment No." := "Equipment No.";
        rEQEntry."Entry Type" := rEQEntry."Entry Type"::handover;
        rEQEntry."Entry Date" := Today;
        rEQEntry.Date := Today;
        rEQEntry."Handover to Resource No." := Responsible;
        rEQEntry."Handover to Resouce Name" := "Responsible Name";
        rEQEntry.Insert(true);
    end;

    procedure SetDateFilter()
    begin
        SetRange("Date Filter", 0D, WorkDate - 1);
    end;

    local procedure TestExistingEntries()
    var
        rEQEntry: Record "HISEquipment Check Entry";
    begin
        rEQEntry.SetRange("Equipment No.", "Equipment No.");
        if rEQEntry.FindFirst then
            Error(EntryExistsErr, xRec.Type, xRec."Dimension Code", xRec."No.");
    end;

    procedure SetRecordID()
    var
        RecRefLoc: RecordRef;
    begin
        RecRefLoc.GetTable(Rec);
        RecID := RecRefLoc.RecordId;
        RecIDtxt := Format(RecRefLoc.RecordId);
    end;

    procedure InsertFromResource(pResource: Record Resource)
    var
        rEq: Record HISEquipment;
        fEq: Page "HISEquipment Card";
    begin
        rEq.SetRange(Type, rEq.Type::Resource);
        rEq.SetRange("No.", pResource."No.");
        if rEq.FindFirst then
            Error(ResourceExistsErr, pResource."No.");
        rEq.Reset;
        rEq.Init;
        rEq.Type := rEq.Type::Resource;
        rEq."No." := pResource."No.";
        rEq.Description := pResource.Name;
        rEq.Status_old := rEq.Status_old::new;
        rEq.Status := rEq.Status::ready;
        rEq."Block Reason" := rEq."Block Reason"::Empty;
        rEq.Insert(true);
        Commit;
        fEq.SetRecord(rEq);
        fEq.RunModal;
    end;

    procedure InsertFromDimension(pDimVal: Record "Dimension Value")
    var
        rEq: Record HISEquipment;
        fEq: Page "HISEquipment Card";
        rDimMap: Record "HISDimension Mapping";
    begin
        rEq.SetRange(Type, rEq.Type::Dimension);
        rEq.SetRange("Dimension Code", pDimVal."Dimension Code");
        rEq.SetRange("No.", pDimVal.Code);
        if rEq.FindFirst then
            Error(DimensionExistsErr, pDimVal.Code);
        rEq.Reset;
        rEq.Init;
        rEq.Type := rEq.Type::Dimension;
        rEq."Dimension Code" := pDimVal."Dimension Code";
        rEq."No." := pDimVal.Code;
        rEq.Description := pDimVal.HISDescription;
        rEq.Status_old := rEq.Status_old::new;
        rEq.Status := rEq.Status::ready;
        rEq."Block Reason" := rEq."Block Reason"::Empty;
        rEq.Insert(true);
        rDimMap.SetRange("Dimension Code", pDimVal."Dimension Code");
        rDimMap.SetRange("Dimension Value Code", pDimVal.Code);
        rDimMap.SetRange("Responsible Type", rDimMap."Responsible Type"::Resource);
        if rDimMap.FindFirst then begin
            if rDimMap."Responsible Code" <> '' then begin
                rEq.Validate(Responsible, rDimMap."Responsible Code");
                rEq.Status_old := rEq.Status_old::"loaned out";
                rEq.Status := rEq.Status::"loaned out";
                rEq."Block Reason" := rEq."Block Reason"::Empty;
            end;
            rEq."Serial No." := rDimMap.Number;
        end;
        rEq.Modify;
        Commit;
        fEq.SetRecord(rEq);
        fEq.RunModal;
    end;

    procedure InsertFromPurchInv(pPurchInvLine: Record "Purch. Inv. Line")
    var
        rEq: Record HISEquipment;
        fEq: Page "HISEquipment Card";
        NoOfRemaining: Integer;
        i: Integer;
    begin
        rEq.SetRange("Posted Purchase Invoice No.", pPurchInvLine."Document No.");
        rEq.SetRange("Posted Purch. Invoice Line No.", pPurchInvLine."Line No.");
        if rEq.FindLast then
            NoOfRemaining := Round(pPurchInvLine."Quantity (Base)", 1) - rEq.Count
        else
            NoOfRemaining := Round(pPurchInvLine."Quantity (Base)", 1);

        //IF rEq.FINDFIRST THEN
        //  ERROR(ErrInvoiceLineExists,pPurchInvLine."Document No.",pPurchInvLine."Line No.");

        //IF pPurchInvLine."Order No." <> '' THEN BEGIN
        //  rEq.RESET;
        //  rEq.SETRANGE("Order No.",pPurchInvLine."Order No.");
        //  rEq.SETRANGE("Order Line No.",pPurchInvLine."Order Line No.");
        //  IF rEq.FINDFIRST THEN
        //    ERROR(ErrInvoiceLineExists,pPurchInvLine."Document No.",pPurchInvLine."Line No.");
        //END;
        if NoOfRemaining > 0 then begin
            fQtyInput.SetQuantity(NoOfRemaining, txtInsertFromPurchorder);
            fQtyInput.LookupMode(true);
            if fQtyInput.RunModal = ACTION::LookupOK then begin
                NoOfRemaining := fQtyInput.GetQuantity;
            end else
                Error('');
        end;
        if NoOfRemaining > 0 then begin
            //ERROR(ErrOrderLineExists,pPurchOrderLine."Document No.",pPurchOrderLine."Line No.");
            rEq.LockTable(true);
            if pPurchInvLine.Type in [pPurchInvLine.Type::"Fixed Asset", pPurchInvLine.Type::Resource] then
                NoOfRemaining := 1;
            if not Confirm(ConfNoOfNew, true, NoOfRemaining) then
                exit;
            for i := 1 to NoOfRemaining do begin
                rEq.Reset;
                Clear(rEq);
                rEq.Init;
                case pPurchInvLine.Type of
                    pPurchInvLine.Type::"Fixed Asset":
                        begin
                            rEq.Type := rEq.Type::Equipment;
                            rEq.Validate("No.", pPurchInvLine."No.");
                        end;
                    pPurchInvLine.Type::Resource:
                        begin
                            rEq.Type := rEq.Type::Resource;
                            rEq.Validate("No.", pPurchInvLine."No.");
                        end;
                    else begin
                        rEq.Type := rEq.Type::Equipment;
                    end;
                end;  //CASE
                rEq.Description := pPurchInvLine.Description;
                rEq.Validate("Posted Purchase Invoice No.", pPurchInvLine."Document No.");
                rEq.Validate("Posted Purch. Invoice Line No.", pPurchInvLine."Line No.");
                rEq.Validate("Order No.", pPurchInvLine."Order No.");
                rEq.Validate("Order Line No.", pPurchInvLine."Order Line No.");
                rEq.Status_old := rEq.Status_old::new;
                rEq.Status := rEq.Status::ready;
                rEq."Block Reason" := rEq."Block Reason"::Empty;
                rEq.Insert(true);
                Commit;
            end;
        end;

        fEq.SetRecord(rEq);
        fEq.RunModal;
    end;

    procedure InsertFromFixedAsset(pFixAsset: Record "Fixed Asset")
    var
        rEq: Record HISEquipment;
        fEq: Page "HISEquipment Card";
        rFAEntry: Record "FA Ledger Entry";
        rPurchInvLine: Record "Purch. Inv. Line";
    begin
        rEq.SetRange(Type, rEq.Type::Equipment);
        rEq.SetRange("No.", pFixAsset."No.");
        if rEq.FindFirst then
            Error(FixAssetExistsErr, pFixAsset."No.");
        rEq.Reset;
        rEq.Init;
        rEq.Type := rEq.Type::Equipment;
        rEq."No." := pFixAsset."No.";
        rEq.Description := pFixAsset.Description;
        rEq."Vendor No." := pFixAsset."Vendor No.";
        rEq.Status_old := rEq.Status_old::new;
        rEq.Status := rEq.Status::ready;
        rEq."Block Reason" := rEq."Block Reason"::Empty;
        rEq.Insert(true);
        Commit;
        rFAEntry.SetRange("FA No.", pFixAsset."No.");
        rFAEntry.SetRange("Document Type", rFAEntry."Document Type"::Invoice);
        if rFAEntry.FindFirst then begin
            rEq.Validate("Posted Purchase Invoice No.", rFAEntry."Document No.");
            rPurchInvLine.SetRange("Document No.", rFAEntry."Document No.");
            rPurchInvLine.SetRange(Type, rPurchInvLine.Type::"Fixed Asset");
            rPurchInvLine.SetRange("No.", pFixAsset."No.");
            if rPurchInvLine.FindFirst then
                rEq.Validate("Posted Purch. Invoice Line No.", rPurchInvLine."Line No.");
            rEq.Modify;
        end;
        fEq.SetRecord(rEq);
        fEq.RunModal;
    end;

    procedure InsertFromPurchOrder(pPurchOrderLine: Record "Purchase Line")
    var
        rEq: Record HISEquipment;
        fEq: Page "HISEquipment Card";
        fEqList: Page "HISEquipment List";
        i: Integer;
        NoOfRemaining: Integer;
        rPurchLineRel: Record "CDC Purchase Line Relationship";
        txtErrNoPurchLineExists: Label 'To create a relation to Equipment from a Purchase Invoice, you need to connect your Invoice Line with a Order Line (Function "Get order Lines DC"), ';
    begin
        if pPurchOrderLine."Document Type" = pPurchOrderLine."Document Type"::Order then begin
            rEq.SetRange("Order No.", pPurchOrderLine."Document No.");
            rEq.SetRange("Order Line No.", pPurchOrderLine."Line No.");
        end else begin
            // Check Purch.-Line Relation
            rPurchLineRel.SetRange("Document Type", pPurchOrderLine."Document Type");
            rPurchLineRel.SetRange("Document No.", pPurchOrderLine."Document No.");
            rPurchLineRel.SetRange("Document Line No.", pPurchOrderLine."Line No.");
            rPurchLineRel.SetRange("Related Document Type", rPurchLineRel."Related Document Type"::Order);
            if not rPurchLineRel.FindLast then
                Error(txtErrNoPurchLineExists);

            rEq.SetRange("Order No.", rPurchLineRel."Related Document No.");
            rEq.SetRange("Order Line No.", rPurchLineRel."Related Line No.");
        end;
        if rEq.FindLast then
            NoOfRemaining := Round(pPurchOrderLine."Quantity (Base)", 1) - rEq.Count
        else
            NoOfRemaining := Round(pPurchOrderLine."Quantity (Base)", 1);
        if NoOfRemaining > 0 then begin
            fQtyInput.SetQuantity(NoOfRemaining, txtInsertFromPurchorder);
            fQtyInput.LookupMode(true);
            if fQtyInput.RunModal = ACTION::LookupOK then begin
                NoOfRemaining := fQtyInput.GetQuantity;
            end else
                NoOfRemaining := 0;
        end;
        if NoOfRemaining > 0 then begin
            //ERROR(ErrOrderLineExists,pPurchOrderLine."Document No.",pPurchOrderLine."Line No.");
            rEq.LockTable(true);
            if pPurchOrderLine.Type in [pPurchOrderLine.Type::"Fixed Asset", pPurchOrderLine.Type::Resource] then
                NoOfRemaining := 1;
            if not Confirm(ConfNoOfNew, true, NoOfRemaining) then
                exit;
            for i := 1 to NoOfRemaining do begin
                rEq.Reset;
                Clear(rEq);
                rEq.Init;
                case pPurchOrderLine.Type of
                    pPurchOrderLine.Type::"Fixed Asset":
                        begin
                            rEq.Type := rEq.Type::Equipment;
                            rEq.Validate("No.", pPurchOrderLine."No.");
                        end;
                    pPurchOrderLine.Type::Resource:
                        begin
                            rEq.Type := rEq.Type::Resource;
                            rEq.Validate("No.", pPurchOrderLine."No.");
                        end;
                    else begin
                        rEq.Type := rEq.Type::Equipment;
                    end;
                end;  //CASE

                rEq.Description := pPurchOrderLine.Description;
                if pPurchOrderLine."Document Type" = pPurchOrderLine."Document Type"::Invoice then begin
                    rEq.Validate("Order No.", rPurchLineRel."Related Document No.");
                    rEq.Validate("Order Line No.", rPurchLineRel."Related Line No.");
                end else begin
                    rEq.Validate("Order No.", pPurchOrderLine."Document No.");
                    rEq.Validate("Order Line No.", pPurchOrderLine."Line No.");
                end;
                rEq.Status_old := rEq.Status_old::new;
                rEq.Status := rEq.Status::ready;
                rEq."Block Reason" := rEq."Block Reason"::Empty;
                rEq.Insert(true);
                Commit;
            end;
        end;
        if rEq.Count > 1 then begin
            fEqList.SetTableView(rEq);
            fEqList.RunModal;
        end else begin
            if rEq.FindLast then begin
                fEq.SetRecord(rEq);
                fEq.RunModal;
            end;
        end;
    end;

    procedure InsertFromArchPurchOrder(pArchOrderLine: Record "Purchase Line Archive")
    var
        rEq: Record HISEquipment;
        fEq: Page "HISEquipment Card";
        i: Integer;
        NoOfRemaining: Integer;
        PurchInvLine: Record "Purch. Inv. Line";
    begin
        rEq.SetRange("Order No.", pArchOrderLine."Document No.");
        rEq.SetRange("Order Line No.", pArchOrderLine."Line No.");
        if rEq.FindLast then
            NoOfRemaining := Round(pArchOrderLine."Quantity (Base)", 1) - rEq.Count
        else
            NoOfRemaining := Round(pArchOrderLine."Quantity (Base)", 1);

        if NoOfRemaining > 0 then begin
            fQtyInput.SetQuantity(NoOfRemaining, txtInsertFromPurchorder);
            fQtyInput.LookupMode(true);
            if fQtyInput.RunModal = ACTION::LookupOK then begin
                NoOfRemaining := fQtyInput.GetQuantity;
            end else
                Error('');
        end;

        if NoOfRemaining > 0 then begin
            //ERROR(ErrOrderLineExists,pArchOrderLine."Document No.",pArchOrderLine."Line No.");
            rEq.LockTable(true);
            if pArchOrderLine.Type in [pArchOrderLine.Type::"Fixed Asset", pArchOrderLine.Type::Resource] then
                NoOfRemaining := 1;
            if not Confirm(ConfNoOfNew, true, NoOfRemaining) then
                exit;
            for i := 1 to NoOfRemaining do begin
                rEq.Reset;
                Clear(rEq);
                rEq.Init;
                case pArchOrderLine.Type of
                    pArchOrderLine.Type::"Fixed Asset":
                        begin
                            rEq.Type := rEq.Type::Equipment;
                            rEq.Validate("No.", pArchOrderLine."No.");
                        end;
                    pArchOrderLine.Type::Resource:
                        begin
                            rEq.Type := rEq.Type::Resource;
                            rEq.Validate("No.", pArchOrderLine."No.");
                        end;
                    else begin
                        rEq.Type := rEq.Type::Equipment;
                    end;
                end;  //CASE

                rEq.Description := pArchOrderLine.Description;
                rEq.Validate("Order No.", pArchOrderLine."Document No.");
                rEq.Validate("Order Line No.", pArchOrderLine."Line No.");
                PurchInvLine.Reset;
                PurchInvLine.SetRange("Order No.", pArchOrderLine."Document No.");
                PurchInvLine.SetRange("Order Line No.", pArchOrderLine."Line No.");
                if PurchInvLine.FindFirst then begin
                    rEq.Validate("Posted Purchase Invoice No.", PurchInvLine."Document No.");
                    rEq.Validate("Posted Purch. Invoice Line No.", PurchInvLine."Line No.");
                end;
                rEq.Insert(true);
                rEq.Status_old := rEq.Status_old::new;
                rEq.Status := rEq.Status::ready;
                rEq."Block Reason" := rEq."Block Reason"::Empty;
                Commit;
            end;
        end;

        fEq.SetRecord(rEq);
        fEq.RunModal;
    end;

    procedure CopyEquipment(pSourceEqRec: Record HISEquipment)
    var
        rDestEqRec: Record HISEquipment;
        txtCopyEq: Label 'New Equipment No. %1 %2 created.';
        rSourceSP: Record "HISEquipment Spare Part";
        rDestRP: Record "HISEquipment Spare Part";
    begin
        rDestEqRec.Init;
        rDestEqRec.TransferFields(pSourceEqRec, false);
        rDestEqRec.Status_old := rDestEqRec.Status_old::new;
        rDestEqRec.Status := rDestEqRec.Status::ready;
        rDestEqRec."Block Reason" := rDestEqRec."Block Reason"::Empty;
        rDestEqRec."Serial No. Manufacturer" := '';
        rDestEqRec.Responsible := '';
        rDestEqRec."Responsible Name" := '';
        rDestEqRec.Insert(true);
        rSourceSP.SetRange("No.", pSourceEqRec."Equipment No.");
        if rSourceSP.FindSet(false) then
            repeat
                rDestRP.Init;
                rDestRP.TransferFields(rSourceSP, true);
                rDestRP."No." := rDestEqRec."Equipment No.";
                rDestRP.Insert;
            until rSourceSP.Next = 0;
        Message(txtCopyEq, rDestEqRec."Equipment No.", rDestEqRec.Description);
    end;

    procedure UpdateReleations(pEqNo: Code[20])
    var
        irEq: Record HISEquipment;
        irPurchLine: Record "Purchase Line";
        irPurchInvLine: Record "Purch. Inv. Line";
    begin
        if pEqNo <> '' then
            irEq.SetRange("Equipment No.", pEqNo);
        if irEq.FindSet(true) then
            repeat
                if (irEq."Order Line No." = 0) and (irEq."Posted Purch. Invoice Line No." <> 0) then begin
                    if irPurchInvLine.Get(irEq."Posted Purchase Invoice No.", irEq."Posted Purch. Invoice Line No.") then begin
                        if irPurchInvLine."Order No." <> '' then begin
                            irEq.Validate("Order No.", irPurchInvLine."Order No.");
                            irEq.Validate("Order Line No.", irPurchInvLine."Order Line No.");
                            irEq.Modify;
                        end;
                    end;
                end;
                if (irEq."Order Line No." <> 0) and (irEq."Posted Purch. Invoice Line No." = 0) then begin
                    irPurchInvLine.SetRange("Order No.", irEq."Order No.");
                    irPurchInvLine.SetRange("Order Line No.", irEq."Order Line No.");
                    if irPurchInvLine.FindLast then begin
                        irEq.Validate("Posted Purchase Invoice No.", irPurchInvLine."Document No.");
                        irEq.Validate("Posted Purch. Invoice Line No.", irPurchInvLine."Line No.");
                        irEq.Modify;
                    end;
                end;
            until irEq.Next = 0;
    end;

    procedure AssistEdit(OldEq: Record HISEquipment): Boolean
    var
        rEq: Record HISEquipment;
        GLSetup: Record "General Ledger Setup";
    begin
        with rEq do begin
            rEq := Rec;
            GLSetup.Get;
            GLSetup.TestField("HISEquipment Nos.");
            if NoSeriesMgt.SelectSeries(GLSetup."HISEquipment Nos.", OldEq."No. Series", "No. Series") then begin
                GLSetup.Get;
                GLSetup.TestField("HISEquipment Nos.");
                NoSeriesMgt.SetSeries("Equipment No.");
                Rec := rEq;
                exit(true);
            end;
        end;
    end;

    local procedure GetResourceFromUser(): Code[20]
    var
        UserSetup: Record "User Setup";
    begin
        UserSetup.Get(UserId);
        UserSetup.TestField("KVSPSAResource No.");
        exit(UserSetup."KVSPSAResource No.");
    end;
}

