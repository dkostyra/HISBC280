codeunit 50143 "HISMasterDocSingleInstMgt"
{
    // MasterDoc SingeInstance Tools 
    // Save values required in MasterDocs during Printing

    SingleInstance = true;

    var
        GlobalCompanyInformation: Record "Company Information";
        GlobalPrintCustomCaption: Boolean;
        GlobalPrintListOfTotals: Boolean;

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

    internal procedure SetPrintCustomCaption(PrintCustomCaption: Boolean)
    begin
        GlobalPrintCustomCaption := PrintCustomCaption;
    end;

    internal procedure GetPrintCustomCaption(): Boolean
    begin
        exit(GlobalPrintCustomCaption);
    end;

    internal procedure SetPrintListOfTotals(PrintListOfTotals: Boolean)
    begin
        GlobalPrintListOfTotals := PrintListOfTotals;
    end;

    internal procedure GetPrintListOfTotals(): Boolean
    begin
        exit(GlobalPrintListOfTotals);
    end;
}