table 50000 "HISCost Center Responsibility"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-10  stw     260          Created
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS091  2020-06-18  DAKO    100056228    New Fields "HISRelease Limit Code", "HISRelease Limit Amount"
    // 002 HIS     2022-05-12  DAKO    Merge        New Field "Purchase Order Type"
    // 003 HIS     2023-02-28  DAKO                 New Field "Dimension Name"

    Caption = 'Cost Center Responsibility';
    DataClassification = CustomerContent;
    DrillDownPageId = "Cost Center Responsibilities";
    LookupPageId = "Cost Center Responsibilities";

    fields
    {
        field(1; "Global Dimension 1 Code"; Code[20])
        {
            Caption = 'Dimension Value Code';
            CaptionClass = '1,1,1';
            NotBlank = true;
            TableRelation = "Dimension Value".Code where("Dimension Code" = field("Dimension Code"));
        }
        field(2; "Person Responsible"; Code[20])
        {
            Caption = 'Person Responsible';
            TableRelation = Resource where(Blocked = const(false),
                                            Type = filter(Person | KVSPSAExtern),
                                            "KVSPSABilling Resource" = const(false));

            trigger OnValidate()
            begin
                CalcFields("Responsible Name");
            end;
        }
        field(3; "Responsible Name"; Text[100])
        {
            CalcFormula = lookup(Resource.Name where("No." = field("Person Responsible")));
            Caption = 'Responsible Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(4; "Person Responsible Substitute"; Code[20])
        {
            Caption = 'Person Responsible Substitute';
            TableRelation = Resource where(Blocked = const(false),
                                            Type = filter(Person | KVSPSAExtern),
                                            "KVSPSABilling Resource" = const(false));

            trigger OnValidate()
            begin
                CalcFields("Responsible Substitute Name");
            end;
        }
        field(5; "Responsible Substitute Name"; Text[100])
        {
            CalcFormula = lookup(Resource.Name where("No." = field("Person Responsible Substitute")));
            Caption = 'Responsible Substitute Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(6; "Purchase Order Type"; Code[10])
        {
            Caption = 'Purchase Order Type';
            TableRelation = KVSKBAPurchaseOrderType;
        }
        field(10; "Dimension Code"; Code[20])
        {
            Caption = 'Dimension Code';
            NotBlank = true;
            TableRelation = Dimension;
        }
        field(50000; "HISRelease Limit Code"; Code[10])
        {
            Caption = 'Release Limit Code';
            Description = 'HIS091.dako';
            TableRelation = "HISRelease Limit";

            trigger OnValidate()
            var
                rReleaseLimit: Record "HISRelease Limit";
                rRes: Record Resource;
            begin
                // HIS091.dako++
                if rReleaseLimit.Get("HISRelease Limit Code") then begin
                    "HISRelease Limit Amount" := rReleaseLimit.Limit;
                    if rRes.Get("Person Responsible") then begin
                        rRes.Validate("HISRelease Limit Code", "HISRelease Limit Code");
                        rRes.Modify();
                    end;
                end else
                    "HISRelease Limit Amount" := 0;
                // HIS091.dako--
            end;
        }
        field(50001; "HISRelease Limit Amount"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Release Limit Amount';
            Description = 'HIS091.dako';
        }
        field(50002; "Global Dimension Name"; Text[50])
        {
            CalcFormula = lookup("Dimension Value".Name where(Code = field("Global Dimension 1 Code"),
                                                               "Dimension Code" = field("Dimension Code")));
            Caption = 'Name';
            Description = 'HIS.dako';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "Dimension Code", "Global Dimension 1 Code", "Purchase Order Type", "Person Responsible")
        {
            Clustered = true;
        }
    }
}
