// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-04-16  AnMa    200183927   Steuerung Druck Projektbeschreibung
// 2026-05-07  AnMa    200182120   Druck Add. Information (KTR und Teil-Akt. der Umlagerungszeile)
codeunit 50143 "HISMasterDocSingleInstMgt"
{
    // MasterDoc SingeInstance Tools 
    // Save values required in MasterDocs during Printing

    SingleInstance = true;

    var
        GlobalCompanyInformation: Record "Company Information";
        GlobalJobsSetup: Record "Jobs Setup";
        GlobalPrintCustomCaption: Boolean;
        GlobalPrintListOfTotals: Boolean;
        GlobalHidePrices: Boolean;
        GlobalPrintAdvancePaymentPlan: Boolean;
        GlobalPrintInvoicedPositionsOnly: Boolean;
        GlobalShowAdvance: Boolean;
        GlobalQuantityType: Option;
        GlobalPrintJobNoInLines: Boolean;
        GlobalHideBundleComponents: Boolean;
        GlobalPrintReminderLevel: Boolean;
        GlobalRequestPageInitialized: Boolean;
        GlobalJobShipmentPrintingType: Enum HISJobShipmentPrintingType;
        GlobalAlternativeDocCaption: Text[100];
        GlobalPurchOrderPrintJobDescription: Boolean; // Ticket#200183927
        GlobalTranfserOrderPrintAddInfoDocLine: Boolean; //Ticket#200182120 

    internal procedure InitDocumentInfo()
    begin
        // Reset/Retrieve all globals
        GlobalCompanyInformation.Get();
        GlobalJobsSetup.Get();
    end;

    internal procedure GetCompanyInfo(var CompanyInformationVar: Record "Company Information")
    begin
        // Retrieve GlobalCompanyInfo
        CompanyInformationVar := GlobalCompanyInformation;
    end;

    internal procedure GetJobsSetup(var JobsSetupVar: Record "Jobs Setup")
    begin
        // Retrieve GlobalJobsSetup
        JobsSetupVar := GlobalJobsSetup;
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

    internal procedure SetPrintReminderLevel(NewValue: Boolean)
    begin
        GlobalPrintReminderLevel := NewValue;
    end;

    internal procedure GetPrintReminderLevel(): Boolean
    begin
        exit(GlobalPrintReminderLevel);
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

    internal procedure SetRequestPageInitialized(NewValue: Boolean)
    begin
        GlobalRequestPageInitialized := NewValue;
    end;

    internal procedure GetRequestPageInitialized(): Boolean
    begin
        exit(GlobalRequestPageInitialized);
    end;

    internal procedure SetJobShipmentPrintingType(JobShipmentPrintingType: Enum HISJobShipmentPrintingType)
    begin
        GlobalJobShipmentPrintingType := JobShipmentPrintingType;
    end;

    internal procedure GetJobShipmentPrintingType(): Enum HISJobShipmentPrintingType
    begin
        exit(GlobalJobShipmentPrintingType);
    end;

    internal procedure SetAlternativeDocCaption(NewCaption: Text[100])
    begin
        GlobalAlternativeDocCaption := NewCaption;
    end;

    internal procedure GetAlternativeDocCaption(): Text[100]
    begin
        exit(GlobalAlternativeDocCaption);
    end;
    // Start HIS Ticket#200183927
    internal procedure SetPurchOrderPrintJobDescirption(Print: Boolean)
    begin
        GlobalPurchOrderPrintJobDescription := Print;
    end;

    internal procedure GetPurchOrderPrintJobDescirption(): Boolean
    begin
        exit(GlobalPurchOrderPrintJobDescription);
    end;
    // Stop HIS Ticket#200183927

    // Start HIS Ticket#200182120
    internal procedure SetTransferOrderPrintAddInfoDocLine(Print: Boolean)
    begin
        GlobalTranfserOrderPrintAddInfoDocLine := Print;
    end;

    internal procedure GetTransferOrderPrintAddInfoDocLine(): Boolean
    begin
        exit(GlobalTranfserOrderPrintAddInfoDocLine);
    end;
    // Stop HIS Ticket#200182120
}