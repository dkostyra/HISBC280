tableextension 50006 HISCustomer extends Customer
{
    fields
    {
        field(50017; "HISCredit Booking"; Boolean)
        {
            Caption = 'Credit Booking';
            DataClassification = CustomerContent;
        }
        field(50018; "HISAudit Result"; Decimal)
        {
            CalcFormula = average("HISAudit Header".Rating where(
                "Audit Type" = const(Customer),
                "Audit Reference" = field("No."),
                "Relevant to Assessment" = const(true),
                Date = field("Date Filter"),
                Optional = const(false),
                Status = const(Released)));
            Caption = 'Audit Result';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50019; "HISOptional Audit Result"; Decimal)
        {
            CalcFormula = average("HISAudit Header".Rating where(
                "Audit Type" = const(Customer),
                "Audit Reference" = field("No."),
                "Relevant to Assessment" = const(true),
                Date = field("Date Filter"),
                Optional = const(true),
                Status = const(Released)));
            Caption = 'Optional Audit Result';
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
                SanctionCheckMgt: Codeunit "HISSanction Check Mgt.";
            begin
                if Rec."HISSkip Sanction Check" <> xRec."HISSkip Sanction Check" then
                    if Rec.KVSKBAMaintenance = Enum::KVSKBAMaintenance::"Maintenance Completed" then
                        FieldError(KVSKBAMaintenance);

                SanctionCheckMgt.InitSanctionCheckStatus(Rec);
            end;
        }
        field(91002; HISSanctionBlocked; Boolean)
        {
            Caption = 'Blocked by Sanction Check';
            DataClassification = CustomerContent;
            Description = 'Set by Sanction Check Mgt. Codeunit (from SAP)';
            Editable = false;
        }
    }
}