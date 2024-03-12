tableextension 50008 HISVendor extends Vendor
{
    // #1..167
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS027  2019-11-12  DAKO    100046691/947 New Field "No. of Attributes"
    // 002 HIS140  2020-11-10  DAKO    HIS140        New Field "Audit Result"
    // 003 HIS220  2021-03-04  DAKO    200044362     New Field "Min. Order Value"
    // 004 HIS     2022-05-12  DAKO    Merge KVS     Use Date Filter for Audit Result
    // 005 HIS     2022-10-17  DAKO                  FlowFields renumbered
    // 006 HIS     2023-07-10  DAKO                  New Field "Optional Audit Result"
    // 007 HIS     2023-10-17  DAKO                 Calc Formula Field "No. of Pstd. Credit Memos Adv." corrected
    fields
    {
        //Unsupported feature: Property Modification (CalcFormula) on ""No. of Pstd. Credit Memos Adv."(Field 67427)".

        // modify("KVSKBABlockedBy")
        // {
        //     OptionCaption = ' ,Checking Mandatory Fields,User,Sanction Check,Mandat. Fields & Sanction Check,Sanction Check (Document)';

        //     //Unsupported feature: Property Modification (OptionString) on ""KVSKBABlockedBy"(Field 5048782)".

        //     Description = 'KVS: Extended Option String for Sanction';
        // }
        field(50020; "HISMin. Order Value"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            Caption = 'Min. Order Value';
            DataClassification = CustomerContent;
            Description = 'HIS220.DAKO';
        }
        field(50100; "HISNo. of Attributes"; Integer)
        {
            CalcFormula = count("HISAssigned Attribute" where("Table No." = const(23),
                                                            Reference = field("No.")));
            Caption = 'No. of Attributes';
            Description = 'HIS';
            Editable = false;
            FieldClass = FlowField;

            trigger OnLookup()
            var
                rAssAttribute: Record "HISAssigned Attribute";
                pAssAttributes: Page "HISAssigned Attributes";
            begin
                //HIS027.dako++
                rAssAttribute.FilterGroup := 2;
                rAssAttribute.SetRange("Table No.", Database::Vendor);
                rAssAttribute.FilterGroup := 0;
                rAssAttribute.SetRange(Reference, "No.");
                pAssAttributes.SetReference(Database::Vendor, "No.", 0);
                pAssAttributes.SetTableView(rAssAttribute);
                pAssAttributes.RunModal();
                //HIS027.dako--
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
            Description = 'HIS';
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
    }
}
