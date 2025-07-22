reportextension 50007 HISKVSPSAUnpostedJobShipment extends "KVSPSAUnposted Job - Shipment"
{
    dataset
    {
        modify(DocHeader)
        {
            trigger OnBeforePreDataItem()
            begin
                SingleInstanceMgt.SetJobShipmentPrintingType(JobShipmentPrintingType);
            end;
        }
    }

    requestpage
    {
        layout
        {
            addlast(Options)
            {
                field(HISJobShipmentPrintingType; JobShipmentPrintingType)
                {
                    ApplicationArea = All;
                    Caption = 'Printing Type', Comment = 'Druck Variante';
                    ToolTip = ' ', Locked = true;
                    Visible = GlobalJobShipmentPrintingTypeVisible;
                }
            }
        }
        trigger OnOpenPage()
        begin
            if not KBADocDispSingleInstance.GetRequestPageAlreadyOpen() then begin
                JobShipmentPrintingType := JobShipmentPrintingType::PrintWithoutPrices;
                CompanyInformation.GetRecordOnce();
                if CompanyInformation.HISMasterDocLayoutVariant = CompanyInformation.HISMasterDocLayoutVariant::Warnsysteme then
                    GlobalJobShipmentPrintingTypeVisible := true;
                KBADocDispSingleInstance.SetRequestPageAlreadyOpen(true);
            end;
        end;
    }

    trigger OnPreReport()
    begin
        if not KBADocDispSingleInstance.GetRequestPageAlreadyOpen() then
            SingleInstanceMgt.SetJobShipmentPrintingType(JobShipmentPrintingType::PrintWithoutPrices);
    end;

    var
        CompanyInformation: Record "Company Information";
        KBADocDispSingleInstance: Codeunit KVSKBADocDispSingleInstance;
        SingleInstanceMgt: Codeunit HISMasterDocSingleInstMgt;
        JobShipmentPrintingType: Enum HISJobShipmentPrintingType;
        GlobalJobShipmentPrintingTypeVisible: Boolean;
}