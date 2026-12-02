// HOER83-102: Copy of page 5025882 "KVSPSAChange SalesLine" (KUMAVISION project 25.6, branch Hoermann-25.5) for HISInvoiceSuggestion,
// as DefInvSugLine of the standard page is internal.
page 50135 HISChangeSalesLine
{
    ApplicationArea = All;
    Caption = 'Change Sales Line Quantity';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    SourceTable = "Sales Header";
    UsageCategory = None;

    layout
    {
        area(Content)
        {
            field(Description; GlobalSalesLine.Description)
            {
                Caption = 'Description';
                Editable = false;
                ToolTip = ' ', Locked = true;

                trigger OnValidate()
                begin
                    SalesLineDescriptionOnAfterVal();
                end;
            }
            field(Status; Rec.Status)
            {
                Caption = 'Status';
                ToolTip = ' ', Locked = true;
            }
            group(SalesUnit)
            {
                Caption = 'Sales Unit of Measure';
                field(Unit; GlobalSalesLine."Unit of Measure Code")
                {
                    Caption = 'Unit';
                    Editable = false;
                    ToolTip = ' ', Locked = true;
                }
                field(OrderQuantityBase; GlobalSalesLine.Quantity)
                {
                    Caption = 'Order Quantity (Base)';
                    DecimalPlaces = 0 : 5;
                    ToolTip = ' ', Locked = true;

                    trigger OnValidate()
                    begin
                        SalesLineQuantityOnAfterValida();
                    end;
                }
                field(OutstandingQty; GlobalSalesLine."Outstanding Quantity")
                {
                    Caption = 'Outstanding Quantity';
                    DecimalPlaces = 0 : 5;
                    Editable = false;
                    ToolTip = ' ', Locked = true;
                }
                field(DeductionQtySalesUnitCtrl; GlobalDeductionQtySalesUnit)
                {
                    Caption = 'Invoice Qty.';
                    DecimalPlaces = 0 : 5;
                    Editable = false;
                    ToolTip = ' ', Locked = true;
                }
            }
            group(BaseUnitofMeasure)
            {
                Caption = 'Base Unit of Measure';
                field(BaseUnitCodeCtrl; GlobalBaseUnitCode)
                {
                    Caption = 'Unit';
                    Editable = false;
                    ToolTip = ' ', Locked = true;
                }
                field(OrderQuantity; GlobalSalesLine."Quantity (Base)")
                {
                    Caption = 'Order Quantity';
                    DecimalPlaces = 0 : 5;
                    Editable = false;
                    ToolTip = ' ', Locked = true;

                    trigger OnValidate()
                    begin
                        SalesLineQuantityBaseOnAfterVa();
                    end;
                }
                field(OutstandingQtyBase; GlobalSalesLine."Outstanding Qty. (Base)")
                {
                    Caption = 'Outstanding Qty. (Base)';
                    DecimalPlaces = 0 : 5;
                    Editable = false;
                    ToolTip = ' ', Locked = true;
                }
                field(DeductionQtyCtrl; GlobalDeductionQty)
                {
                    Caption = 'Invoice Qty.';
                    DecimalPlaces = 0 : 5;
                    Editable = false;
                    ToolTip = ' ', Locked = true;
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action(OpenOrder)
            {
                Caption = 'Open Order';
                Image = ReOpen;
                ToolTip = ' ', Locked = true;

                trigger OnAction()
                var
                    ReleaseSalesDocument: Codeunit "Release Sales Document";
                begin
                    if Rec.Status = Rec.Status::Released then
                        ReleaseSalesDocument.Reopen(Rec);

                    CurrPage.Update(false);
                end;
            }
            action(ReleaseDocument)
            {
                Caption = 'Release Document';
                Image = ReleaseDoc;
                ToolTip = ' ', Locked = true;

                trigger OnAction()
                var
                    ReleaseSalesDocument: Codeunit "Release Sales Document";
                begin
                    ReleaseSalesDocument.PerformManualRelease(Rec);
                    CurrPage.Update(false);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(OpenOrder_Promoted; OpenOrder) { }
                actionref(ReleaseDocument_Promoted; ReleaseDocument) { }
            }
        }
    }

    trigger OnAfterGetRecord()
    var
        InvoiceSuggestionLine: Record "KVSPSAInvoice Suggestion Line";
    begin
        GlobalSalesLine.Get(Enum::"Sales Document Type"::Order, GlobalActualInvoiceSuggestionLine."Cross-Ref. Sales Order", GlobalActualInvoiceSuggestionLine."Cross-Ref. Sales Order Line");
        GetBaseUnitCode();

        if not GlobalGotFirstTime then begin
            GlobalOldQty := GlobalSalesLine."Quantity (Base)";
            GlobalGotFirstTime := true;
        end;

        GlobalDeductionQty := 0;

        InvoiceSuggestionLine.SetRange("Worksheet Template Name", GlobalActualInvoiceSuggestionLine."Worksheet Template Name");
        InvoiceSuggestionLine.SetRange("Journal Batch Name", GlobalActualInvoiceSuggestionLine."Journal Batch Name");
        InvoiceSuggestionLine.SetRange(Indentation, 4);
        InvoiceSuggestionLine.SetRange("Cross-Ref. Sales Order", GlobalActualInvoiceSuggestionLine."Cross-Ref. Sales Order");
        InvoiceSuggestionLine.SetRange("Cross-Ref. Sales Order Line", GlobalActualInvoiceSuggestionLine."Cross-Ref. Sales Order Line");
        InvoiceSuggestionLine.SetRange(SumLine, false);
        InvoiceSuggestionLine.CalcSums("Invoicing Quantity");
        GlobalDeductionQty := InvoiceSuggestionLine."Invoicing Quantity";

        if GlobalBaseUnitCode <> GlobalSalesLine."Unit of Measure Code" then
            GlobalDeductionQtySalesUnit := GlobalDeductionQty / GlobalSalesLine."Qty. per Unit of Measure"
        else
            GlobalDeductionQtySalesUnit := GlobalDeductionQty;
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    var
        ConfirmManagement: Codeunit "Confirm Management";
        ReleaseSalesDocument: Codeunit "Release Sales Document";
        ReleaseDocumentQst: Label 'Do you want to release the document?';
    begin
        if CloseAction = Action::LookupCancel then
            RestoreOldQty();

        GlobalSalesLine.Modify();

        if CloseAction = Action::LookupOK then
            if Rec.Status <> Rec.Status::Released then
                if ConfirmManagement.GetResponseOrDefault(ReleaseDocumentQst, true) then
                    ReleaseSalesDocument.PerformManualRelease(Rec);
    end;

    var
        GlobalActualInvoiceSuggestionLine: Record "KVSPSAInvoice Suggestion Line";
        GlobalSalesLine: Record "Sales Line";
        GlobalGotFirstTime: Boolean;
        GlobalBaseUnitCode: Code[20];
        GlobalDeductionQty: Decimal;
        GlobalDeductionQtySalesUnit: Decimal;
        GlobalOldQty: Decimal;
        OpenDocumentMsg: Label 'You need to open the order first.';

    procedure DefInvSugLine(InvoiceSuggestionLine: Record "KVSPSAInvoice Suggestion Line")
    begin
        GlobalActualInvoiceSuggestionLine := InvoiceSuggestionLine;
    end;

    local procedure GetBaseUnitCode()
    var
        Item: Record Item;
        Resource: Record Resource;
    begin
        if (GlobalSalesLine.Type = GlobalSalesLine.Type::Item) and
            Item.Get(GlobalSalesLine."No.")
        then
            GlobalBaseUnitCode := Item."Base Unit of Measure";
        if (GlobalSalesLine.Type = GlobalSalesLine.Type::Resource) and
            Resource.Get(GlobalSalesLine."No.")
        then
            GlobalBaseUnitCode := Resource."Base Unit of Measure";
    end;

    local procedure RestoreOldQty()
    begin
        if Rec.Status = Rec.Status::Open then
            GlobalSalesLine.Validate(Quantity, GlobalOldQty);
    end;

    local procedure SalesLineDescriptionOnAfterVal()
    begin
        if Rec.Status = Rec.Status::Open then begin
            GlobalSalesLine.Validate(Quantity);
            if GlobalSalesLine.Quantity <> 0 then
                GlobalSalesLine.KVSKBAPrintLine := true;

            GlobalSalesLine.Modify();
        end else begin
            GlobalSalesLine.Quantity := GlobalOldQty;
            Message(OpenDocumentMsg);
        end;
    end;

    local procedure SalesLineQuantityBaseOnAfterVa()
    begin
        if Rec.Status = Rec.Status::Open then begin
            GlobalSalesLine.Validate(Quantity);
            if GlobalSalesLine.Quantity <> 0 then
                GlobalSalesLine.KVSKBAPrintLine := true;

            GlobalSalesLine.Modify();
        end else begin
            GlobalSalesLine.Quantity := GlobalOldQty;
            Message(OpenDocumentMsg);
        end;
    end;

    local procedure SalesLineQuantityOnAfterValida()
    var
        SalesDocJobBudChanging: Codeunit KVSPSASalesDocJobBudChanging;
    begin
        if Rec.Status = Rec.Status::Open then begin
            GlobalSalesLine.Validate(Quantity);
            if GlobalSalesLine.Quantity <> 0 then
                GlobalSalesLine.KVSKBAPrintLine := true;

            SalesDocJobBudChanging.SynchronizeSalesLineToJob(GlobalSalesLine, Enum::KVSPSASyncSalesToJobProcType::Change, GlobalSalesLine.FieldNo(Quantity));
            GlobalSalesLine.Modify();
        end else begin
            GlobalSalesLine.Quantity := GlobalOldQty;
            Message(OpenDocumentMsg);
        end;
    end;
}