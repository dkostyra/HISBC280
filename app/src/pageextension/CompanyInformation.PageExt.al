pageextension 50001 "HISCompany Information" extends "Company Information"
{
    layout
    {
        addafter("Home Page")
        {
            field("HISCertificate Picture"; Rec."HISCertificate Picture")
            {
                ApplicationArea = All;
            }
        }
        addlast(KVSKBADocumentsGroup)
        {
            group(HISDocumentSettings)
            {
                Caption = 'HIS Document Settings', Comment = 'HIS Belegeinstellungen';

                field(HISMasterDocLayoutVariant; Rec.HISMasterDocLayoutVariant)
                {
                    ApplicationArea = All;
                }
                field(HISMasterDocFooterVariant; Rec.HISMasterDocFooterVariant)
                {
                    ApplicationArea = All;
                }
                field(HISMasterDocLogoPaddingLeft; Rec.HISMasterDocLogoPaddingLeft)
                {
                    ApplicationArea = All;
                }
            }
        }
    }
    actions
    {
        addafter("Report Layouts")
        {
            action(HISCompanyLocations)
            {
                ApplicationArea = All;
                Caption = 'Company Locations';
                Image = Home;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = page "HISCompany Location List";
            }
        }
    }
}
