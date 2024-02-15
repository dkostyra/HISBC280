tableextension 50006 HIStableextension50006 extends Customer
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
            OptionCaption = ' ,Checking Mandatory Fields,User,Sanction Check,Mandat. Fields & Sanction Check,Sanction Check (Document)';

            //Unsupported feature: Property Modification (OptionString) on ""KVSKBABlockedBy"(Field 5048782)".

            Description = 'KVS: Extended Option String for Sanction';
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
            CalcFormula = Average("HISAudit Header".Rating WHERE("Audit Type" = CONST(Customer),
                                                               "Audit Reference" = FIELD("No."),
                                                               "Relevant to Assessment" = CONST(true),
                                                               Date = FIELD("Date Filter"),
                                                               Optional = CONST(false),
                                                               Status = CONST(Released)));
            Caption = 'Audit Result';
            Description = 'HIS468';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50019; "HISOptional Audit Result"; Decimal)
        {
            CalcFormula = Average("HISAudit Header".Rating WHERE("Audit Type" = CONST(Customer),
                                                               "Audit Reference" = FIELD("No."),
                                                               "Relevant to Assessment" = CONST(true),
                                                               Date = FIELD("Date Filter"),
                                                               Optional = CONST(true),
                                                               Status = CONST(Released)));
            Caption = 'Optional Audit Result';
            Description = 'HIS';
            FieldClass = FlowField;
        }
        field(91000; "HISSanction Check Status"; Option)
        {
            Caption = 'Sanction Check Status';
            Editable = false;
            OptionCaption = 'Pending,Failed,Passed,Not Required,Skipped';
            OptionMembers = Pending,Failed,Passed,"Not Required",Skipped;
        }
        field(91001; "HISSkip Sanction Check"; Boolean)
        {
            Caption = 'Skip Sanction Check';

            trigger OnValidate()
            var
                SanctionCheckMgt: Codeunit "HISSanction Check Mgt.";
            begin
                if Rec."HISSkip Sanction Check" <> xRec."HISSkip Sanction Check" then begin
                    if Rec.KVSKBAMaintenance = Rec.KVSKBAMaintenance::"Maintenance Completed" then
                        FieldError(KVSKBAMaintenance);
                    // ToDo : Sanction Check    
                    //SanctionCheckMgt.InitCustSanctionCheckStatus(Rec);
                end;
            end;
        }
    }
}

