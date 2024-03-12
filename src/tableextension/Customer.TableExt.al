tableextension 50006 HISCustomer extends Customer
{
    // #1..166
    //
    //
    // HIS284 - KT1559 - 2021-06-30  DAKO  New Field "Credit Booking"
    // HIS               2023-01-24  DAKO  New Fields "Audit Result", "Optional Audit Result"
    fields
    {
        modify(KVSKBABlockedBy)
        {
            //Unsupported feature: Property Modification (OptionString) on ""KVSKBABlockedBy"(Field 5048782)".

            Description = 'KVS: Extended Option String for Sanction';
            OptionCaption = ' ,Checking Mandatory Fields,User,Sanction Check,Mandat. Fields & Sanction Check,Sanction Check (Document)';
            // TODO: möglicherweise neues Feld, und dann ist die logik alt in kombination zweier felder  kvskbablockedby + HISSanctionBlockedby zu definieren, wie es sich auf sperre auswikrt.
        }

        //Unsupported feature: Code Insertion on ""No. of Bill-to Addresses"(Field 5025850)".

        //trigger OnLookup(var Text: Text): Boolean
        //var
        //SanctionCheckMgt: Codeunit "Sanction Check Mgt.";
        //begin
        /*
        */
        //end;
        field(50017; "HISCredit Booking"; Boolean)
        {
            Caption = 'Credit Booking';
            DataClassification = CustomerContent;
            Description = 'HIS284.DAKO';
        }
        field(50018; "HISAudit Result"; Decimal)
        {
            CalcFormula = average("HISAudit Header".Rating where("Audit Type" = const(Customer),
                                                               "Audit Reference" = field("No."),
                                                               "Relevant to Assessment" = const(true),
                                                               Date = field("Date Filter"),
                                                               Optional = const(false),
                                                               Status = const(Released)));
            Caption = 'Audit Result';
            Description = 'HIS468';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50019; "HISOptional Audit Result"; Decimal)
        {
            CalcFormula = average("HISAudit Header".Rating where("Audit Type" = const(Customer),
                                                               "Audit Reference" = field("No."),
                                                               "Relevant to Assessment" = const(true),
                                                               Date = field("Date Filter"),
                                                               Optional = const(true),
                                                               Status = const(Released)));
            Caption = 'Optional Audit Result';
            Description = 'HIS';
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
