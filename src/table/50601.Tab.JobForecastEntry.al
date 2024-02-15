table 50601 "HISJob Forecast Entry"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-11  stw     54           Add New Fields:
    //                                       - 50500 Overhead Level 1 (LCY) (Decimal)
    //                                       - 50501 Overhead Level 2 (LCY) (Decimal)
    //                                       - 50502 Administration Overhead (LCY) (Decimal)
    //                                       - 50503 Sales Overhead (LCY) (Decimal)
    //                                       - 50504 Risk Overhead (LCY) (Decimal)
    //                                       - 50505 Interest Overhead (LCY) (Decimal)
    //                                       - 50510 Total Cost with Overhead (LCY) (Decimal)
    //                                       (Also added for SIFT-Fields) in KEy: Active,Job Status,Job Account No.,Sales Job Account No.,Job No.,Job Budget Name,Global Dimension 1 Code,Global Dimension 2 Code,Date
    //                         195          New Field 90000 "Job No. Filter" Code20

    Caption = 'Job Forecast Entry';
    DrillDownPageID = "HISJob Forecast Entries";
    LookupPageID = "HISJob Forecast Entries";

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            Editable = false;
        }
        field(10; "Job Forecast No."; Code[20])
        {
            Caption = 'Forecast No.';
            Editable = false;
            TableRelation = "KVSPSAJob Forecast Header";
        }
        field(15; "Job No."; Code[20])
        {
            Caption = 'Job No.';
            Editable = false;
            TableRelation = Job;
        }
        field(20; Type; Option)
        {
            Caption = 'Type';
            Editable = false;
            OptionCaption = 'Resource,Item,Account (G/L),Group (Resource),Work Package';
            OptionMembers = Resource,Item,"Account (G/L)","Group (Resource)","Work Package";
        }
        field(21; "No."; Code[20])
        {
            Caption = 'No.';
            Editable = false;
            TableRelation = IF (Type = CONST(Resource)) Resource
            ELSE
            IF (Type = CONST(Item)) Item
            ELSE
            IF (Type = CONST("Account (G/L)")) "G/L Account"
            ELSE
            IF (Type = CONST("Group (Resource)")) "Resource Group"
            ELSE
            IF (Type = CONST("Work Package")) "KVSPSAWork Package";
        }
        field(25; "Date"; Date)
        {
            Caption = 'Date';
            Editable = false;
        }
        field(30; "User ID"; Code[50])
        {
            Caption = 'User ID';
            DataClassification = EndUserIdentifiableInformation;
            Editable = false;
            TableRelation = User."User Name";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
            // ToDo : LookUp UserID

            // trigger OnLookup()
            // var
            //     LoginMgt: Codeunit LogInManagement;
            // begin
            //     LoginMgt.LookupUserID("User ID");
            // end;
        }
        field(31; "Release Date"; Date)
        {
            Caption = 'Release Date';
            Editable = false;
        }
        field(50; "Total EAC"; Decimal)
        {
            Caption = 'Sum Estimated Total Costs\Sum Total EAC';
            Editable = false;
        }
        field(51; "Sales Profit EAC"; Decimal)
        {
            Caption = 'Estimated Sales Profit\Sales Profit EAC';
            Editable = false;
        }
        field(60; "Overhead Level 1 (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Overhead Level 1 (LCY)';
            Editable = false;
        }
        field(61; "Overhead Level 2 (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Overhead Level 2 (LCY)';
            Editable = false;
        }
        field(62; "Administration Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Administration Overhead (LCY)';
            Editable = false;
        }
        field(63; "HISSales Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Sales Overhead (LCY)';
            Editable = false;
        }
        field(64; "Risk Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Risk Overhead (LCY)';
            Editable = false;
        }
        field(65; "Interest Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Interest Overhead (LCY)';
            Editable = false;
        }
        field(69; "Total Cost with Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            Caption = 'Total Cost including Overhead (LCY)';
            Editable = false;
        }
        field(80; "Shortcut Dimension 1 Code"; Code[20])
        {
            CaptionClass = '1,2,1';
            Caption = 'Shortcut Dimension 1 Code';
            Editable = false;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));
        }
        field(81; "Shortcut Dimension 2 Code"; Code[20])
        {
            CaptionClass = '1,2,2';
            Caption = 'Shortcut Dimension 2 Code';
            Editable = false;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2));
        }
        field(82; "Dimension Set ID"; Integer)
        {
            Caption = 'Dimension Set ID';
            Editable = false;
            TableRelation = "Dimension Set Entry";

            trigger OnLookup()
            begin
                ShowDimensions;
            end;
        }
        field(90; "Job Account No."; Code[20])
        {
            Caption = 'Job Account No.';
            Editable = false;
            TableRelation = "KVSPSAJob Account";
        }
        field(91; "Sales Job Account No."; Code[20])
        {
            Caption = 'Sales Job Account No.';
            Editable = false;
            TableRelation = "KVSPSAJob Account";
        }
        field(92; "Latest Version"; Boolean)
        {
            Caption = 'Latest Version';
            Editable = false;
        }
        field(90000; "Job No. Filter"; Code[20])
        {
            CalcFormula = Lookup("HISJob Forecast Entry"."Job No." WHERE("Job No." = FIELD("Job No.")));
            Caption = 'Job No. Filter';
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
        key(Key2; "Job No.", "Job Account No.", "Latest Version")
        {
            MaintainSQLIndex = false;
            SumIndexFields = "Total EAC", "Overhead Level 1 (LCY)", "Overhead Level 2 (LCY)", "Administration Overhead (LCY)", "HISSales Overhead (LCY)", "Risk Overhead (LCY)", "Interest Overhead (LCY)", "Total Cost with Overhead (LCY)";
        }
        key(Key3; "Job No.", "Sales Job Account No.", "Latest Version")
        {
            MaintainSQLIndex = false;
            SumIndexFields = "Sales Profit EAC";
        }
        key(Key4; "Job No.")
        {
            MaintainSIFTIndex = false;
        }
    }

    fieldgroups
    {
    }

    procedure ShowDimensions()
    var
        DimMgt: Codeunit DimensionManagement;
    begin
        DimMgt.ShowDimensionSet("Dimension Set ID", StrSubstNo('%1 %2', TableCaption, "Entry No."));
    end;

    procedure GetGenProdPostingGrp(): Code[10]
    var
        GLAccountLoc: Record "G/L Account";
        ResourceGroupLoc: Record "Resource Group";
        ResourceLoc: Record Resource;
        ItemLoc: Record Item;
        WorkPackageLoc: Record "KVSPSAWork Package";
        ExtWorkPackageLoc: Codeunit "HISExt. Work Package";
    begin
        if "No." = '' then begin
            exit;
        end;
        case Type of
            Type::"Account (G/L)":
                begin
                    GLAccountLoc.Get("No.");
                    GLAccountLoc.TestField("Gen. Prod. Posting Group");
                    exit(GLAccountLoc."Gen. Prod. Posting Group");
                end;
            Type::"Group (Resource)":
                begin
                    ResourceGroupLoc.Get("No.");
                    ResourceGroupLoc.TestField(KVSPSAGenProductPostingGroup);
                    exit(ResourceGroupLoc.KVSPSAGenProductPostingGroup);
                end;
            Type::Resource:
                begin
                    ResourceLoc.Get("No.");
                    ResourceLoc.TestField("Gen. Prod. Posting Group");
                    exit(ResourceLoc."Gen. Prod. Posting Group");
                end;
            Type::Item:
                begin
                    ItemLoc.Get("No.");
                    ItemLoc.TestField("Gen. Prod. Posting Group");
                    exit(ItemLoc."Gen. Prod. Posting Group");
                end;
            Type::"Work Package":
                begin
                    WorkPackageLoc.Get("No.");
                    exit(ExtWorkPackageLoc.GetProductPostingGrp(WorkPackageLoc));
                end;
            else begin
                FieldError(Type);
            end;
        end;
    end;
}

