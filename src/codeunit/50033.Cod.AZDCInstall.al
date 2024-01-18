codeunit 50033 "HISAZ DC Install"
{
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 000 2023-10-06  stw  HOER99-1763  Created


    trigger OnRun()
    begin
        InitializeDCTEmplates;
    end;

    var
        FieldNameAdvanceDocTypeLbl: Label '[R]egular/[A]dvance';
        AdvanceInvoiceLbl: Label 'Advance Invoice';
        RegularInvoiceLbl: Label 'Regular Invoice';
        AdvanceFirstLetterLbl: Label 'A';
        RegularInvoiceFirstLetterLbl: Label 'R';
        CaptionAdvanceLbl: Label 'A: Advance Invoice';
        CaptionDeductionLbl: Label 'A: Deduction Invoice';
        CaptionOnAccountLbl: Label 'A: Invoice on Account';
        CaptionAdvanceENULbl: Label 'A: Advance Invoice';
        CaptionDeductionENULbl: Label 'A: Deduction Invoice';
        CaptionPrepaymentENULbl: Label 'A: Prepayment Inovice';
        CaptionInvoiceLbl: Label 'R: Invoice';
        CaptionInvoiceENULbl: Label 'R: Invoice';
        FieldNameApplyToInvoiceLbl: Label 'Apply to Invoice No.';

    local procedure InitializeDCTEmplates()
    var
        DCTemplate: Record "CDC Template";
    begin
        if FindMasterTemplatesToUpdate(DCTemplate) then
            repeat
                AddTemplateFieldsToTemplate(DCTemplate);
            until DCTemplate.Next = 0;
    end;

    local procedure FindMasterTemplatesToUpdate(var DCTemplate: Record "CDC Template"): Boolean
    var
        DocumentCategory: Record "CDC Document Category";
        CategoryCodeFilter: Text;
    begin
        DocumentCategory.SetRange("Source Table No.", DATABASE::Vendor);
        DocumentCategory.SetRange("Destination Header Table No.", DATABASE::"Purchase Header");
        if not DocumentCategory.FindSet(false) then
            exit(false);

        repeat
            if CategoryCodeFilter <> '' then
                CategoryCodeFilter += '|';
            CategoryCodeFilter += DocumentCategory.Code;
        until DocumentCategory.Next = 0;

        DCTemplate.Reset;
        DCTemplate.SetFilter("Category Code", CategoryCodeFilter);
        // START KVS001.stw
        DCTemplate.SetFilter(Type, '%1|%2', DCTemplate.Type::" ", DCTemplate.Type::Master);
        // STOP KVS001.stw
        exit(DCTemplate.FindSet(false));
    end;

    local procedure AddTemplateFieldsToTemplate(DCTemplate: Record "CDC Template")
    var
        DCTemplateField: Record "CDC Template Field";
        DCTemplateFieldRule: Record "CDC Template Field Rule";
        BridgeLib: Codeunit AZDCBridgeLib;
    begin
        // Field Advance Document Type
        DCTemplateField.Init;
        DCTemplateField."Template No." := DCTemplate."No.";
        DCTemplateField.Type := DCTemplateField.Type::Header;
        DCTemplateField.Code := BridgeLib.GetAdvanceDocTypeFieldCode;
        if DCTemplateField.Find('=') then
            exit;
        DCTemplateField.Insert(true);

        DCTemplateField.Validate("Field Name", FieldNameAdvanceDocTypeLbl);
        DCTemplateField.Validate(Required, true);
        DCTemplateField.Validate("Search for Value", true);
        DCTemplateField.Validate("Insert on new Templates", true);
        DCTemplateField.Validate("Data Type", DCTemplateField."Data Type"::Text);
        DCTemplateField.Validate("Codeunit ID: Validate", CODEUNIT::AZDCBridgeLib);
        DCTemplateField.Modify(true);

        DCTemplateFieldRule.Init;
        DCTemplateFieldRule."Template No." := DCTemplate."No.";
        DCTemplateFieldRule.Type := DCTemplateFieldRule.Type::Header;
        DCTemplateFieldRule.Code := BridgeLib.GetAdvanceDocTypeFieldCode;
        DCTemplateFieldRule."Entry No." := 1;
        DCTemplateFieldRule.Rule := AdvanceFirstLetterLbl;
        DCTemplateFieldRule.Description := AdvanceInvoiceLbl;
        DCTemplateFieldRule.Insert(true);

        DCTemplateFieldRule.Init;
        DCTemplateFieldRule."Template No." := DCTemplate."No.";
        DCTemplateFieldRule.Type := DCTemplateFieldRule.Type::Header;
        DCTemplateFieldRule.Code := BridgeLib.GetAdvanceDocTypeFieldCode;
        DCTemplateFieldRule."Entry No." := 2;
        DCTemplateFieldRule.Rule := RegularInvoiceFirstLetterLbl;
        DCTemplateFieldRule.Description := RegularInvoiceLbl;
        DCTemplateFieldRule.Insert(true);

        AddFieldCaption(DCTemplateField, 10000, CaptionAdvanceLbl);
        AddFieldCaption(DCTemplateField, 20000, CaptionDeductionLbl);
        AddFieldCaption(DCTemplateField, 30000, CaptionOnAccountLbl);
        if CaptionInvoiceENULbl <> CaptionInvoiceLbl then begin // Non-english language
            AddFieldCaption(DCTemplateField, 40000, CaptionAdvanceENULbl);
            AddFieldCaption(DCTemplateField, 50000, CaptionDeductionENULbl);
            AddFieldCaption(DCTemplateField, 60000, CaptionPrepaymentENULbl);
        end;

        AddFieldCaption(DCTemplateField, 70000, CaptionInvoiceLbl);

        if CaptionInvoiceENULbl <> CaptionInvoiceLbl then  // Non-english language
            AddFieldCaption(DCTemplateField, 80000, CaptionInvoiceENULbl);

        // Field Apply to Invoice
        DCTemplateField.Init;
        DCTemplateField."Template No." := DCTemplate."No.";
        DCTemplateField.Type := DCTemplateField.Type::Header;
        DCTemplateField.Code := BridgeLib.GetApplyToInvoiceNoFieldCode;
        DCTemplateField.Insert(true);

        DCTemplateField.Validate("Field Name", FieldNameApplyToInvoiceLbl);
        DCTemplateField.Validate(Required, false);
        DCTemplateField.Validate("Search for Value", false);
        DCTemplateField.Validate("Insert on new Templates", true);
        DCTemplateField.Validate("Data Type", DCTemplateField."Data Type"::Text);
        // START KVS001.stw
        DCTemplateField.Validate("Codeunit ID: Lookup", CODEUNIT::AZDCBridgeLib);
        // STOP KVS001.stw
        DCTemplateField.Modify(true);
    end;

    local procedure AddFieldCaption(DCTEmplateField: Record "CDC Template Field"; LineNo: Integer; Caption: Text[250])
    var
        DCTemplateFieldCaption: Record "CDC Template Field Caption";
    begin
        DCTemplateFieldCaption.Init;
        DCTemplateFieldCaption."Template No." := DCTEmplateField."Template No.";
        DCTemplateFieldCaption.Type := DCTEmplateField.Type;
        DCTemplateFieldCaption.Code := DCTEmplateField.Code;
        DCTemplateFieldCaption."Line No." := LineNo;
        DCTemplateFieldCaption.Caption := Caption;
        DCTemplateFieldCaption.Insert(true);
    end;
}

