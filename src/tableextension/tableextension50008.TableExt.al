tableextension 50008 HIStableextension50008 extends Vendor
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
            CalcFormula = Count("HISAssigned Attribute" WHERE("Table No." = CONST(23),
                                                            Reference = FIELD("No.")));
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
                rAssAttribute.SetRange("Table No.", DATABASE::Vendor);
                rAssAttribute.FilterGroup := 0;
                rAssAttribute.SetRange(Reference, "No.");
                pAssAttributes.SetReference(DATABASE::Vendor, "No.", 0);
                pAssAttributes.SetTableView(rAssAttribute);
                pAssAttributes.RunModal;
                //HIS027.dako--
            end;
        }
        field(50110; "HISAudit Result"; Decimal)
        {
            BlankZero = true;
            CalcFormula = Average("HISAudit Header".Rating WHERE("Audit Type" = CONST(Vendor),
                                                               "Audit Reference" = FIELD("No."),
                                                               "Relevant to Assessment" = CONST(true),
                                                               Status = CONST(Released),
                                                               Date = FIELD("Date Filter")));
            Caption = 'Audit Result';
            Description = 'HIS';
            Editable = false;
            FieldClass = FlowField;

        }
        field(50111; "HISOptional Audit Result"; Decimal)
        {
            CalcFormula = Average("HISAudit Header".Rating WHERE("Audit Type" = CONST(Vendor),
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
        // ToDo : Sanction Check
        // field(91001; "HISSkip Sanction Check"; Boolean)
        // {
        //     Caption = 'Skip Sanction Check';

        //     trigger OnValidate()
        //     var
        //         SanctionCheckMgtLoc: Codeunit "HISSanction Check Mgt.";
        //     begin
        //         // START KVS001.stw
        //         if "HISSkip Sanction Check" <> xRec."HISSkip Sanction Check" then begin

        //             if Rec.KVSKBAMaintenance = Rec.KVSKBAmaintenance::"maintenance completed" then
        //                 fieldError(KVSKBAMaintenance);
        //             SanctionCheckMgtLoc.InitVendSanctionCheckStatus(Rec);
        //         end;
        //         // STOP KVS001.stw
        //     end;
        // }
    }
}

