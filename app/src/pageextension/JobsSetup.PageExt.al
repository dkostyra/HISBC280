pageextension 50088 "HISJobs Setup" extends "Jobs Setup"
{
    layout
    {
        addafter(General)
        {
            group("Hörmann")
            {
                Caption = 'Hörmann', Locked = true;
                field("HISNo. Ser. Job Shipment from SO"; Rec."HISNoSerJob Shipment from SO")
                {
                    ApplicationArea = All;
                }
                field("HISJob Shipment Nos."; Rec."KVSPSAJob Shipment Nos.")
                {
                    ApplicationArea = All;
                }
                field("HISPost. Job Shipment Nos."; Rec."KVSPSAPost. Job Shipment Nos.")
                {
                    ApplicationArea = All;
                }
                field("HISIgnore No. Series Job Template"; Rec."HISIgnoreNoSeries Job Template")
                {
                    ApplicationArea = All;
                }
                field("HISBudget Block in Order"; Rec."HISBudget Block in Order")
                {
                    ApplicationArea = All;
                }
                field("HISDef. Job Value Forecast Filter"; Rec."HISDefJobValue Forecast Filter")
                {
                    ApplicationArea = All;
                }
                field("HISItem No. for Job Shipment"; Rec."HISItem No. for Job Shipment")
                {
                    ApplicationArea = All;
                }
                field("HISConf. Release Close Job Card"; Rec."HISConfRelease Close Job Card")
                {
                    ApplicationArea = All;
                }
                field("HISAllow Neg. Values in Forecast"; Rec."HISAllowNegValues in Forecast")
                {
                    ApplicationArea = All;
                }
                field("HISOverhead Surcharge %"; Rec."HISOverhead Surcharge %")
                {
                    ApplicationArea = All;
                }
                field("HISUpd. Unit Cost for Job Shipmt."; Rec."HISUpdUnitCost for Job Shipmt.")
                {
                    ApplicationArea = All;
                }
                field("HISDefault Vendor Job Budget"; Rec."HISDefault Vendor Job Budget")
                {
                    ApplicationArea = All;
                }
                field("HISDefault Ship-to Job Address"; Rec."HISDefault Ship-to Job Address")
                {
                    ApplicationArea = All;
                }
                field("HISFixed Budget on new PSP"; Rec."HISFixed Budget on new PSP")
                {
                    ApplicationArea = All;
                }
                field("HISAdv. Payment Term from Job"; Rec."HISAdv. Payment Term from Job")
                {
                    ApplicationArea = All;
                }
                field("HISUse HLG Job Fields"; Rec."HISUse HLG Job Fields")
                {
                    ApplicationArea = All;
                }
                field("HISNo Quote Check Job finish"; Rec."HISNo Quote Check Job finish")
                {
                    ApplicationArea = All;
                }
                field("HISAbsence repl. from last abs."; Rec."HISAbsenceReplfrom last abs.")
                {
                    ApplicationArea = All;
                }
                field(HISAdvPaymentTermsFromJob; Rec."HISAdv. Payment Term from Job")
                {
                    ApplicationArea = All;
                }
                field(HISCalculateBreakTimeZDEHeader; Rec.HISCalculateBreakTimeZDEHeader)
                {
                    ApplicationArea = All;
                }
                field("HISSales Proforma Invoice Caption"; Rec."HISSales Proforma Inv. Caption")
                {
                    ApplicationArea = All;
                }
                field(HISAdvProdPostingGroupFilter; Rec.HISAdvProdPostingGroupFilter)
                {
                    ApplicationArea = All;
                }
                group(Forecast)
                {
                    Caption = 'Forecast';
                    field("HIS Plan Value Version"; Rec."HIS Plan Value Version")
                    {
                        ApplicationArea = All;
                    }
                    field("HIS Forecast Value Version"; Rec."HIS Forecast Value Version")
                    {
                        ApplicationArea = All;
                    }
                }
                field("HISHandyman Job Template (Maintenance)"; Rec."HISHandyman Job Template (Maintenance)")
                {
                    ApplicationArea = All;
                }
                field("HISHandyman Job Template (Inspection)"; Rec."HISHandyman Job Template (Inspection)")
                {
                    ApplicationArea = All;
                }
                field("HISHandyman Job Template (Repair)"; Rec."HISHandyman Job Template (Repair)")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
    actions
    {
        addfirst(Navigation)
        {
            action(HISAutoDimMapping)
            {
                ApplicationArea = All;
                Caption = 'Job automatic Dimension Mapping';
                Image = LinkAccount;
                RunObject = page "Job Automatic Dimension Mappin";
            }
        }
        addlast(Category_Process)
        {
            actionref(HISAutoDimMapping_Promoted; HISAutoDimMapping)
            {
            }
        }
    }
}
