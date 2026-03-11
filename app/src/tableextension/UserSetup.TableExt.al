// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-03-11  AnMa    200181178   Einschränkung Änderung Fälligkeitsdatum Debitorenposten, neues Feld 

tableextension 50020 "HISUser Setup" extends "User Setup"
{
    fields
    {
        modify("KVSPSAOther Resources")
        {
            trigger OnAfterValidate()
            begin
                if not "KVSPSAOther Resources" then
                    Rec."HISCost Center Filter ZDE" := '';
            end;
        }
        field(50000; "HISAllow Job Status Change"; Boolean)
        {
            Caption = 'Allow Job Status Change/Budgetmodification in Order';
            DataClassification = CustomerContent;
        }
        field(50001; HISAllowJobPostingQuoteChange; Boolean)
        {
            Caption = 'Allow Job Posting Quote Change';
            DataClassification = CustomerContent;
        }
        field(50002; "HISCompany Location Code"; Code[10])
        {
            Caption = 'Company Location Code';
            DataClassification = CustomerContent;
            Description = 'HIS';
            TableRelation = "HISCompany Location";
        }
        field(50005; "HISUser Full Name"; Text[80])
        {
            CalcFormula = lookup(User."Full Name" where("User Name" = field("User ID")));
            Caption = 'User Name';
            Description = 'HIS113.DAKO';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50007; "HISEquipment Admin"; Boolean)
        {
            Caption = 'Equipment Admin';
            DataClassification = CustomerContent;
            Description = 'HIS.DAKO';
        }
        field(50008; "HISCost Center Filter ZDE"; Text[50])
        {
            Caption = 'Cost Center Filter ZDE';
            DataClassification = CustomerContent;
            Description = 'HIS318.DAKO';

            trigger OnValidate()
            begin
                TestField(Rec."KVSPSAOther Resources", true);
            end;
        }
        field(50009; HISResponsibilityCenterFilter; Text[250])
        {
            Caption = 'Responsibility Center Filter';
            DataClassification = CustomerContent;
            Description = 'HIS446.DAKO';

            trigger OnLookup()
            var
                rRespCenter: Record "Responsibility Center";
                fRespCenterList: Page "Responsibility Center List";
            begin
                fRespCenterList.LookupMode(true);
                if fRespCenterList.RunModal() = Action::LookupOK then begin
                    fRespCenterList.GetRecord(rRespCenter);
                    if HISResponsibilityCenterFilter = '' then
                        HISResponsibilityCenterFilter := rRespCenter.Code
                    else
                        HISResponsibilityCenterFilter := CopyStr(HISResponsibilityCenterFilter + '|' + rRespCenter.Code, 1, MaxStrLen(HISResponsibilityCenterFilter));
                end;
            end;
        }
        field(50010; HISAllowSalesPostingwoJobNo; Boolean)
        {
            Caption = 'Allow Sales Posting without Job No.';
            DataClassification = CustomerContent;
        }
        field(50011; "HISAllowPurchPostingwoJob No."; Boolean)
        {
            Caption = 'Allow Purchase Posting without Job No.';
            DataClassification = CustomerContent;
        }
        // Start HIS Ticket#200181178
        field(50012; HISNoChangeCustLedEntryDueDate; Boolean)
        {
            Caption = 'Change Due Date Cust. Ledger Entry not allowed';
            DataClassification = CustomerContent;
        }
        // Stop HIS Ticket#200181178
        field(50020; "HISAllow Purch. Order Release"; Boolean)
        {
            Caption = 'Allow Purch. Order Release';
            DataClassification = CustomerContent;
            Description = 'HIS017.dko';
        }
        field(50021; HISAllowPurchInvoiceRelease; Boolean)
        {
            Caption = 'Allow Purch. Invoice Release';
            DataClassification = CustomerContent;
            Description = 'HIS017.dko';
        }
        field(50025; "HISAllow aWF To-Do deletion"; Boolean)
        {
            Caption = 'Allow aWF To-Do deletion';
            DataClassification = CustomerContent;
            Description = 'HIS194.dako';
        }
        field(50026; "HISAllow Equipment License"; Boolean)
        {
            Caption = 'Allow Equipment License';
            DataClassification = CustomerContent;
            Description = 'HIS432.dako';
        }
        field(50027; "HISAllow Equipment OccSafety"; Boolean)
        {
            Caption = 'Allow Equipment OccSafety';
            DataClassification = CustomerContent;
            Description = 'HIS434.dako';
        }
        field(50030; "HISAll Vendors visible"; Boolean)
        {
            Caption = 'All Vendors visible';
            DataClassification = CustomerContent;
            Description = 'HIS.DAKO';
        }
        field(50200; "HISSAP Interface Administrator"; Boolean)
        {
            Caption = 'SAP Interface Administrator';
            DataClassification = CustomerContent;
        }
        field(50201; "HISCompliance Officer"; Boolean)
        {
            Caption = 'Compliance Officer';
            DataClassification = CustomerContent;
        }
        field(50600; "HISEdit Job Closing"; Boolean)
        {
            Caption = 'Edit Job Closing';
            DataClassification = CustomerContent;
        }
        field(50601; "HISEdit Job Sales Correction"; Boolean)
        {
            Caption = 'Edit Job Sales Correction';
            DataClassification = CustomerContent;
        }
        field(50602; "HISSet Job Status to Completed"; Boolean)
        {
            Caption = 'Set Job Status to Completed';
            DataClassification = CustomerContent;
        }
        field(50603; "HISUpdate Prices In Entries"; Boolean)
        {
            Caption = 'Update Prices In Entries';
            DataClassification = CustomerContent;
        }
        field(50604; HISItemAttributeKeyIndex; Integer)
        {
            Caption = '', Locked = true;
            DataClassification = CustomerContent;
        }
        field(50605; HISItemAttributeSorting; Boolean)
        {
            Caption = '', Locked = true;
            DataClassification = CustomerContent;
        }
        field(50610; HISAllowPSPLineDelete; Boolean)
        {
            Caption = 'Allow PSP Line Delete';
            DataClassification = CustomerContent;
        }
        field(50611; HISAllowResetHandymanStatus; Boolean)
        {
            Caption = 'Allow Reset Handyman Status in PSP-Line';
            DataClassification = CustomerContent;
        }
    }
}
