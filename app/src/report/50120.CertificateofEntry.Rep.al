report 50120 "HISCertificate of Entry"
{
    ApplicationArea = All;
    Caption = 'Certificate of Entry';
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/CertificateofEntry.rdlc';
    UseRequestPage = true;
    UsageCategory = ReportsAndAnalysis;


    dataset
    {
        dataitem("Sales Invoice Header"; "Sales Invoice Header")
        {
            RequestFilterFields = "No.";
            column(No_SalesInvoiceHeader; "Sales Invoice Header"."No.") { }
            column(txtAccordingToInvoice; txtAccordingToInvoice) { }
            dataitem(PageLoop; Integer)
            {
                DataItemTableView = sorting(Number)
                                    where(Number = const(1));
                column(CustAddr1; CustAddr[1]) { }
                column(CustAddr2; CustAddr[2]) { }
                column(CustAddr3; CustAddr[3]) { }
                column(CustAddr4; CustAddr[4]) { }
                column(CustAddr5; CustAddr[5]) { }
                column(CustAddr6; CustAddr[6]) { }
                dataitem("Sales Invoice Line"; "Sales Invoice Line")
                {
                    DataItemLink = "Sell-to Customer No." = field("Sell-to Customer No."),
                                   "Document No." = field("No.");
                    DataItemLinkReference = "Sales Invoice Header";
                    DataItemTableView = sorting("Document No.", "Line No.")
                                        where(Type = const("G/L Account"));
                    column(PosDescription; PosDescription) { }
                    column(ShippingDate; ShippingDate) { }

                    trigger OnAfterGetRecord()
                    var
                        AdvPlan: Record "KVSADVAdvance Planning Entry";
                        PSPLine: Record KVSPSAJobPSPLine;
                    begin
                        PSPLine.SetRange("Job No.", "Sales Invoice Header"."KVSPSAJob No.");
                        PSPLine.SetRange(Type, PSPLine.Type::"Work Package");
                        PSPLine.SetRange("No.", "Sales Invoice Line"."KVSPSAWork Package Code");
                        if PSPLine.FindLast() then
                            PosDescription := PSPLine.Description
                        else
                            PosDescription := 'No Lines found';

                        if AdvPlan.Get("Sales Invoice Line"."KVSADVEntry No. Planning Entry") then
                            ShippingDate := AdvPlan."Description 2"
                        else
                            ShippingDate := 'No Date found';
                    end;
                }
            }

            trigger OnAfterGetRecord()
            begin
                if StrPos("Sales Invoice Header"."Gen. Bus. Posting Group", 'EU') = 0 then
                    CurrReport.Quit();

                FormatAddr.SalesInvBillTo(CustAddr, "Sales Invoice Header");
                txtAccordingToInvoice := StrSubstNo(txtAccInv, "Sales Invoice Header"."No.");
            end;
        }
    }

    requestpage
    {
        actions { }

        trigger OnOpenPage()
        var
            SalesInvHeader: Record "Sales Invoice Header";
        begin
            if SalesInvHeader.Get("Sales Invoice Header".GetFilter("No.")) then
                if StrPos(SalesInvHeader."Gen. Bus. Posting Group", 'EU') = 0 then
                    CurrReport.Quit();
        end;
    }

    labels { }

    var
        FormatAddr: Codeunit "Format Address";
        txtAccInv: Label 'gemäß Rechnung / according to invoice %1';
        ShippingDate: Text;
        CustAddr: array[10] of Text[100];
        PosDescription: Text[100];
        txtAccordingToInvoice: Text[100];
}
