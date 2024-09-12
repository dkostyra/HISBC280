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
            field("House Number"; Rec."House Number")
            {
                ApplicationArea = All;
            }
            field("Floor Number"; Rec."Floor Number")
            {
                ApplicationArea = All;
            }
            field("Room Number"; Rec."Room Number")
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
                RunObject = page "HISCompany Location List";
            }
        }
        addlast(Category_Process)
        {
            actionref(HISCompanyLocations_Promoted; HISCompanyLocations)
            {
            }
        }
    }
}
