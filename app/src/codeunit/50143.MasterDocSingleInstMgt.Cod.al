codeunit 50143 "HISMasterDocSingleInstMgt"
{
    // MasterDoc SingeInstance Tools 
    // Save values required in MasterDocs during Printing

    SingleInstance = true;

    var
        GlobalCompanyInformation: Record "Company Information";

    internal procedure InitDocumentInfo()
    begin
        // Reset/Retrieve all globals
        GlobalCompanyInformation.Get();
    end;

    internal procedure GetCompanyInfo(var CompanyInformationVar: Record "Company Information")
    begin
        // Retrieve GlobalCompanyInfo
        CompanyInformationVar := GlobalCompanyInformation;
    end;
}