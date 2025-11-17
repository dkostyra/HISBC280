table 50012 HISEquipment
{
    Caption = 'Equipment';
    DataCaptionFields = "Equipment No.", Type, "No.", Description;
    DataClassification = CustomerContent;
    DrillDownPageId = "HISEquipment List";
    LookupPageId = "HISEquipment List";

    fields
    {
        field(1; ID; Integer)
        {
            AutoIncrement = true;
            Caption = 'ID';
        }
        field(2; Type; Enum HISEquipmentType)
        {
            Caption = 'Type';

            trigger OnValidate()
            begin
                if Type <> Type::Dimension then
                    "Dimension Code" := '';

                if Type = Type::Document then begin
                    "Internal Test" := true;
                    Responsible := GetResourceFromUser();
                end;
            end;
        }
        field(3; "No."; Code[20])
        {
            Caption = 'No.';
            TableRelation = if (Type = const(Equipment)) "Fixed Asset"."No."
            else
            if (Type = const(Resource)) Resource."No."
            else
            if (Type = const(Dimension)) "Dimension Value".Code where("Dimension Code" = field("Dimension Code"))
            else
            if (Type = const("Occupational Safety")) Resource."No.";

            trigger OnValidate()
            var
                DimensionValue: Record "Dimension Value";
                FixedAsset: Record "Fixed Asset";
                DimensionMapping: Record "HISDimension Mapping";
                Equipment: Record HISEquipment;
                Resource: Record Resource;
            begin
                if xRec."No." <> '' then
                    if not Confirm(QuestChangeAssignmentLabel, false, "Equipment No.", xRec."No.") then
                        Error(BreakLabel);
                if "No." <> '' then begin
                    Equipment.SetRange(Type, Type);
                    Equipment.SetRange("Dimension Code", "Dimension Code");
                    Equipment.SetRange("No.", "No.");
                    Equipment.SetFilter("Equipment No.", '<>%1', "Equipment No.");
                    if not Equipment.IsEmpty then
                        Error(ErrAlreadyExistsLabel, Type, "Dimension Code", "No.");
                end;

                if Type in [Type::Equipment, Type::License] then
                    if FixedAsset.Get("No.") then begin
                        if (Description <> '') and (FixedAsset.Description <> '') then begin
                            if Confirm(QuestOverwriteDescriptionLabel, false, Description, FixedAsset.Description) then
                                Description := FixedAsset.Description;
                        end else
                            if Description = '' then
                                Description := FixedAsset.Description;
                        if "Vendor No." = '' then
                            "Vendor No." := FixedAsset."Vendor No.";
                        if "Serial No." = '' then
                            "Serial No." := FixedAsset."Serial No.";
                    end;

                if Type in [Type::Resource, Type::"Occupational Safety"] then
                    if Resource.Get("No.") then begin
                        Resource.TestField(Blocked, false);
                        Description := Resource.Name;
                        Responsible := CopyStr(Resource."HISAgiles Substitute No.", 1, MaxStrLen(Responsible));
                    end;

                if Type = Type::Dimension then begin
                    DimensionValue.Get("Dimension Code", "No.");
                    DimensionValue.TestField(Blocked, false);
                    if DimensionMapping.Get("Dimension Code", "No.") then begin
                        if (Description <> '') and (DimensionMapping.Description <> '') then begin
                            if Confirm(QuestOverwriteDescriptionLabel, false, Description, DimensionMapping.Description) then
                                Description := DimensionMapping.Description;
                        end else
                            if Description = '' then
                                Description := DimensionMapping.Description;
                        if "Serial No. Manufacturer" = '' then
                            "Serial No. Manufacturer" := DimensionMapping.Number;
                        if DimensionMapping."Responsible Type" = DimensionMapping."Responsible Type"::Resource then
                            Responsible := DimensionMapping."Responsible Code";
                    end;
                end;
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
        }
        field(6; "Equipment No."; Code[20])
        {
            Caption = 'Equipment No.';
        }
        field(10; "Vendor No."; Code[20])
        {
            Caption = 'Vendor No.';
            TableRelation = Vendor."No.";
        }
        field(11; "Vendor Name"; Text[100])
        {
            CalcFormula = lookup(Vendor.Name where("No." = field("Vendor No.")));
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
                DimensionMapping: Record "HISDimension Mapping";
                Job: Record Job;
                Resource: Record Resource;
                JobList: Page "Job List";
            begin
                if Resource.Get(Responsible) then
                    "Responsible Name" := Resource.Name;
                if (Responsible <> '') and (Responsible <> xRec.Responsible) then begin
                    "Responsible from" := Today;
                    "Responsible to" := 0D;
                    Status_old := Status_old::"loaned out";
                    Status := Status::LoandedOut;
                    "Block Reason" := Enum::HISEquipmentBlockReason::" ";
                    "Location Code" := '';
                    Modify();
                    CreateNewHandOverEntry();
                    Commit();
                    if Type = Type::Dimension then begin
                        TestField("Dimension Code");
                        TestField("No.");
                        if DimensionMapping.Get("Dimension Code", "No.") then begin
                            DimensionMapping."Responsible Type" := DimensionMapping."Responsible Type"::Resource;
                            DimensionMapping.Validate("Responsible Code", Responsible);
                            if Resource."Global Dimension 1 Code" <> DimensionMapping."Job Cost Center" then begin
                                Job.SetRange("Global Dimension 1 Code", Resource."Global Dimension 1 Code");
                                JobList.LookupMode(true);
                                JobList.SetTableView(Job);
                                if JobList.RunModal() = Action::LookupOK then begin
                                    JobList.GetRecord(Job);
                                    DimensionMapping.Validate("Job No.", Job."No.");
                                end;
                            end;
                            DimensionMapping.Modify();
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
            ValidateTableRelation = false;
        }
        field(23; "Responsible from"; Date)
        {
            Caption = 'Respronsible from';

            trigger OnValidate()
            var
                EquipmentCheckEntry: Record "HISEquipment Check Entry";
            begin
                if "Responsible from" <> 0D then begin
                    EquipmentCheckEntry.SetRange("Equipment No.", "Equipment No.");
                    EquipmentCheckEntry.SetRange("Entry Type", EquipmentCheckEntry."Entry Type"::Handover);
                    EquipmentCheckEntry.SetRange("Handover to Resource No.", Responsible);
                    if EquipmentCheckEntry.FindLast() then begin
                        EquipmentCheckEntry.Date := "Responsible from";
                        EquipmentCheckEntry.Modify();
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
            TableRelation = "Dimension Value".Code where("Dimension Code" = const('KFZ'));
        }
        field(27; "Order No."; Code[20])
        {
            Caption = 'Order No.';
            TableRelation = "Purchase Header"."No." where("Document Type" = const(Order));
            ValidateTableRelation = false;

            trigger OnValidate()
            var
                PurchaseHeader: Record "Purchase Header";
                PurchaseHeaderArchive: Record "Purchase Header Archive";
            begin
                if PurchaseHeader.Get(PurchaseHeader."Document Type"::Order, "Order No.") then begin
                    "Vendor No." := PurchaseHeader."Buy-from Vendor No.";
                    "Acquisition date" := PurchaseHeader."Document Date";
                end else
                    if PurchaseHeaderArchive.Get(PurchaseHeaderArchive."Document Type"::Order, "Order No.") then begin
                        "Vendor No." := PurchaseHeaderArchive."Buy-from Vendor No.";
                        "Acquisition date" := PurchaseHeaderArchive."Document Date";
                    end;
            end;
        }
        field(28; "Order Line No."; Integer)
        {
            Caption = 'Order Line No.';
            TableRelation = "Purchase Line"."Line No." where("Document Type" = const(Order),
                                                              "Document No." = field("Order No."));
            ValidateTableRelation = false;

            trigger OnValidate()
            var
                PurchaseLine: Record "Purchase Line";
                PurchaseLineArchive: Record "Purchase Line Archive";
            begin
                if PurchaseLine.Get(PurchaseLine."Document Type"::Order, "Order No.", "Order Line No.") then begin
                    "Purchase Price" := PurchaseLine."Unit Cost (LCY)";
                    if Description = '' then
                        Description := PurchaseLine.Description;
                    if Model = '' then
                        Model := CopyStr(PurchaseLine."Description 2", 1, 30);
                end else
                    if ("Order No." <> '') and ("Order Line No." <> 0) then begin
                        PurchaseLineArchive.SetRange("Document Type", PurchaseLineArchive."Document Type"::Order);
                        PurchaseLineArchive.SetRange("No.", "Order No.");
                        PurchaseLineArchive.SetRange("Line No.", "Order Line No.");
                        if PurchaseLineArchive.FindLast() then begin
                            "Purchase Price" := PurchaseLineArchive."Unit Cost (LCY)";
                            if Description = '' then
                                Description := PurchaseLineArchive.Description;
                            if Model = '' then
                                Model := CopyStr(PurchaseLineArchive."Description 2", 1, 30);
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
            CalcFormula = exist("HISEquipment Check Entry" where(
                Date = field(filter("Date Filter")),
                "Equipment No." = field("Equipment No."),
                Open = const(true)));
            Caption = 'Test overdue';
            Editable = false;
            FieldClass = FlowField;
        }
#pragma warning disable AA0232
        field(32; "Latest Test Date"; Date)
#pragma warning restore AA0232
        {
            CalcFormula = max("HISEquipment Check Entry".Date where(
                "Equipment No." = field("Equipment No."),
                "Entry Type" = const(Test),
                Open = const(false)));
            Caption = 'Latest Test Date';
            Editable = false;
            FieldClass = FlowField;
        }
        field(33; "Next Test Date"; Date)
        {
            CalcFormula = min("HISEquipment Check Entry".Date where(
                "Equipment No." = field("Equipment No."),
                "Entry Type" = const(Test),
                Open = const(true)));
            Caption = 'Next Test Date';
            Editable = false;
            FieldClass = FlowField;
        }
        field(34; "Next Test Type"; Code[10])
        {
            CalcFormula = min("HISEquipment Check Entry"."Test Type" where("Equipment No." = field("Equipment No."),
                                                                         "Entry Type" = const(Test),
                                                                         Open = const(true)));
            Caption = 'Next Test Type';
            Editable = false;
            FieldClass = FlowField;
        }
        field(35; "Latest Test Result"; Enum HISEquipmentTestResult)
        {
            CalcFormula = lookup("HISEquipment Check Entry"."Test Result" where("Equipment No." = field("Equipment No."),
                                                                              "Entry Type" = const(Test),
                                                                              Open = const(false),
                                                                              Date = field("Latest Test Date")));
            Caption = 'Latest Test Result';
            Editable = false;
            FieldClass = FlowField;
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
                PurchInvHeader: Record "Purch. Inv. Header";
            begin
                if PurchInvHeader.Get("Posted Purchase Invoice No.") then begin
                    "Vendor No." := PurchInvHeader."Buy-from Vendor No.";
                    "Acquisition date" := PurchInvHeader."Document Date";
                end;
            end;
        }
        field(39; "Posted Purch. Invoice Line No."; Integer)
        {
            Caption = 'Posted Purch. Invoice Line No.';
            TableRelation = "Purch. Inv. Line"."Line No." where("Document No." = field("Posted Purchase Invoice No."));

            trigger OnValidate()
            var
                PurchInvLine: Record "Purch. Inv. Line";
            begin
                if PurchInvLine.Get("Posted Purchase Invoice No.", "Posted Purch. Invoice Line No.") then begin
                    "Purchase Price" := PurchInvLine."Unit Cost (LCY)";
                    if Description = '' then
                        Description := PurchInvLine.Description;
                    if Model = '' then
                        Model := CopyStr(PurchInvLine."Description 2", 1, 30);
                end;
            end;
        }
        field(40; Picture; Blob)
        {
            Caption = 'Picture';
            Subtype = Bitmap;
        }
        field(41; "Date Filter"; Date)
        {
            Caption = 'Date Filter';
            FieldClass = FlowFilter;
        }
        field(42; "Path to Picture"; Text[250])
        {
            Caption = 'Path to Picture';
        }
        field(50; "Category Code"; Code[20])
        {
            Caption = 'Category Code';
            TableRelation = "HISEquipment Category".Code;
        }
        field(51; "Category Description"; Text[50])
        {
            CalcFormula = lookup("HISEquipment Category".Description where(Code = field("Category Code")));
            Caption = 'Caregory Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(60; "Internal Test"; Boolean)
        {
            Caption = 'Internal Test';
        }
        field(61; "Test Responsibility"; Code[20])
        {
            Caption = 'Test Responsibility';
            TableRelation = if ("Internal Test" = const(false)) Vendor."No."
            else
            if ("Internal Test" = const(true)) Resource."No.";
        }
        field(65; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(70; "Cost Center Code"; Code[20])
        {
            CalcFormula = lookup(Resource."Global Dimension 1 Code" where("No." = field(Responsible)));
            Caption = 'Cost Center Code';
            Editable = false;
            FieldClass = FlowField;
        }
        field(80; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            Editable = false;
            TableRelation = HISEquipmentLocation.Code;

            trigger OnValidate()
            var
                EqLocation: Record HISEquipmentLocation;
            begin
                if EqLocation.Get("Location Code") then begin
                    Responsible := EqLocation."Whse. Clerk No.";
                    EqLocation.CalcFields("Whse. Clerk Name");
                    "Responsible Name" := EqLocation."Whse. Clerk Name";
                    "Responsible from" := Today;
                    "Responsible to" := 0D;
                    CreateNewHandOverEntry();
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
                    Error(ErrMainEquipmentNoLabel, "Belongs to Equipment No.");
            end;
        }
        field(91; "Belongs to Equipment No."; Code[20])
        {
            Caption = 'Belongs to Equipment No.';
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
        }
        field(100; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            TableRelation = "No. Series";
        }
        field(110; Status; Enum HISEquipmentStatus)
        {
            Caption = 'Status';
        }
        field(111; "Block Reason"; Enum HISEquipmentBlockReason)
        {
            Caption = 'Block Reason';

            trigger OnValidate()
            begin
                TestField(Status, Status::Blocked);
            end;
        }
        field(5702; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            TableRelation = "Item Category";

            trigger OnValidate()
            var
                ItemCategory: Record "Item Category";
            begin

                if Rec."Item Category Code" <> xRec."Item Category Code" then
                    if not ItemCategory.Get(Rec."Item Category Code") then
                        Rec.Validate("Product Group Code", '')
                    else
                        Rec.Validate("Product Group Code");
            end;
        }
        field(5704; "Product Group Code"; Code[20])
        {
            Caption = 'Product Group Code';
            TableRelation = if ("Item Category Code" = filter(<> '')) "Item Category".Code where("Parent Category" = field("Item Category Code"))
            else
            if ("Item Category Code" = const('')) "Item Category".Code where("Parent Category" = filter(<> ''));

            trigger OnValidate()
            var
                ItemCategory: Record "Item Category";
            begin
                if ItemCategory.Get("Product Group Code") then
                    if ItemCategory."Parent Category" <> '' then
                        "Item Category Code" := ItemCategory."Parent Category";
            end;
        }
        field(5706; "Item Category Description"; Text[100])
        {
            CalcFormula = lookup("Item Category".Description where(Code = field("Item Category Code")));
            Caption = 'Item Category Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5708; "Product Group Description"; Text[100])
        {
            CalcFormula = lookup("Item Category".Description where(Code = field("Product Group Code")));
            Caption = 'Product Group Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50000; "Archived ECM"; Boolean)
        {
            Caption = 'Archived in ECM';
        }
        field(50001; RecID; RecordId)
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
            Editable = false;
            TableRelation = User."User Name";
            ValidateTableRelation = false;
        }
        field(50010; "Trigger Test Type"; Code[10])
        {
            Caption = 'Trigger Test Type';

            trigger OnValidate()
            var
                EquipmentCheckEntry: Record "HISEquipment Check Entry";
                EquipmentTestType: Record "HISEquipment Test Type";
            begin
                if "Trigger Test Type" <> '' then
                    if "Trigger Date" <> 0D then begin
                        EquipmentTestType.Get("Trigger Test Type");
                        EquipmentCheckEntry.SetRange("Equipment No.", "Equipment No.");
                        EquipmentCheckEntry.SetRange("Test Type", EquipmentTestType.Code);
                        if EquipmentCheckEntry.FindFirst() then
                            exit;
                        EquipmentCheckEntry.Init();
                        EquipmentCheckEntry."Equipment No." := "Equipment No.";
                        EquipmentCheckEntry."Entry Type" := EquipmentCheckEntry."Entry Type"::Test;
                        EquipmentCheckEntry."Entry Date" := Today;
                        EquipmentCheckEntry.Date := "Trigger Date";
                        EquipmentCheckEntry."Test Type" := "Trigger Test Type";
                        EquipmentCheckEntry.Open := true;
                        EquipmentCheckEntry."User ID" := CopyStr(UserId, 1, MaxStrLen(EquipmentCheckEntry."User ID"));
                        EquipmentCheckEntry.Insert(true);
                        if (EquipmentTestType."Test Mandatory") and ("Test Mandatory" = false) then begin
                            "Test Mandatory" := true;
                            Modify();
                        end;
                    end;
            end;
        }
        field(50011; "Trigger Date"; Date)
        {
            Caption = 'Trigger Date';
        }
        field(50020; "Birth Date"; Date)
        {
            CalcFormula = lookup(EmployeeTVX."Date of Birth" where("No." = field("No.")));
            Caption = 'Birth Date';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50021; "Resource blocked"; Boolean)
        {
            CalcFormula = lookup(Resource.Blocked where("No." = field("No.")));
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
            CalcFormula = lookup(Resource.Name where("No." = field("No.")));
            Caption = 'Resource Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50030; "Agiles Substitute No."; Code[50])
        {
            CalcFormula = lookup(Resource."HISAgiles Substitute No." where("No." = field(Responsible)));
            Caption = 'Agiles Substitute No.';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50031; "Agiles Substitute Name"; Text[90])
        {
            CalcFormula = lookup("aWF - Employee".Name where(Code = field("Agiles Substitute No.")));
            Caption = 'Agiles Substitute Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50040; "Job No."; Code[20])
        {
            Caption = 'Job No.';
            TableRelation = Job."No.";
        }
        field(50050; "Contract No."; Text[30])
        {
            Caption = 'Contract No.';
        }
        field(50051; "Contract monthly rate"; Decimal)
        {
            Caption = 'Contract monthly rate';
        }
        field(50052; "Contract Begin Date"; Date)
        {
            Caption = 'Contract Begin Date';
        }
        field(50053; "Contract Ending Date"; Date)
        {
            Caption = 'Contract Ending Date';

            trigger OnValidate()
            begin
                if ("Contract Ending Date" <> 0D) and ("Contract Latest Termination" <> EmptyDateFormula) then
                    "Contract Latest Term. Date" := CalcDate("Contract Latest Termination", "Contract Ending Date");
            end;
        }
        field(50054; "Contractual Performance"; Decimal)
        {
            Caption = 'Contractual Performance p.a.';
        }
        field(50055; "Contractual Performance UoM"; Code[20])
        {
            Caption = 'Contractual Performance UoM';
            TableRelation = "Unit of Measure".Code;
        }
        field(50056; "Contract total running Time"; Decimal)
        {
            Caption = 'Contract total running Time (month)';
        }
        field(50057; "Contract running Time"; Decimal)
        {
            Caption = 'Contract running Time';
        }
        field(50058; "Contract Latest Termination"; DateFormula)
        {
            Caption = 'Contract Latest Termination';

            trigger OnValidate()
            begin
                if ("Contract Ending Date" <> 0D) and ("Contract Latest Termination" <> EmptyDateFormula) then
                    "Contract Latest Term. Date" := CalcDate("Contract Latest Termination", "Contract Ending Date");
            end;
        }
        field(50059; "Contract Gross List Price"; Decimal)
        {
            Caption = 'Contract Gross List Price';
        }
        field(50060; "Contract Comment"; Text[250])
        {
            Caption = 'Contract Comment';
        }
        field(50061; "Contract First Registr. Date"; Date)
        {
            Caption = 'Contract First Registr. Date';
        }
        field(50062; "Contract Successor necessary"; Boolean)
        {
            Caption = 'Contract Successor necessary';
        }
        field(50063; "Order Successor to"; Date)
        {
            Caption = 'Order Successor to';
        }
        field(50064; "Succsessor ordered"; Boolean)
        {
            Caption = 'Succsessor ordered';
        }
        field(50065; "Successor Equipment No."; Code[20])
        {
            Caption = 'Successor Equipment No.';
            TableRelation = HISEquipment."Equipment No.";
        }
        field(50066; "Contract Latest Term. Date"; Date)
        {
            Caption = 'Contract Latest Term. Date';
        }
        field(50067; "Contract actual Ending Date"; Date)
        {
            Caption = 'Contract actual Ending Date';
        }
        field(50068; "Contract km at Handover"; Integer)
        {
            Caption = 'Contract km at Handover';
        }
        field(50069; "Contract km upon Return"; Integer)
        {
            Caption = 'Contract km upon Return';
        }
        field(50070; "Contract Release Amount"; Decimal)
        {
            Caption = 'Contract Release Amount';
        }
        field(50071; "Contract Exemption Limit"; Decimal)
        {
            Caption = 'Contract Exemption Limit';
        }
        field(50072; "Reduced Values"; Decimal)
        {
            Caption = 'Reduced Values';
        }
        field(50073; "User Group"; Enum HISHisEquipmentUserGroup)
        {
            Caption = 'User Group';
        }
        field(50080; "Private Use"; Boolean)
        {
            Caption = 'Private Use';
        }
    }

    keys
    {
        key(Key1; "Equipment No.")
        {
            Clustered = true;
        }
        key(Key2; ID) { }
        key(Key3; "Order No.", "Order Line No.") { }
    }

    trigger OnInsert()
    var
        GLSetup: Record "General Ledger Setup";
        NoSeries: Codeunit "No. Series";
    begin
        if "Equipment No." = '' then begin
            GLSetup.Get();
            GLSetup.TestField("HISEquipment Nos.");
            Rec."Equipment No." := NoSeries.GetNextNo(GLSetup."HISEquipment Nos.", 0D);
        end;
        SetRecordID();
        "Insert Date" := CurrentDateTime;
        "Insert UserID" := CopyStr(UserId, 1, MaxStrLen("Insert UserID"));
    end;

    trigger OnModify()
    begin
        SetRecordID();
        "Last Modified" := CurrentDateTime;
        "Last Modified UserID" := CopyStr(UserId, 1, MaxStrLen("Last Modified UserID"));
    end;

    trigger OnDelete()
    var
        EquipmentCheckEntry: Record "HISEquipment Check Entry";
        EquipmentSparePart: Record "HISEquipment Spare Part";
        RecordLinkManagement: Codeunit "Record Link Management";
    begin
        RecordLinkManagement.RemoveLinks(Rec);
        EquipmentCheckEntry.SetRange("Equipment No.", "Equipment No.");
        EquipmentCheckEntry.DeleteAll();
        EquipmentSparePart.SetRange("No.", "Equipment No.");
        EquipmentSparePart.DeleteAll();
    end;

    var
        QuantityEnter: Page HISQuantityEnter;
        EmptyDateFormula: DateFormula;
        BreakLabel: Label 'Processing has been interrupted.';
        ErrAlreadyExistsLabel: Label '%1 %2 %3 already exists!';
        ErrDimensionExistsLabel: Label 'Dimension %1 already exists.';
        ErrFixAssetExistsLabel: Label 'Fixed Asset %1 already exists.';
        ErrMainEquipmentNoLabel: Label 'It is not possible to assign Equipment No. %1 as Main Equipment.';
        ErrResourceExistsLabel: Label 'Resource %1 already exists.';
        QuestChangeAssignmentLabel: Label 'Equipment %1 is already assigned to %2. Doc you really want to change the assignment?';
        QuestCreatEquipentLabel: Label 'Do you want to create %1 Equipment Records?';
        QuestEnterQuantityLabel: Label 'Please enter the Quantity of new Equipment Cards';
        QuestOverwriteDescriptionLabel: Label 'Do you want to overwrite Description %1 with %2?';

    procedure AssistEdit(OldEquipment: Record HISEquipment): Boolean
    var
        GeneralLedgerSetup: Record "General Ledger Setup";
        Equipment: Record HISEquipment;
        NoSeries: Codeunit "No. Series";
    begin
        Equipment := Rec;
        GeneralLedgerSetup.Get();
        GeneralLedgerSetup.TestField("HISEquipment Nos.");
        if NoSeries.LookupRelatedNoSeries(GeneralLedgerSetup."HISEquipment Nos.", Equipment."No. Series") then begin
            Equipment."No." := NoSeries.GetNextNo(Equipment."No. Series");
            Rec := Equipment;
            exit(true);
        end;
    end;

    procedure CopyEquipment(SourceEquipment: Record HISEquipment)
    var
        DestinationEquipment: Record HISEquipment;
        DestinationSparePart: Record "HISEquipment Spare Part";
        SourceSparePart: Record "HISEquipment Spare Part";
        MsgEquipmentCopiedLabel: Label 'New Equipment No. %1 %2 created.';
    begin
        DestinationEquipment.Init();
        DestinationEquipment.TransferFields(SourceEquipment, false);
        DestinationEquipment.Status_old := DestinationEquipment.Status_old::new;
        DestinationEquipment.Status := DestinationEquipment.Status::Ready;
        DestinationEquipment."Block Reason" := DestinationEquipment."Block Reason"::" ";
        DestinationEquipment."Serial No. Manufacturer" := '';
        DestinationEquipment.Responsible := '';
        DestinationEquipment."Responsible Name" := '';
        DestinationEquipment.Insert(true);
        SourceSparePart.SetRange("No.", SourceEquipment."Equipment No.");
        if SourceSparePart.FindSet(false) then
            repeat
                DestinationSparePart.Init();
                DestinationSparePart.TransferFields(SourceSparePart, true);
                DestinationSparePart."No." := DestinationEquipment."Equipment No.";
                DestinationSparePart.Insert();
            until SourceSparePart.Next() = 0;
        Message(MsgEquipmentCopiedLabel, DestinationEquipment."Equipment No.", DestinationEquipment.Description);
    end;

    procedure InsertFromArchPurchOrder(PurchaseLineArchive: Record "Purchase Line Archive")
    var
        Equipment: Record HISEquipment;
        PurchInvLine: Record "Purch. Inv. Line";
        EquipmentCard: Page "HISEquipment Card";
        i: Integer;
        NoOfRemaining: Integer;
    begin
        Equipment.SetRange("Order No.", PurchaseLineArchive."Document No.");
        Equipment.SetRange("Order Line No.", PurchaseLineArchive."Line No.");
        if Equipment.FindLast() then
            NoOfRemaining := Round(PurchaseLineArchive."Quantity (Base)", 1) - Equipment.Count
        else
            NoOfRemaining := Round(PurchaseLineArchive."Quantity (Base)", 1);

        if NoOfRemaining > 0 then begin
            QuantityEnter.SetQuantity(NoOfRemaining, QuestEnterQuantityLabel);
            QuantityEnter.LookupMode(true);
            if QuantityEnter.RunModal() = Action::LookupOK then
                NoOfRemaining := QuantityEnter.GetQuantity()
            else
                Error('');
        end;

        if NoOfRemaining > 0 then begin
            Equipment.LockTable(true);
            if PurchaseLineArchive.Type in [PurchaseLineArchive.Type::"Fixed Asset", PurchaseLineArchive.Type::Resource] then
                NoOfRemaining := 1;
            if not Confirm(QuestCreatEquipentLabel, true, NoOfRemaining) then
                exit;
            for i := 1 to NoOfRemaining do begin
                Equipment.Reset();
                Clear(Equipment);
                Equipment.Init();
                case PurchaseLineArchive.Type of
                    PurchaseLineArchive.Type::"Fixed Asset":
                        begin
                            Equipment.Type := Equipment.Type::Equipment;
                            Equipment.Validate("No.", PurchaseLineArchive."No.");
                        end;
                    PurchaseLineArchive.Type::Resource:
                        begin
                            Equipment.Type := Equipment.Type::Resource;
                            Equipment.Validate("No.", PurchaseLineArchive."No.");
                        end;
                    else
                        Equipment.Type := Equipment.Type::Equipment;
                end;  //CASE

                Equipment.Description := PurchaseLineArchive.Description;
                Equipment.Validate("Order No.", PurchaseLineArchive."Document No.");
                Equipment.Validate("Order Line No.", PurchaseLineArchive."Line No.");
                PurchInvLine.Reset();
                PurchInvLine.SetRange("Order No.", PurchaseLineArchive."Document No.");
                PurchInvLine.SetRange("Order Line No.", PurchaseLineArchive."Line No.");
                if PurchInvLine.FindFirst() then begin
                    Equipment.Validate("Posted Purchase Invoice No.", PurchInvLine."Document No.");
                    Equipment.Validate("Posted Purch. Invoice Line No.", PurchInvLine."Line No.");
                end;
                Equipment.Insert(true);
                Equipment.Status_old := Equipment.Status_old::new;
                Equipment.Status := Equipment.Status::Ready;
                Equipment."Block Reason" := Equipment."Block Reason"::" ";
                Commit();
            end;
        end;

        EquipmentCard.SetRecord(Equipment);
        EquipmentCard.RunModal();
    end;

    procedure InsertFromDimension(DimensionValue: Record "Dimension Value")
    var
        DimensionMapping: Record "HISDimension Mapping";
        Equipment: Record HISEquipment;
        EquipmentCard: Page "HISEquipment Card";
    begin
        Equipment.SetRange(Type, Equipment.Type::Dimension);
        Equipment.SetRange("Dimension Code", DimensionValue."Dimension Code");
        Equipment.SetRange("No.", DimensionValue.Code);
        if Equipment.FindFirst() then
            Error(ErrDimensionExistsLabel, DimensionValue.Code);
        Equipment.Reset();
        Equipment.Init();
        Equipment.Type := Equipment.Type::Dimension;
        Equipment."Dimension Code" := DimensionValue."Dimension Code";
        Equipment."No." := DimensionValue.Code;
        Equipment.Description := DimensionValue.HISDescription;
        if Equipment.Description = '' then
            Equipment.Description := DimensionValue.Name;
        Equipment.Status_old := Equipment.Status_old::new;
        Equipment.Status := Equipment.Status::Ready;
        Equipment."Block Reason" := Equipment."Block Reason"::" ";
        Equipment.Insert(true);
        DimensionMapping.SetRange("Dimension Code", DimensionValue."Dimension Code");
        DimensionMapping.SetRange("Dimension Value Code", DimensionValue.Code);
        DimensionMapping.SetRange("Responsible Type", DimensionMapping."Responsible Type"::Resource);
        if DimensionMapping.FindFirst() then begin
            if DimensionMapping."Responsible Code" <> '' then begin
                Equipment.Validate(Responsible, DimensionMapping."Responsible Code");
                Equipment.Status_old := Equipment.Status_old::"loaned out";
                Equipment.Status := Equipment.Status::LoandedOut;
                Equipment."Block Reason" := Equipment."Block Reason"::" ";
            end;
            Equipment."Serial No." := DimensionMapping.Number;
        end;
        Equipment.Modify();
        Commit();
        EquipmentCard.SetRecord(Equipment);
        EquipmentCard.RunModal();
    end;

    procedure InsertFromFixedAsset(pFixAsset: Record "Fixed Asset")
    var
        FALedgerEntry: Record "FA Ledger Entry";
        Equipment: Record HISEquipment;
        PurchInvLine: Record "Purch. Inv. Line";
        EquipmentCard: Page "HISEquipment Card";
    begin
        Equipment.SetRange(Type, Equipment.Type::Equipment);
        Equipment.SetRange("No.", pFixAsset."No.");
        if Equipment.FindFirst() then
            Error(ErrFixAssetExistsLabel, pFixAsset."No.");
        Equipment.Reset();
        Equipment.Init();
        Equipment.Type := Equipment.Type::Equipment;
        Equipment."No." := pFixAsset."No.";
        Equipment.Description := pFixAsset.Description;
        Equipment."Vendor No." := pFixAsset."Vendor No.";
        Equipment.Status_old := Equipment.Status_old::new;
        Equipment.Status := Equipment.Status::Ready;
        Equipment."Block Reason" := Equipment."Block Reason"::" ";
        Equipment.Insert(true);
        Commit();
        FALedgerEntry.SetRange("FA No.", pFixAsset."No.");
        FALedgerEntry.SetRange("Document Type", FALedgerEntry."Document Type"::Invoice);
        if FALedgerEntry.FindFirst() then begin
            Equipment.Validate("Posted Purchase Invoice No.", FALedgerEntry."Document No.");
            PurchInvLine.SetRange("Document No.", FALedgerEntry."Document No.");
            PurchInvLine.SetRange(Type, PurchInvLine.Type::"Fixed Asset");
            PurchInvLine.SetRange("No.", pFixAsset."No.");
            if PurchInvLine.FindFirst() then
                Equipment.Validate("Posted Purch. Invoice Line No.", PurchInvLine."Line No.");
            Equipment.Modify();
        end;
        EquipmentCard.SetRecord(Equipment);
        EquipmentCard.RunModal();
    end;

    procedure InsertFromPurchInv(PurchInvLine: Record "Purch. Inv. Line")
    var
        Equipment: Record HISEquipment;
        EquipmentCard: Page "HISEquipment Card";
        i: Integer;
        NoOfRemaining: Integer;
    begin
        Equipment.SetRange("Posted Purchase Invoice No.", PurchInvLine."Document No.");
        Equipment.SetRange("Posted Purch. Invoice Line No.", PurchInvLine."Line No.");
        if Equipment.FindLast() then
            NoOfRemaining := Round(PurchInvLine."Quantity (Base)", 1) - Equipment.Count
        else
            NoOfRemaining := Round(PurchInvLine."Quantity (Base)", 1);

        if NoOfRemaining > 0 then begin
            QuantityEnter.SetQuantity(NoOfRemaining, QuestEnterQuantityLabel);
            QuantityEnter.LookupMode(true);
            if QuantityEnter.RunModal() = Action::LookupOK then
                NoOfRemaining := QuantityEnter.GetQuantity()
            else
                Error('');
        end;
        if NoOfRemaining > 0 then begin
            Equipment.LockTable(true);
            if PurchInvLine.Type in [PurchInvLine.Type::"Fixed Asset", PurchInvLine.Type::Resource] then
                NoOfRemaining := 1;
            if not Confirm(QuestCreatEquipentLabel, true, NoOfRemaining) then
                exit;
            for i := 1 to NoOfRemaining do begin
                Equipment.Reset();
                Clear(Equipment);
                Equipment.Init();
                case PurchInvLine.Type of
                    PurchInvLine.Type::"Fixed Asset":
                        begin
                            Equipment.Type := Equipment.Type::Equipment;
                            Equipment.Validate("No.", PurchInvLine."No.");
                        end;
                    PurchInvLine.Type::Resource:
                        begin
                            Equipment.Type := Equipment.Type::Resource;
                            Equipment.Validate("No.", PurchInvLine."No.");
                        end;
                    else
                        Equipment.Type := Equipment.Type::Equipment;
                end;  //CASE
                Equipment.Description := PurchInvLine.Description;
                Equipment.Validate("Posted Purchase Invoice No.", PurchInvLine."Document No.");
                Equipment.Validate("Posted Purch. Invoice Line No.", PurchInvLine."Line No.");
                Equipment.Validate("Order No.", PurchInvLine."Order No.");
                Equipment.Validate("Order Line No.", PurchInvLine."Order Line No.");
                Equipment.Status_old := Equipment.Status_old::new;
                Equipment.Status := Equipment.Status::Ready;
                Equipment."Block Reason" := Equipment."Block Reason"::" ";
                Equipment.Insert(true);
                Commit();
            end;
        end;

        EquipmentCard.SetRecord(Equipment);
        EquipmentCard.RunModal();
    end;

    procedure InsertFromPurchOrder(PurchaseLine: Record "Purchase Line")
    var
        CDCPurchaseLineRel: Record "CDC Purchase Line Relationship";
        Equipment: Record HISEquipment;
        EquipmentCard: Page "HISEquipment Card";
        EquipmentList: Page "HISEquipment List";
        i: Integer;
        NoOfRemaining: Integer;
        ErrNoPurchLineExistsLabel: Label 'To create a relation to Equipment from a Purchase Invoice, you need to connect your Invoice Line with a Order Line (Function "Get order Lines DC"), ';
    begin
        if PurchaseLine."Document Type" = PurchaseLine."Document Type"::Order then begin
            Equipment.SetRange("Order No.", PurchaseLine."Document No.");
            Equipment.SetRange("Order Line No.", PurchaseLine."Line No.");
        end else begin
            // Check Purch.-Line Relation
            CDCPurchaseLineRel.SetRange("Document Type", PurchaseLine."Document Type");
            CDCPurchaseLineRel.SetRange("Document No.", PurchaseLine."Document No.");
            CDCPurchaseLineRel.SetRange("Document Line No.", PurchaseLine."Line No.");
            CDCPurchaseLineRel.SetRange("Related Document Type", CDCPurchaseLineRel."Related Document Type"::Order);
            if not CDCPurchaseLineRel.FindLast() then
                Error(ErrNoPurchLineExistsLabel);

            Equipment.SetRange("Order No.", CDCPurchaseLineRel."Related Document No.");
            Equipment.SetRange("Order Line No.", CDCPurchaseLineRel."Related Line No.");
        end;
        if Equipment.FindLast() then
            NoOfRemaining := Round(PurchaseLine."Quantity (Base)", 1) - Equipment.Count
        else
            NoOfRemaining := Round(PurchaseLine."Quantity (Base)", 1);
        if NoOfRemaining > 0 then begin
            QuantityEnter.SetQuantity(NoOfRemaining, QuestEnterQuantityLabel);
            QuantityEnter.LookupMode(true);
            if QuantityEnter.RunModal() = Action::LookupOK then
                NoOfRemaining := QuantityEnter.GetQuantity()
            else
                NoOfRemaining := 0;
        end;
        if NoOfRemaining > 0 then begin
            Equipment.LockTable(true);
            if PurchaseLine.Type in [PurchaseLine.Type::"Fixed Asset", PurchaseLine.Type::Resource] then
                NoOfRemaining := 1;
            if not Confirm(QuestCreatEquipentLabel, true, NoOfRemaining) then
                exit;
            for i := 1 to NoOfRemaining do begin
                Equipment.Reset();
                Clear(Equipment);
                Equipment.Init();
                case PurchaseLine.Type of
                    PurchaseLine.Type::"Fixed Asset":
                        begin
                            Equipment.Type := Equipment.Type::Equipment;
                            Equipment.Validate("No.", PurchaseLine."No.");
                        end;
                    PurchaseLine.Type::Resource:
                        begin
                            Equipment.Type := Equipment.Type::Resource;
                            Equipment.Validate("No.", PurchaseLine."No.");
                        end;
                    else
                        Equipment.Type := Equipment.Type::Equipment;
                end;  //CASE

                Equipment.Description := PurchaseLine.Description;
                if PurchaseLine."Document Type" = PurchaseLine."Document Type"::Invoice then begin
                    Equipment.Validate("Order No.", CDCPurchaseLineRel."Related Document No.");
                    Equipment.Validate("Order Line No.", CDCPurchaseLineRel."Related Line No.");
                end else begin
                    Equipment.Validate("Order No.", PurchaseLine."Document No.");
                    Equipment.Validate("Order Line No.", PurchaseLine."Line No.");
                end;
                Equipment.Status_old := Equipment.Status_old::new;
                Equipment.Status := Equipment.Status::Ready;
                Equipment."Block Reason" := Equipment."Block Reason"::" ";
                Equipment.Insert(true);
                Commit();
            end;
        end;
        if Equipment.Count > 1 then begin
            EquipmentList.SetTableView(Equipment);
            EquipmentList.RunModal();
        end else
            if Equipment.FindLast() then begin
                EquipmentCard.SetRecord(Equipment);
                EquipmentCard.RunModal();
            end;
    end;

    procedure InsertFromResource(Resource: Record Resource)
    var
        Equipment: Record HISEquipment;
        EquipmentCard: Page "HISEquipment Card";
    begin
        Equipment.SetRange(Type, Equipment.Type::Resource);
        Equipment.SetRange("No.", Resource."No.");
        if Equipment.FindFirst() then
            Error(ErrResourceExistsLabel, Resource."No.");
        Equipment.Reset();
        Equipment.Init();
        Equipment.Type := Equipment.Type::Resource;
        Equipment."No." := Resource."No.";
        Equipment.Description := Resource.Name;
        Equipment.Status_old := Equipment.Status_old::new;
        Equipment.Status := Equipment.Status::Ready;
        Equipment."Block Reason" := Equipment."Block Reason"::" ";
        Equipment.Insert(true);
        Commit();
        EquipmentCard.SetRecord(Equipment);
        EquipmentCard.RunModal();
    end;

    procedure SetDateFilter()
    begin
        SetRange("Date Filter", 0D, WorkDate() - 1);
    end;

    procedure SetRecordID()
    var
        RecordRef: RecordRef;
    begin
        RecordRef.GetTable(Rec);
        RecID := RecordRef.RecordId;
        RecIDtxt := Format(RecordRef.RecordId);
    end;

    procedure UpdateReleations(EquipmentNo: Code[20])
    var
        Equipment: Record HISEquipment;
        PurchInvLine: Record "Purch. Inv. Line";
    begin
        if EquipmentNo <> '' then
            Equipment.SetRange("Equipment No.", EquipmentNo);
        if Equipment.FindSet(true) then
            repeat
                if (Equipment."Order Line No." = 0) and (Equipment."Posted Purch. Invoice Line No." <> 0) then
                    if PurchInvLine.Get(Equipment."Posted Purchase Invoice No.", Equipment."Posted Purch. Invoice Line No.") then
                        if PurchInvLine."Order No." <> '' then begin
                            Equipment.Validate("Order No.", PurchInvLine."Order No.");
                            Equipment.Validate("Order Line No.", PurchInvLine."Order Line No.");
                            Equipment.Modify();
                        end;
                if (Equipment."Order Line No." <> 0) and (Equipment."Posted Purch. Invoice Line No." = 0) then begin
                    PurchInvLine.SetRange("Order No.", Equipment."Order No.");
                    PurchInvLine.SetRange("Order Line No.", Equipment."Order Line No.");
                    if PurchInvLine.FindLast() then begin
                        Equipment.Validate("Posted Purchase Invoice No.", PurchInvLine."Document No.");
                        Equipment.Validate("Posted Purch. Invoice Line No.", PurchInvLine."Line No.");
                        Equipment.Modify();
                    end;
                end;
            until Equipment.Next() = 0;
    end;

    local procedure CreateNewHandOverEntry()
    var
        EquipmentCheckEntry: Record "HISEquipment Check Entry";
    begin
        EquipmentCheckEntry.Init();
        EquipmentCheckEntry."Equipment No." := "Equipment No.";
        EquipmentCheckEntry."Entry Type" := EquipmentCheckEntry."Entry Type"::Handover;
        EquipmentCheckEntry."Entry Date" := Today;
        EquipmentCheckEntry.Date := Today;
        EquipmentCheckEntry."Handover to Resource No." := Responsible;
        EquipmentCheckEntry."Handover to Resouce Name" := "Responsible Name";
        EquipmentCheckEntry.Insert(true);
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
