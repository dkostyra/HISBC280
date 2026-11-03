tableextension 50008 HISVendor extends Vendor
{
    fields
    {
        field(50020; "HISMin. Order Value"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            Caption = 'Min. Order Value';
            DataClassification = CustomerContent;
        }
        field(50030; "HISNACE Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'NACE Code';
        }
        field(50100; "HISNo. of Attributes"; Integer)
        {
            CalcFormula = count("HISAssigned Attribute" where(
                "Table No." = const(Database::Vendor),
                Reference = field("No.")));
            Caption = 'No. of Attributes';
            Editable = false;
            FieldClass = FlowField;

            trigger OnLookup()
            var
                HISAttributeMgt: Codeunit HISAttributeMgt;
            begin
                HISAttributeMgt.LookupFrom(Rec);
            end;
        }
        field(50110; "HISAudit Result"; Decimal)
        {
            BlankZero = true;
            CalcFormula = average("HISAudit Header".Rating where("Audit Type" = const(Vendor),
                                                               "Audit Reference" = field("No."),
                                                               "Relevant to Assessment" = const(true),
                                                               Status = const(Released),
                                                               Date = field("Date Filter")));
            Caption = 'Audit Result';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50111; "HISOptional Audit Result"; Decimal)
        {
            CalcFormula = average("HISAudit Header".Rating where("Audit Type" = const(Vendor),
                                                               "Audit Reference" = field("No."),
                                                               "Relevant to Assessment" = const(true),
                                                               Date = field("Date Filter"),
                                                               Optional = const(true),
                                                               Status = const(Released)));
            Caption = 'Optional Audit Result';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50112; "HISstrategically relevant"; Boolean)
        {
            Caption = 'strategically relevant';
            DataClassification = CustomerContent;
        }
        field(50113; "HISSkip Audit"; Boolean)
        {
            Caption = 'Skip Audit';
            DataClassification = CustomerContent;
        }
        field(50114; "HISAverage School Grade"; Decimal)
        {
            BlankZero = true;
            CalcFormula = average("HISAudit Header"."School Grade" where("Audit Type" = const(Vendor),
                                                                       "Audit Reference" = field("No."),
                                                                       "Relevant to Assessment" = const(true),
                                                                       Status = const(Released),
                                                                       "School Grade" = filter('>0'),
                                                                       "Date" = field("Date Filter")));
            Caption = 'Average School Grade';
            Editable = false;
            FieldClass = FlowField;
        }
        field(91000; "HISSanction Check Status"; Enum HISSanctionStatus)
        {
            Caption = 'Sanction Check Status';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(91001; "HISSkip Sanction Check"; Boolean)
        {
            Caption = 'Skip Sanction Check';
            DataClassification = CustomerContent;

            trigger OnValidate()
            var
                SanctionCheckMgtLoc: Codeunit "HISSanction Check Mgt.";
            begin
                if "HISSkip Sanction Check" <> xRec."HISSkip Sanction Check" then begin

                    if Rec.KVSKBAMaintenance = Enum::KVSKBAMaintenance::"Maintenance Completed" then
                        FieldError(KVSKBAMaintenance);
                    SanctionCheckMgtLoc.InitSanctionCheckStatus(Rec);
                end;
            end;
        }
        field(91002; HISSanctionBlocked; Boolean)
        {
            Caption = 'Blocked by Sanction Check';
            DataClassification = CustomerContent;
            Description = 'Set by Sanction Check Mgt. Codeunit (from SAP)';
            Editable = false;
        }
        field(50040; "HISCommercial Register No."; Text[50])
        {
            Caption = 'Commercial Register No.', Comment = 'DEU=Handelsregister-Nr.';
            DataClassification = CustomerContent;
        }
        field(50041; "HISWEE Registration No. DE"; Text[30])
        {
            Caption = 'WEEE Registration No. DE', Comment = 'DEU=WEEE-Reg.-Nr. DE';
            DataClassification = CustomerContent;
        }
        field(50042; "HISBattery Registration No. DE"; Text[30])
        {
            Caption = 'Battery Registration No. DE', Comment = 'DEU=Batt-Reg-Nr. DE';
            DataClassification = CustomerContent;
        }
        field(50060; "HISTemp Purchases Amount"; Decimal)
        {
            Caption = 'Temp Purchases Amount';
            DataClassification = CustomerContent;
            Editable = false;
        }
    }

    keys
    {
        key(HISKey1; "HISTemp Purchases Amount")
        {
        }
    }

    internal procedure GetOptionalAuditValue(): Decimal
    var
        AuditHeader: Record "HISAudit Header";
        AuditLine: Record "HISAudit Line";

    begin
        AuditHeader.SetRange(Optional, true);
        AuditHeader.SetRange("Audit Reference", Rec."No.");
        if not AuditHeader.FindLast() then
            AuditHeader.SetRange("Audit Reference", rec."Primary Contact No.");
        if AuditHeader.FindFirst() then begin
            AuditLine.SetRange("Audit No.", AuditHeader."No.");
            AuditLine.SetRange("Relevant to Assessment", true);
            if AuditLine.FindFirst() then
                exit(AuditLine.Rating)
            else
                exit(0);
        end;
    end;
}
