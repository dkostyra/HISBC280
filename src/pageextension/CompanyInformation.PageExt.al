pageextension 50001 "HISCompany Information" extends "Company Information"
{
    // #1..51
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-08  stw     251          Insert field "Certificate Picture"
    //                         906          New Action: CompanyLocations
    layout
    {
        addafter("Home Page")
        {
            field("HISCertificate Picture"; Rec."HISCertificate Picture")
            {
                ApplicationArea = All;
                Description = 'KVS NEw';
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
