codeunit 50143 "HISMasterDocSingleInstMgt"
{
    // MasterDoc SingeInstance Tools 
    // Save values required in MasterDocs during Printing

    SingleInstance = true;

    var
        GlobalCompanyInformation: Record "Company Information";
        GlobalPrintCustomCaption: Boolean;
        GlobalPrintListOfTotals: Boolean;
        GlobalHidePrices: Boolean;
        GlobalPrintAdvancePaymentPlan: Boolean;
        GlobalPrintInvoicedPositionsOnly: Boolean;
        GlobalShowAdvance: Boolean;
        GlobalQuantityType: Option;
        GlobalPrintJobNoInLines: Boolean;
        GlobalHideBundleComponents: Boolean;
        GlobalJobShipmentPrintingType: Enum HISJobShipmentPrintingType;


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

    internal procedure SetHidePrices(HidePrices: Boolean)
    begin
        GlobalHidePrices := HidePrices;
    end;

    internal procedure GetHidePrices(): Boolean
    begin
        exit(GlobalHidePrices);
    end;

    internal procedure SetPrintAdvancePaymentPlan(NewValue: Boolean)
    begin
        GlobalPrintAdvancePaymentPlan := NewValue;
    end;

    internal procedure GetPrintAdvancePaymentPlan(): Boolean
    begin
        exit(GlobalPrintAdvancePaymentPlan);
    end;

    internal procedure SetPrintInvoicedPositionsOnly(NewValue: Boolean)
    begin
        GlobalPrintInvoicedPositionsOnly := NewValue;
    end;

    internal procedure GetPrintInvoicedPositionsOnly(): Boolean
    begin
        exit(GlobalPrintInvoicedPositionsOnly);
    end;

    internal procedure SetShowAdvance(NewValue: Boolean)
    begin
        GlobalShowAdvance := NewValue;
    end;

    internal procedure GetShowAdvance(): Boolean
    begin
        exit(GlobalShowAdvance);
    end;

    internal procedure SetQuantityType(NewValue: Option)
    begin
        GlobalQuantityType := NewValue;
    end;

    internal procedure GetQuantityType(): Option
    begin
        exit(GlobalQuantityType);
    end;

    internal procedure SetPrintJobNoInLines(PrintJobNoInLines: Boolean)
    begin
        GlobalPrintJobNoInLines := PrintJobNoInLines;
    end;

    internal procedure GetPrintJobNoInLines(): Boolean
    begin
        exit(GlobalPrintJobNoInLines);
    end;

    internal procedure SetHideBundleComponents(HideBundleComponents: Boolean)
    begin
        GlobalHideBundleComponents := HideBundleComponents;
    end;

    internal procedure GetHideBundleComponents(): Boolean
    begin
        exit(GlobalHideBundleComponents);
    end;

    internal procedure SetJobShipmentPrintingType(JobShipmentPrintingType: Enum HISJobShipmentPrintingType)
    begin
        GlobalJobShipmentPrintingType := JobShipmentPrintingType;
    end;

    internal procedure GetJobShipmentPrintingType(): Enum HISJobShipmentPrintingType
    begin
        exit(GlobalJobShipmentPrintingType);
    end;
}