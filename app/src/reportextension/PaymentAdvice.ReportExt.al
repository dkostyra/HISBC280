reportextension 50017 "HISPayment Advice" extends "OPP Payment Advice"
{
    dataset
    {
        modify("OPP Payment Proposal Head")
        {
            trigger OnAfterAfterGetRecord()
            var
                PaymentType: Record "OPP Payment Type Code";
                Language: Codeunit Language;
            begin
                CheckCompanyLocationLanguage("Language Code");

                if "Language Code" <> '' then
                    CurrReport.Language := Language.GetLanguageId("Language Code")
                else
                    CurrReport.Language := GlobalLanguage;

                if not PaymentType.Get("Payment Type Code") then
                    PaymentType.Init();

                CompanyInfo2.get();
                CompanyInfo2.CalcFields(Picture);
            end;
        }

        add(PageLoop)
        {
            column(HISLogoPicture; CompanyInfo2.Picture) { }
            column(HISCompanyAddr_1_; CompanyInfo2.Name) { }
            column(HISIBANCaption; IBANCaptionLbl) { }
            column(HISCompanyInfo_IBAN; CompanyInfo2.IBAN) { }
            column(HISSWIFTCaption; SwiftCaptionLbl) { }
            column(HISCompanyInfo_SWIFTCode; CompanyInfo2."SWIFT Code") { }
            column(HISSEPAHeaderText1; SEPAHeaderText1) { }
            column(HISSEPAHeaderText2; SEPAHeaderText2) { }
            column(HISSEPAFooterText1; SEPAFooterText1) { }
            column(HISSEPAFooterText2; SEPAFooterText2) { }
            column(HISFooterText_Left1; CompanyLocation."Footer Text Left 1") { }
            column(HISFooterText_Left2; CompanyLocation."Footer Text Left 2") { }
            column(HISFooterText_Left3; CompanyLocation."Footer Text Left 3") { }
            column(HISFooterText_Left4; CompanyLocation."Footer Text Left 4") { }
            column(HISFooterText_Left5; CompanyLocation."Footer Text Left 5") { }
            column(HISFooterText_Left6; CompanyLocation."Footer Text Left 6") { }
            column(HISFooterText_Left7; CompanyLocation."Footer Text Left 7") { }
            column(HISFooterText_Left8; CompanyLocation."Footer Text Left 8") { }
            column(HISFooterText_Left9; CompanyLocation."Footer Text Left 9") { }
            column(HISFooterText_Right1; CompanyLocation."Footer Text Right 1") { }
            column(HISFooterText_Right2; CompanyLocation."Footer Text Right 2") { }
            column(HISFooterText_Right3; CompanyLocation."Footer Text Right 3") { }
            column(HISFooterText_Right4; CompanyLocation."Footer Text Right 4") { }
            column(HISFooterText_Right5; CompanyLocation."Footer Text Right 5") { }
            column(HISFooterText_Right6; CompanyLocation."Footer Text Right 6") { }
            column(HISFooterText_Right7; CompanyLocation."Footer Text Right 7") { }
            column(HISFooterText_Right8; CompanyLocation."Footer Text Right 8") { }
            column(HISFooterText_Right9; CompanyLocation."Footer Text Right 9") { }
        }
    }

    local procedure CheckCompanyLocationLanguage(pLanguageCode: Code[10])
    var
        rLocDocText: Record "HISLocation Document Text";
        rDocText: Record KVSKBADocumentTextTranslation;
        UserSetupLoc: Record "User Setup";
    begin
        UserSetupLoc.Get(UserId);
        if CompanyLocation.Get(UserSetupLoc."HISCompany Location Code") then begin
            rLocDocText.SetRange("Company Location Code", CompanyLocation.Code);
            rLocDocText.SetRange("Language Code", pLanguageCode);
            if rLocDocText.FindFirst() then begin
                CompanyLocation."Footer Text Left 1" := rLocDocText."Footer Text Left 1";
                CompanyLocation."Footer Text Left 2" := rLocDocText."Footer Text Left 2";
                CompanyLocation."Footer Text Left 3" := rLocDocText."Footer Text Left 3";
                CompanyLocation."Footer Text Left 4" := rLocDocText."Footer Text Left 4";
                CompanyLocation."Footer Text Left 5" := rLocDocText."Footer Text Left 5";
                CompanyLocation."Footer Text Left 6" := rLocDocText."Footer Text Left 6";
                CompanyLocation."Footer Text Left 7" := rLocDocText."Footer Text Left 7";
                CompanyLocation."Footer Text Left 8" := rLocDocText."Footer Text Left 8";
                CompanyLocation."Footer Text Left 9" := rLocDocText."Footer Text Left 9";
                CompanyLocation."Footer Text Right 1" := rLocDocText."Footer Text Right 1";
                CompanyLocation."Footer Text Right 2" := rLocDocText."Footer Text Right 2";
                CompanyLocation."Footer Text Right 3" := rLocDocText."Footer Text Right 3";
                CompanyLocation."Footer Text Right 4" := rLocDocText."Footer Text Right 4";
                CompanyLocation."Footer Text Right 5" := rLocDocText."Footer Text Right 5";
                CompanyLocation."Footer Text Right 6" := rLocDocText."Footer Text Right 6";
                CompanyLocation."Footer Text Right 7" := rLocDocText."Footer Text Right 7";
                CompanyLocation."Footer Text Right 8" := rLocDocText."Footer Text Right 8";
                CompanyLocation."Footer Text Right 9" := rLocDocText."Footer Text Right 9";
            end else
                rLocDocText.Init();
        end;

        if (rLocDocText."Footer Text Left 1" = '') then begin

            rDocText.SetRange("Language Code", pLanguageCode);
            if not rDocText.FindFirst() then begin
                rDocText.Reset();
                rDocText.SetRange("Default Language", true);
            end;

            if rDocText.FindFirst() then begin
                CompanyLocation.Init();
                CompanyLocation."Footer Text Left 1" := rDocText."Footer Text Left 1";
                CompanyLocation."Footer Text Left 2" := rDocText."Footer Text Left 2";
                CompanyLocation."Footer Text Left 3" := rDocText."Footer Text Left 3";
                CompanyLocation."Footer Text Left 4" := rDocText."Footer Text Left 4";
                CompanyLocation."Footer Text Left 5" := rDocText."HISFooter Text Left 5";
                CompanyLocation."Footer Text Left 6" := rDocText."HISFooter Text Left 6";
                CompanyLocation."Footer Text Left 7" := rDocText."HISFooter Text Left 7";
                CompanyLocation."Footer Text Right 1" := rDocText."Footer Text Center-Right 1" + rDocText."Footer Text Right 1";
                CompanyLocation."Footer Text Right 2" := rDocText."Footer Text Center-Right 2" + rDocText."Footer Text Right 2";
                CompanyLocation."Footer Text Right 3" := rDocText."Footer Text Center-Right 3" + rDocText."Footer Text Right 3";
                CompanyLocation."Footer Text Right 4" := rDocText."Footer Text Center-Right 4" + rDocText."Footer Text Right 4";
                CompanyLocation."Footer Text Right 5" := rDocText."HISFooter Text Right 5";
                CompanyLocation."Footer Text Right 6" := rDocText."HISFooter Text Right 6";
                CompanyLocation."Footer Text Right 7" := rDocText."HISFooter Text Right 7";
            end;
        end;
    end;

    var
        CompanyLocation: Record "HISCompany Location";
        CompanyInfo2: Record "Company Information";
        SEPAHeaderText1: Label 'Dear Ladies and Gentlemen,';
        SEPAHeaderText2: Label 'with SEPA transfer we have following items subject to the correctness of your delivery or service and the invoice paid.';
        SEPAFooterText2: Label 'Best Regards,';
        SEPAFooterText1: Label 'This letter was generated automatically and is valid without a signature.';
        IBANCaptionLbl: Label 'IBAN';
        SwiftCaptionLbl: Label 'SWIFT';
}
