codeunit 50142 HISMasterDocReportMgt
{
    // General Report Functions/Utilities
    var
        CompanyInfo: Record "Company Information";
        KVSKBADocumentLineFormat: Record KVSKBADocumentLineFormat;
        HISMasterDocSingleInstMgt: Codeunit HISMasterDocSingleInstMgt;

        ReportIDTxt: Label 'Report %1', MaxLength = 20, Locked = true;

    internal procedure CheckCompanyLocation(var CompanyInformation: Record "Company Information"; var HISCompanyLocation: Record "HISCompany Location"; LanguageCode: Code[10]): Boolean;
    var
        UserSetupLoc: Record "User Setup";
        HISLocationDocumentText: Record "HISLocation Document Text";
    begin
        // Retrieve HISCompanyLocation and HISLocationDocumentText. Save values to CompanyInformation/HISCompanyLocation
        UserSetupLoc.Get(UserId);
        if HISCompanyLocation.GET(UserSetupLoc."HISCompany Location Code") then begin
            CompanyInformation.Name := HISCompanyLocation.Name;
            CompanyInformation."Name 2" := HISCompanyLocation."Name 2";
            CompanyInformation.Address := HISCompanyLocation.Address;
            CompanyInformation."Address 2" := HISCompanyLocation."Address 2";
            CompanyInformation.City := HISCompanyLocation.City;
            CompanyInformation."Post Code" := HISCompanyLocation."Post Code";
            CompanyInformation."Phone No." := HISCompanyLocation."Phone No.";
            CompanyInformation."Fax No." := HISCompanyLocation."Fax No.";
            CompanyInformation."Country/Region Code" := HISCompanyLocation."Country/Region Code";
            CompanyInformation."E-Mail" := HISCompanyLocation."E-Mail";
#pragma warning disable AL0432 // TODO HIS- Remove Pragma with BC 27
            CompanyInformation."Home Page" := CopyStr(HISCompanyLocation."Home Page", 1, MaxStrLen(CompanyInformation."Home Page"));
#pragma warning restore AL0432
            CompanyInformation.KVSKBALetterShortAddress := CopyStr(HISCompanyLocation."Letter Short Address", 1, 80);
            HISCompanyLocation.CalcFields("Footer Logo");

            if LanguageCode = '' then
                exit(true);

            HISLocationDocumentText.SETRANGE("Company Location Code", HISCompanyLocation.Code);
            HISLocationDocumentText.SETRANGE("Language Code", LanguageCode);
            if HISLocationDocumentText.FindFirst() then begin
                HISCompanyLocation."Footer Text Left 1" := HISLocationDocumentText."Footer Text Left 1";
                HISCompanyLocation."Footer Text Left 2" := HISLocationDocumentText."Footer Text Left 2";
                HISCompanyLocation."Footer Text Left 3" := HISLocationDocumentText."Footer Text Left 3";
                HISCompanyLocation."Footer Text Left 4" := HISLocationDocumentText."Footer Text Left 4";
                HISCompanyLocation."Footer Text Left 5" := HISLocationDocumentText."Footer Text Left 5";
                HISCompanyLocation."Footer Text Left 6" := HISLocationDocumentText."Footer Text Left 6";
                HISCompanyLocation."Footer Text Left 7" := HISLocationDocumentText."Footer Text Left 7";
                HISCompanyLocation."Footer Text Left 8" := HISLocationDocumentText."Footer Text Left 8";
                HISCompanyLocation."Footer Text Left 9" := HISLocationDocumentText."Footer Text Left 9";
                HISCompanyLocation."Footer Text Right 1" := HISLocationDocumentText."Footer Text Right 1";
                HISCompanyLocation."Footer Text Right 2" := HISLocationDocumentText."Footer Text Right 2";
                HISCompanyLocation."Footer Text Right 3" := HISLocationDocumentText."Footer Text Right 3";
                HISCompanyLocation."Footer Text Right 4" := HISLocationDocumentText."Footer Text Right 4";
                HISCompanyLocation."Footer Text Right 5" := HISLocationDocumentText."Footer Text Right 5";
                HISCompanyLocation."Footer Text Right 6" := HISLocationDocumentText."Footer Text Right 6";
                HISCompanyLocation."Footer Text Right 7" := HISLocationDocumentText."Footer Text Right 7";
                HISCompanyLocation."Footer Text Right 8" := HISLocationDocumentText."Footer Text Right 8";
                HISCompanyLocation."Footer Text Right 9" := HISLocationDocumentText."Footer Text Right 9";
            end;
            exit(true);
        end else
            clear(HISCompanyLocation);

        exit(false);
    end;

    procedure ShowJobIndividualInformation(CompanyInformation: Record "Company Information"): Boolean
    begin
        case CompanyInformation.HISMasterDocLayoutVariant of
            CompanyInformation.HISMasterDocLayoutVariant::Warnsysteme,
            CompanyInformation.HISMasterDocLayoutVariant::BauPlan:
                exit(true);
        end;
        exit(false);
    end;

    procedure AddIndividualInformation(var MasterDoc: Codeunit "KVSKBAMasterDoc"; var TempDocHeaderBuffer: Record "KVSKBADocumentHeaderBuffer" temporary; JobNo: Code[20]) LineAdded: Boolean
    var
        Job: Record Job;
        TempDocHdgBuffer: Record KVSKBADocumentHeadingBuffer temporary;
    begin
        // Add individual job fields to heading
        LineAdded := false;

        if JobNo <> '' then
            if Job.Get(JobNo) then begin
                if Job."HISIndividual Field Caption 1" <> '' then begin
                    MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
                        Job."HISIndividual Field Caption 1", TempDocHdgBuffer.FormatDefault(),
                        Job."HISIndividual Field Value 1", TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');
                    LineAdded := true;
                end;
                if Job."HISIndividual Field Caption 2" <> '' then begin
                    MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
                        Job."HISIndividual Field Caption 2", TempDocHdgBuffer.FormatDefault(),
                        Job."HISIndividual Field Value 2", TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');
                    LineAdded := true;
                end;
                if Job."HISIndividual Field Caption 3" <> '' then begin
                    MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
                        Job."HISIndividual Field Caption 3", TempDocHdgBuffer.FormatDefault(),
                        Job."HISIndividual Field Value 3", TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');
                    LineAdded := true;
                end;
                if Job."HISIndividual Field Caption 4" <> '' then begin
                    MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
                        Job."HISIndividual Field Caption 4", TempDocHdgBuffer.FormatDefault(),
                        Job."HISIndividual Field Value 4", TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');
                    LineAdded := true;
                end;
                if Job."HISIndividual Field Caption 5" <> '' then begin
                    MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
                        Job."HISIndividual Field Caption 5", TempDocHdgBuffer.FormatDefault(),
                        Job."HISIndividual Field Value 5", TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');
                    LineAdded := true;
                end;
                if Job."HISIndividual Field Caption 6" <> '' then begin
                    MasterDoc.AddDocHeading(TempDocHeaderBuffer, TempDocHdgBuffer."Heading Type"::HeadingRight,
                        Job."HISIndividual Field Caption 6", TempDocHdgBuffer.FormatDefault(),
                        Job."HISIndividual Field Value 6", TempDocHdgBuffer.FormatDefault(), '', '', '', '', '', '');
                    LineAdded := true;
                end;
            end;
        exit;
    end;

    procedure AddCertificatePicture(var DocumentHeaderBuffer: Record "KVSKBADocumentHeaderBuffer" temporary; var MasterDoc: Codeunit "KVSKBAMasterDoc")
    begin
        // Add certififate Image Line to Document
        HISMasterDocSingleInstMgt.GetCompanyInfo(CompanyInfo);
        if CompanyInfo."HISCertificate Picture".HasValue then
            AddCertificateLine(MasterDoc, DocumentHeaderBuffer, CompanyInfo);
    end;

    procedure AddCertificateLine(var MasterDoc: Codeunit KVSKBAMasterDoc; TempKVSKBADocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer; var CompanyInfoPar: Record "Company Information")
    var
        TempKVSKBADocumentLineBuffer: Record KVSKBADocumentLineBuffer temporary;
        KVSKBADocumentTableType: Enum KVSKBADocumentTableType;
    begin
        // Add Certificate Line
        TempKVSKBADocumentLineBuffer."Table Type" := KVSKBADocumentTableType::HISCustomTable1;
        TempKVSKBADocumentLineBuffer."Line Type" := TempKVSKBADocumentLineBuffer."Line Type"::Default;
        TempKVSKBADocumentLineBuffer."Line No." := 10000;
        TempKVSKBADocumentLineBuffer."Detail Line No." := 0;
        TempKVSKBADocumentLineBuffer."Line Format String" := '';
        if CompanyInfoPar."HISCertificate Picture".HasValue then begin
            CompanyInfoPar.CalcFields("HISCertificate Picture");
            TempKVSKBADocumentLineBuffer.Picture := CompanyInfoPar."HISCertificate Picture";
            MasterDoc.AddDocLine(TempKVSKBADocumentHeaderBuffer, TempKVSKBADocumentLineBuffer);
        end;
    end;

    procedure AddHISFooterLine(var MasterDoc: Codeunit KVSKBAMasterDoc; TempKVSKBADocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer; FooterText: Text)
    var
        TempKVSKBADocumentLineBuffer: Record KVSKBADocumentLineBuffer temporary;
        KVSKBADocumentTableType: Enum KVSKBADocumentTableType;
    begin
        // Add Footer Line
        TempKVSKBADocumentLineBuffer."Table Type" := KVSKBADocumentTableType::HISCustomTable1;
        TempKVSKBADocumentLineBuffer."Line Type" := TempKVSKBADocumentLineBuffer."Line Type"::DocFooterLine;
        TempKVSKBADocumentLineBuffer."Line No." := 10000;
        TempKVSKBADocumentLineBuffer."Detail Line No." := 0;
        TempKVSKBADocumentLineBuffer."Line Format String" := KVSKBADocumentLineFormat.GetLineFormatDefault(TempKVSKBADocumentHeaderBuffer."Report ID", KVSKBADocumentLineFormat."Line Type"::DocFooterLine);
        MasterDoc.AddCustomFieldValue('HISFooterText', FooterText);
        MasterDoc.AddDocLine(TempKVSKBADocumentHeaderBuffer, TempKVSKBADocumentLineBuffer);
    end;

    procedure GetReportIDAsText(TempDocumentHeaderBuffer: Record KVSKBADocumentHeaderBuffer temporary): Text
    begin
        // Format ReportID for the new "great" KBA function
        exit(StrSubstNo(ReportIDTxt, TempDocumentHeaderBuffer."Report ID"));
    end;

}