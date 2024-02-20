tableextension 50020 HIStableextension50020 extends "User Setup"
{
    // #1..117
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-05  stw     86           New Field Allow Job Status Change
    //                         102          New Field Allow Job Posting Quote Change
    //                         131          New Field "SAP Interface Administrator"
    //                         283          New Fields: "Allow Sales Posting wo Job No.","Allow Purch Posting wo Job No."
    //                         209          New Field: "Compliance Officer"
    //                         906          New Field: "Company Location Code"
    //                         922          new fields:
    //                                       - 50600 Edit Job Closing (Boolean)
    //                                       - 50601 Edit Job Sales Correction (Boolean)
    //                         922          new field: 50602 Set Job Status to Completed (Boolean)
    //                         1306         New Field "Update Prices in Entries"
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS017  2019-11-06  DAKO    100044966    New Field "Allow Purch. Order Release"
    //                                               New Field "Allow Purch Inv. Release"
    // 002 HSI113  2020-08-18  DAKO    100058505    New Field "User Full Name"
    // 003 HIS194  2021-02-01  DAKO    200044074    New Field "Allow aWF To-Do deletion"
    // 004 HIS308  2021-07-29  DAKO    200054345    New Field "Equipment Admin"
    // 005 HIS318  2021-08-04  DAKO    KT1508       New Field "Cost Center Filter ZDE"
    // 006 HIS432  2022-04-27  DAKO    200071870    New Field "Allow Equipment License"
    // 007 HIS434  2022-04-29  DAKO    200071870+   New Field "Allow Equipment OccSafety"
    // 008 HIS446  2022-06-13  DAKO    200073650    New Field "HISResponsibilityCenterFilter"
    // 009 HIS     2022-10-19  DAKO                 New Field "All Vendors visible"
    fields
    {
        //Unsupported feature: Code Insertion on ""Other Resources"(Field 5025851)".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //begin
        /*
        // HIS318.DAKO++
        if not "Other Resources" then begin
          "Cost Center Filter ZDE" := '';
        end;
        // HIS318.DAKO--
        */
        //end;
        field(50000; "HISAllow Job Status Change"; Boolean)
        {
            Caption = 'Allow Job Status Change/Budgetmodification in Order';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
        }
        field(50001; HISAllowJobPostingQuoteChange; Boolean)
        {
            Caption = 'Allow Job Posting Quote Change';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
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
                // HIS318.DAKO++
                TestField(Rec."KVSPSAOther Resources", true);
                // HIS318.DAKO--
            end;
        }
        field(50009; HISResponsibilityCenterFilter; Text[100])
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
                        HISResponsibilityCenterFilter := HISResponsibilityCenterFilter + '|' + rRespCenter.Code;
                end;
            end;
        }
        field(50010; HISAllowSalesPostingwoJobNo; Boolean)
        {
            Caption = 'Allow Sales Posting without Job No.';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
        }
        field(50011; "HISAllowPurchPostingwoJob No."; Boolean)
        {
            Caption = 'Allow Purchase Posting without Job No.';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
        }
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
            Description = 'KVS001.stw';
        }
        field(50201; "HISCompliance Officer"; Boolean)
        {
            Caption = 'Compliance Officer';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
        }
        field(50600; "HISEdit Job Closing"; Boolean)
        {
            Caption = 'Edit Job Closing';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
        }
        field(50601; "HISEdit Job Sales Correction"; Boolean)
        {
            Caption = 'Edit Job Sales Correction';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
        }
        field(50602; "HISSet Job Status to Completed"; Boolean)
        {
            Caption = 'Set Job Status to Completed';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
        }
        field(50603; "HISUpdate Prices In Entries"; Boolean)
        {
            Caption = 'Update Prices In Entries';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
        }
    }
}
