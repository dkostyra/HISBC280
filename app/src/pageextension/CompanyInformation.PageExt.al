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
