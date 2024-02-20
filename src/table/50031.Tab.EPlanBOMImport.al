table 50031 "HISEPlan BOM Import"
{
    Caption = 'HISEPlan BOM Import';
    DataClassification = CustomerContent;
    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(2; ExternalMainName; Text[250])
        {
            Caption = 'Job No.';
            TableRelation = Job."No.";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;

            trigger OnValidate()
            begin
                ePlanMgt.CheckBOMforLine(Rec);
            end;
        }
        field(3; ExternalGroupName; Text[250])
        {
            Caption = 'External Group Name';

            trigger OnValidate()
            begin
                ePlanMgt.CheckBOMforLine(Rec);
            end;
        }
        field(4; PartNumber; Text[250])
        {
            Caption = 'Part Number';
        }
        field(5; ErpNumber; Text[250])
        {
            Caption = 'ERP Item No.';
            TableRelation = Item."No.";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;

            trigger OnValidate()
            begin
                ePlanMgt.CheckBOMforLine(Rec);
            end;
        }
        field(6; Amount; Decimal)
        {
            Caption = 'Quantity';

            trigger OnValidate()
            begin
                ePlanMgt.CheckBOMforLine(Rec);
            end;
        }
        field(7; Length; Decimal)
        {
            Caption = 'Length';
        }
        field(8; DeviceName; Text[250])
        {
            Caption = 'Device Name';
        }
        field(9; EplanPropDescr; Text[250])
        {
            Caption = 'Eplan Property Description';
        }
        field(10; UserPropName; Text[250])
        {
            Caption = 'Eplan Property Name';
        }
        field(11; PropertyType; Text[250])
        {
            Caption = 'Property Type';
        }
        field(12; PropertyValue; Text[250])
        {
            Caption = 'Property Value';
        }
        field(13; "Group Amount"; Decimal)
        {
            Caption = 'Group Amount';

            trigger OnValidate()
            begin
                if "Group Amount" < 1 then
                    "Group Amount" := 1;
                //"Take Over Qty." := (Amount * "Group Amount") - "Qty. Available";
                ePlanMgt.CheckBOMforLine(Rec);
            end;
        }
        field(14; "Function Group"; Text[250])
        {
            Caption = 'Function Group';

            trigger OnValidate()
            begin
                ePlanMgt.CheckBOMforLine(Rec);
            end;
        }
        field(15; Discontinued; Integer)
        {
            Caption = 'Discontinued';
        }
        field(20; "Work Package Code"; Text[250])
        {
            Caption = 'Work Package Code';
        }
        //field(100; Direction; Option)
        field(100; Direction; Enum HISEplanDirections)

        {
            Caption = 'Direction';
            // OptionCaption = 'Import,Export';
            // OptionMembers = Import,Export;
        }
        field(101; Treated; Boolean)
        {
            Caption = 'Treated';
        }
        field(150; "Creation DateTime"; DateTime)
        {
            Caption = 'Creation DateTime';
        }
        field(151; "Creation UserID"; Code[50])
        {
            Caption = 'Creation User ID';
        }
        field(152; "No. of Errors"; Integer)
        {
            CalcFormula = count("HISEPlan Log" where(Type = const(Error),
                                                   "Import Entry No." = field("Entry No."),
                                                   "BOM No." = filter(<> '')));
            Caption = 'No. of Errors';
            Editable = false;
            FieldClass = FlowField;
        }
        field(153; "Ignore Error"; Boolean)
        {
            Caption = 'Ignore Error';
        }
        field(154; "PSP RecordID"; RecordId)
        {
            Caption = 'PSP RecordID';
        }
        field(155; "No. of Check Entries"; Integer)
        {
            CalcFormula = count("HISEPlan Log" where("Import Entry No." = field("Entry No."),
                                                   "BOM No." = filter(<> '')));
            Caption = 'No. of Check Entries';
            Editable = false;
            FieldClass = FlowField;
        }
        field(200; "Starting Date"; Date)
        {
            Caption = 'Starting Date';
        }
        field(5402; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field(ErpNumber));

            trigger OnValidate()
            begin
                ePlanMgt.CheckBOMforLine(Rec);
            end;
        }
        field(50001; "Ship-to Vendor No."; Code[20])
        {
            Caption = 'Ship-to Vendor No.';
            Description = 'HIS135.DAKO';
            TableRelation = Vendor."No.";

            trigger OnValidate()
            begin
                // HIS135.dako++
                "Ship-to Job Address" := false;
                "Ship-to Customer No." := '';
                "Ship-to Customer Address" := '';
                if "Ship-to Vendor No." = '' then begin
                    "Ship-to Vendor Address" := '';
                    Validate("Ship-to Job Address", true);
                end;
                // HIS135.dako--
                ePlanMgt.CheckBOMforLine(Rec);
            end;
        }
        field(50002; "Ship-to Vendor Address"; Code[10])
        {
            Caption = 'Ship-to Vendor Address';
            Description = 'HIS135.DAKO';
            TableRelation = "Order Address".Code where("Vendor No." = field("Ship-to Vendor No."));

            trigger OnValidate()
            begin
                ePlanMgt.CheckBOMforLine(Rec);
            end;
        }
        field(50003; "Ship-to Customer No."; Code[20])
        {
            Caption = 'Ship-to Customer No.';
            Description = 'HIS135.DAKO';
            TableRelation = Customer."No.";

            trigger OnValidate()
            begin
                // HIS135.dako++
                "Ship-to Job Address" := false;
                "Ship-to Vendor No." := '';
                "Ship-to Vendor Address" := '';
                if "Ship-to Customer No." = '' then begin
                    "Ship-to Customer Address" := '';
                    Validate("Ship-to Job Address", true);
                end;

                // HIS135.dako--
                ePlanMgt.CheckBOMforLine(Rec);
            end;
        }
        field(50004; "Ship-to Customer Address"; Code[10])
        {
            Caption = 'Ship-to Customer Address';
            Description = 'HIS135.DAKO';
            TableRelation = "Ship-to Address".Code where("Customer No." = field("Ship-to Customer No."));

            trigger OnValidate()
            begin
                "Ship-to Job Address" := false;
                ePlanMgt.CheckBOMforLine(Rec);
            end;
        }
        field(50005; "Ship-to Job Address"; Boolean)
        {
            Caption = 'Ship-to Job Address';
            Description = 'HIS146.DAKO';

            trigger OnValidate()
            var
                lrJob: Record Job;
            begin
                if "Ship-to Job Address" then begin
                    lrJob.Get(ExternalMainName);
                    "Ship-to Customer No." := lrJob."Sell-to Customer No.";
                    if lrJob."Ship-to Code" <> '' then
                        "Ship-to Customer Address" := lrJob."Ship-to Code"
                    else
                        "Ship-to Customer Address" := '';
                    "Ship-to Vendor No." := '';
                    "Ship-to Vendor Address" := '';
                end else begin
                    "Ship-to Customer No." := '';
                    "Ship-to Customer Address" := '';
                end;
                ePlanMgt.CheckBOMforLine(Rec);
            end;
        }
        field(50007; "Matching Budget Line found"; Boolean)
        {
            Caption = 'Matching Budget Line found';
            Description = 'HIS.DAKO';
        }
        field(50010; "Qty. Available"; Decimal)
        {
            Caption = 'Qty. Available';
            Description = 'HIS293.DAKO';
            Editable = false;
        }
        field(50011; "Take Over Qty."; Decimal)
        {
            Caption = 'Take Over Qty.';
            Description = 'HIS293.DAKO';

            trigger OnValidate()
            begin
                if "Take Over Qty." < 0 then
                    Error(ErrTakeOverQty, FieldCaption("Take Over Qty."));
                //Amount := "Qty. Available" + "Take Over Qty.";
                //VALIDATE(Amount,"Qty. Available" + "Take Over Qty.");
            end;
        }
        field(50012; "Total Group Quantity"; Decimal)
        {
            Caption = 'Total Group Quantity';
            Description = 'HIS365.DAKO';
            Editable = false;
        }
        field(50020; "Work Package Mapped"; Code[20])
        {
            Caption = 'ERP Work Package';
            TableRelation = "KVSPSAWork Package".Code;
        }
        field(50021; "Item Description"; Text[80])
        {
            Caption = 'Item Description';
            Editable = false;
        }
        field(50022; "Last Error"; Text[250])
        {
            CalcFormula = max("HISEPlan Log".Description where("Import Entry No." = field("Entry No."),
                                                             Type = const(Error),
                                                             "BOM No." = filter(<> '')));
            Caption = 'Last Error';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
    }

    trigger OnInsert()
    begin
        // HIS336.DAKO++
        JobSetup.Get();
        if JobSetup."HISDefault Ship-to Job Address" then
            Validate("Ship-to Job Address", true);
        if JobSetup."HISDefault Vendor Job Budget" <> '' then begin
            Validate("Ship-to Vendor No.", JobSetup."HISDefault Vendor Job Budget");
            "Ship-to Job Address" := false;
        end;
        // HIS336.DAKO--
        "Creation DateTime" := CurrentDateTime;
        "Creation UserID" := UserId;
    end;

    var
        JobSetup: Record "Jobs Setup";
        ePlanMgt: Codeunit "HISEPlan Mgt";
        ErrTakeOverQty: Label '%1 must not be negative.';
}
