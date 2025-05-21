page 50076 "HISPurch. Order Lines HLG"
{
    ApplicationArea = All;
    Caption = 'Purch. Order Lines';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = List;
    SourceTable = "Purchase Line";
    SourceTableView = sorting("Document Type", "Document No.", "Line No.")
                      where("Document Type" = const(Order));
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            group(Control50058)
            {
                ShowCaption = false;
                field(DocNoFilter; DocNoFilter)
                {
                    Caption = 'Document No. Filter';
                    Lookup = true;
                    TableRelation = "Purchase Header"."No." where("Document Type" = const(Order));

                    trigger OnValidate()
                    begin
                        if DocNoFilter = '' then
                            Rec.SetRange("Document No.")
                        else
                            Rec.SetRange("Document No.", DocNoFilter);
                        CurrPage.Update();
                    end;
                }
                field(JobNoFilter; JobNoFilter)
                {
                    Caption = 'Job No. Filter';
                    Lookup = true;
                    TableRelation = Job."No.";

                    trigger OnValidate()
                    begin
                        if JobNoFilter = '' then
                            Rec.SetRange("Job No.")
                        else
                            Rec.SetRange("Job No.", JobNoFilter);
                        CurrPage.Update();
                    end;
                }
                field(VendNoFilter; VendNoFilter)
                {
                    Caption = 'Buy-from Vendor No. Filter';
                    Lookup = true;
                    TableRelation = Vendor."No.";

                    trigger OnValidate()
                    begin
                        if VendNoFilter = '' then
                            Rec.SetRange("Buy-from Vendor No.")
                        else
                            Rec.SetRange("Buy-from Vendor No.", VendNoFilter);
                        CurrPage.Update();
                    end;
                }
            }
            repeater(RepeaterCtrl)
            {
                field("Buy-from Vendor No."; Rec."Buy-from Vendor No.") { }
                field("Buy-from Vendor Name"; VendorName)
                {
                    Caption = 'Buy-from Vendor Name';
                }
                field("Document No."; Rec."Document No.")
                {
                    Editable = false;
                }
                field("Line No."; Rec."Line No.")
                {
                    Editable = false;
                }
                field(Type; Rec.Type)
                {
                    Editable = false;
                }
                field("No."; Rec."No.")
                {
                    Editable = false;
                }
                field("Location Code"; Rec."Location Code") { }
                field("Expected Receipt Date"; Rec."Expected Receipt Date") { }
                field(Description; Rec.Description) { }
                field("Description 2"; Rec."Description 2")
                {
                    Visible = false;
                }
                field("Unit of Measure"; Rec."Unit of Measure")
                {
                    Editable = false;
                }
                field(Quantity; Rec.Quantity)
                {
                    Editable = false;
                }
                field("Outstanding Quantity"; Rec."Outstanding Quantity") { }
                field("Direct Unit Cost"; Rec."Direct Unit Cost")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Unit Cost (LCY)"; Rec."Unit Cost (LCY)")
                {
                    Visible = false;
                }
                field("VAT %"; Rec."VAT %")
                {
                    Visible = false;
                }
                field(Amount; Rec.Amount) { }
                field("Amount Including VAT"; Rec."Amount Including VAT")
                {
                    Visible = false;
                }
                field("Unit Price (LCY)"; Rec."Unit Price (LCY)")
                {
                    Visible = false;
                }
                field("Shortcut Dimension 1 Code"; Rec."Shortcut Dimension 1 Code")
                {
                    Visible = false;
                }
                field("Shortcut Dimension 2 Code"; Rec."Shortcut Dimension 2 Code")
                {
                    Visible = false;
                }
                field("Job No."; Rec."Job No.") { }
                field("Outstanding Amount"; Rec."Outstanding Amount")
                {
                    Visible = false;
                }
                field("Qty. Rcd. Not Invoiced"; Rec."Qty. Rcd. Not Invoiced")
                {
                    Visible = false;
                }
                field("Amt. Rcd. Not Invoiced"; Rec."Amt. Rcd. Not Invoiced")
                {
                    Visible = false;
                }
                field("Quantity Received"; Rec."Quantity Received") { }
                field("Quantity Invoiced"; Rec."Quantity Invoiced") { }
                field("Pay-to Vendor No."; Rec."Pay-to Vendor No.")
                {
                    Visible = false;
                }
                field("Vendor Item No."; Rec."Vendor Item No.") { }
                field("Gen. Bus. Posting Group"; Rec."Gen. Bus. Posting Group")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Gen. Prod. Posting Group"; Rec."Gen. Prod. Posting Group")
                {
                    Editable = false;
                    Visible = false;
                }
                field("VAT Bus. Posting Group"; Rec."VAT Bus. Posting Group")
                {
                    Editable = false;
                    Visible = false;
                }
                field("VAT Prod. Posting Group"; Rec."VAT Prod. Posting Group")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    Visible = false;
                }
                field("Outstanding Amount (LCY)"; Rec."Outstanding Amount (LCY)")
                {
                    Visible = false;
                }
                field("Amt. Rcd. Not Invoiced (LCY)"; Rec."Amt. Rcd. Not Invoiced (LCY)")
                {
                    Visible = false;
                }
                field("Unit Cost"; Rec."Unit Cost")
                {
                    Visible = false;
                }
                field("Line Amount"; Rec."Line Amount")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Variant Code"; Rec."Variant Code") { }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    Editable = false;
                }
                //field("Cross-Reference No."; Rec."Cross-Reference No.") { }

                field("Planned Receipt Date"; Rec."Planned Receipt Date") { }
                field("Order Date"; Rec."Order Date") { }
                field("Requested Receipt Date"; Rec."Requested Receipt Date") { }
                field("Promised Receipt Date"; Rec."Promised Receipt Date") { }
                field("Receipt not later than"; Rec."HISReceipt not later than") { }
                field("HISGuarantee Statement No."; Rec."HISGuarantee Statement No.") { }
                field("HISGuarantee Statement Status"; Rec."HISGuarantee Statement Status")
                {
                    Editable = false;
                }
                field("HISCustomer Reference"; Rec."HISCustomer Reference") { }
                field("Work Package Code"; Rec."KVSPSAWork Package Code") { }
                field("Job Description"; Rec."KVSPSAJob Description") { }
                field("Job Account No."; Rec."KVSPSAJob Account No.")
                {
                    Visible = false;
                }
                field("Budget Line No."; Rec."KVSPSABudget Line No.")
                {
                    Editable = false;
                    Visible = false;
                }
                field("To-Do No."; Rec."KVSPSATo-Do No.") { }
                field("Phase Code"; Rec."KVSPSAPhase Code")
                {
                    Visible = false;
                }
                field("Task Code"; Rec."KVSPSATask Code")
                {
                    Visible = false;
                }
                field("Step Code"; Rec."KVSPSAStep Code")
                {
                    Visible = false;
                }
                field("Work Type Code"; Rec."KVSPSAWork Type Code")
                {
                    Visible = false;
                }
            }
        }
        area(FactBoxes)
        {
            part(Control50057; "Purchase Order Subform")
            {
                SubPageLink = "Document Type" = field("Document Type"),
                              "Document No." = field("Document No.");
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Standardsortierung)
            {
                Caption = 'Standard Sorting';
                Image = Worksheet;
                ShortcutKey = 'Ctrl+S';
                ToolTip = 'Stellt die ursprüngliche Standardsortierung der Daten wieder her.';

                trigger OnAction()
                begin
                    Rec.SetCurrentKey("Document Type", "Document No.", "Line No.");
                    CurrPage.Update();
                end;
            }
            group("&Line")
            {
                Caption = 'Line';
                Image = Line;
                group("Item Availability by")
                {
                    Caption = 'Item Availability by';
                    Image = ItemAvailability;
                    action(EventAction)
                    {
                        Caption = 'Event';
                        Image = "Event";

                        trigger OnAction()
                        begin
                            PurchAvailabilityMgt.ShowItemAvailabilityFromPurchLine(Rec, Enum::"Item Availability Type"::"Event");
                        end;
                    }
                    action(Period)
                    {
                        Caption = 'Period';
                        Image = Period;

                        trigger OnAction()
                        begin
                            PurchAvailabilityMgt.ShowItemAvailabilityFromPurchLine(Rec, Enum::"Item Availability Type"::Period);
                        end;
                    }
                    action(Variant)
                    {
                        Caption = 'Variant';
                        Image = ItemVariant;

                        trigger OnAction()
                        begin
                            PurchAvailabilityMgt.ShowItemAvailabilityFromPurchLine(Rec, Enum::"Item Availability Type"::Variant);
                        end;
                    }
                    action(Location)
                    {
                        AccessByPermission = tabledata Location = R;
                        Caption = 'Location';
                        Image = Warehouse;

                        trigger OnAction()
                        begin
                            PurchAvailabilityMgt.ShowItemAvailabilityFromPurchLine(Rec, Enum::"Item Availability Type"::Location);
                        end;
                    }
                    action(BOMLevel)
                    {
                        Caption = 'BOM Level';
                        Image = BOMLevel;

                        trigger OnAction()
                        begin
                            PurchAvailabilityMgt.ShowItemAvailabilityFromPurchLine(Rec, Enum::"Item Availability Type"::BOM);
                        end;
                    }
                }
                action(ReservationEntries)
                {
                    AccessByPermission = tabledata Item = R;
                    Caption = 'Reservation Entries';
                    Image = ReservationLedger;

                    trigger OnAction()
                    begin
                        Rec.ShowReservationEntries(true);
                    end;
                }
                action(ItemTrackingLines)
                {
                    Caption = 'Item Tracking Lines';
                    Image = ItemTrackingLines;
                    ShortcutKey = 'Shift+Ctrl+I';

                    trigger OnAction()
                    begin
                        Rec.OpenItemTrackingLines();
                    end;
                }
                action(Dimensions)
                {
                    AccessByPermission = tabledata Dimension = R;
                    Caption = 'Dimensions';
                    Image = Dimensions;
                    ShortcutKey = 'Shift+Ctrl+D';

                    trigger OnAction()
                    begin
                        Rec.ShowDimensions();
                    end;
                }
                action(Comments)
                {
                    Caption = 'Comments';
                    Image = ViewComments;

                    trigger OnAction()
                    begin
                        Rec.ShowLineComments();
                    end;
                }
                action(ItemChargeAssignment)
                {
                    AccessByPermission = tabledata "Item Charge" = R;
                    Caption = 'Item Charge Assignment';
                    Image = ItemCosts;

                    trigger OnAction()
                    begin
                        Rec.ShowItemChargeAssgnt();
                    end;
                }
                action(DeferralSchedule)
                {
                    Caption = 'Deferral Schedule';
                    Enabled = Rec."Deferral Code" <> '';
                    Image = PaymentPeriod;

                    trigger OnAction()
                    begin
                        PurchHeader.Get(Rec."Document Type", Rec."Document No.");
                        Rec.ShowDeferrals(PurchHeader."Posting Date", PurchHeader."Currency Code")
                    end;
                }
                action(OrderConfirmations)
                {
                    Caption = 'Order Confirmations';
                    Image = Documents;

                    trigger OnAction()
                    begin
                        ShowPurchOrderConfirmations();
                    end;
                }
                action(BeginningText)
                {
                    Caption = 'Beginning Text';
                    Image = BeginningText;

                    trigger OnAction()
                    begin
                        // start kfw06.MS
                        //ShowPurchDocText(0);  // 0: Beginning Text
                        ShowPurchDocText(Enum::KVSKBATextPosition::"Previous Text");
                        // stop Kfw06.MS
                    end;
                }
                action(EndingText)
                {
                    Caption = 'Ending Text';
                    Image = EndingText;

                    trigger OnAction()
                    begin
                        ShowPurchDocText(Enum::KVSKBATextPosition::"After Text");
                    end;
                }
                action(EquipmentCard)
                {
                    Caption = 'Equipment Card';
                    Image = MaintenanceRegistrations;

                    trigger OnAction()
                    var
                        Equipment: Record HISEquipment;
                    begin
                        Equipment.InsertFromPurchOrder(Rec);
                    end;
                }
                group("Price/Dis&count Calculation")
                {
                    Caption = 'Price/Discount Calculation';
                    Image = LineDiscount;
                    action(Price)
                    {
                        Caption = 'Price';
                        Image = Price;

                        trigger OnAction()
                        begin
                            ShowPurchPriceDiscCalc(0);  // 0: LineType::Price
                        end;
                    }
                    action(LineDiscount)
                    {
                        Caption = 'Line Discount';
                        Image = Discount;

                        trigger OnAction()
                        begin
                            ShowPurchPriceDiscCalc(1);
                        end;
                    }
                }
            }
            group("F&unctions")
            {
                Caption = 'Functions';
                Image = "Action";
                action(ExplodeBOMs)
                {
                    AccessByPermission = tabledata "BOM Component" = R;
                    Caption = 'Explode BOM';
                    Image = ExplodeBOM;

                    trigger OnAction()
                    begin
                        ExplodeBOM();
                    end;
                }
                action(InsertExtTexts)
                {
                    AccessByPermission = tabledata "Extended Text Header" = R;
                    Caption = 'Insert Extended Texts';
                    Image = Text;

                    trigger OnAction()
                    begin
                        InsertExtendedText(true);
                    end;
                }
                action(Reserve)
                {
                    Caption = 'Reserve';
                    Ellipsis = true;
                    Image = Reserve;

                    trigger OnAction()
                    begin
                        Rec.Find();
                        Rec.ShowReservation();
                    end;
                }
                action(ActOrderTracking)
                {
                    Caption = 'Order Tracking';
                    Image = OrderTracking;

                    trigger OnAction()
                    begin
                        ShowTracking();
                    end;
                }
                action(HISCreatePurchOrderConfirmations)
                {
                    Caption = 'Create Purch. Order Confirmations';
                    Ellipsis = true;
                    Image = CreateDocument;

                    trigger OnAction()
                    begin
                        CreatePurchOrderConfirmations();
                    end;
                }
            }
            group("O&rder")
            {
                Caption = 'Order';
                Image = "Order";
                group("Dr&op Shipment")
                {
                    Caption = 'Drop Shipment';
                    Image = Delivery;
                    action(SalesOrderAction)
                    {
                        AccessByPermission = tabledata "Sales Shipment Header" = R;
                        Caption = 'Sales Order';
                        Image = Document;

                        trigger OnAction()
                        begin
                            OpenSalesOrderForm();
                        end;
                    }
                }
                group(SpecialOrder)
                {
                    Caption = 'Special Order';
                    Image = SpecialOrder;
                    action(Action50063)
                    {
                        AccessByPermission = tabledata "Sales Shipment Header" = R;
                        Caption = 'Sales Order';
                        Image = Document;

                        trigger OnAction()
                        begin
                            OpenSpecOrderSalesOrderForm();
                        end;
                    }
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        DocNoFilter := Rec.GetFilter("Document No.");
    end;

    trigger OnAfterGetRecord()
    begin
        VendorName := GetVendorName();
    end;

    var
        PurchHeader: Record "Purchase Header";
        PurchaseProc: Codeunit KVSKBAPurchaseLib;
        PurchasePrice: Codeunit KVSKBAPurchasePriceLib;
        PurchAvailabilityMgt: Codeunit "Purch. Availability Mgt.";
        TransferExtendedText: Codeunit "Transfer Extended Text";
        Text001: Label 'You cannot use the Explode BOM function because a prepayment of the purchase order has been invoiced.';
        DocNoFilter: Text;
        VendorName: Text[100];
        JobNoFilter: Text[250];
        VendNoFilter: Text[250];

    internal procedure ApproveCalcInvDisc()
    begin
        Codeunit.Run(Codeunit::"Purch.-Disc. (Yes/No)", Rec);
    end;

    internal procedure NewCalcDUCostLDiscPurchLines(var purchLineVar: Record "Purchase Line")

    var
        TempPriceCalcBufferLoc: Record KVSKBASalesPurchPriceCalcBuf temporary;
        PurchHeaderLoc: Record "Purchase Header";
        OldPurchLineLoc: Record "Purchase Line";
        PurchSetupLoc: Record "Purchases & Payables Setup";
        PurchPriceCalcLibLoc: Codeunit KVSKBAPurchPriceCalcLib;
    begin
        // This function is used in some subpages of table 39. It starts a new calculation of "Direct Unit Cost" and
        // "Line Discount %" of the marked lines of the page (records in variable purchLineVar)
        if purchLineVar.FindSet(true) then begin
            PurchSetupLoc.Get();
            purchLineVar.TestField("Document No.");
            PurchHeaderLoc.Get(purchLineVar."Document Type", purchLineVar."Document No.");
            // TempPriceCalcBufferLoc is used to collect all combinations of "Item No.", "Variant Code" etc.
            // for which direct unit costs and line discounts must be updated
            TempPriceCalcBufferLoc.Reset();
            TempPriceCalcBufferLoc.DeleteAll();

            repeat
                if (purchLineVar.Type <> purchLineVar.Type::" ") and
                   (purchLineVar."No." <> '') and
                   (purchLineVar."Blanket Order No." = '')
                then begin
                    OldPurchLineLoc := purchLineVar;

                    NewCalcDUCostLDiscPurchLine(purchLineVar, OldPurchLineLoc);

                    purchLineVar.Modify(true);

                    if PurchSetupLoc.KVSKBAImmedDirUnitCostUpdate and
                       (purchLineVar.Type = purchLineVar.Type::Item) and
                       (purchLineVar."No." <> '') and
                       (not (purchLineVar."Document Type" in
                             [purchLineVar."Document Type"::"Return Order", purchLineVar."Document Type"::"Credit Memo"]))
                    then
                        // Collect in TempPriceCalcBufferLoc all combinations of "Item No.", "Variant Code" etc.
                        // for which direct unit costs and line discounts must be updated
                        PurchPriceCalcLibLoc.CollectOtherItemsOfPurchDoc(
                            PurchHeaderLoc, purchLineVar, true, // TRUE = Include combination of purchLineVar
                            TempPriceCalcBufferLoc, false); // FALSE = Do not delete all buffer records
                end;
            until purchLineVar.Next() = 0;

            TempPriceCalcBufferLoc.Reset();

            if TempPriceCalcBufferLoc.FindSet() then begin
                repeat
                    // For the combination of "Item No.", "Variant Code" etc., update direct unit cost and
                    // line discount of all document lines

#pragma warning disable AL0432 // OldPriceLogic
                    PurchPriceCalcLibLoc.UpdateItemPurchLinesDirectUnitCost(TempPriceCalcBufferLoc, PurchHeaderLoc);
#pragma warning restore AL0432
                until TempPriceCalcBufferLoc.Next() = 0;

                TempPriceCalcBufferLoc.DeleteAll();
            end;
        end; // IF purchLineVar.FindSet()  THEN
    end;

    internal procedure ShowTracking()
    var
        OrderTracking: Page "Order Tracking";
    begin
        OrderTracking.SetVariantRec(Rec, Rec."No.", Rec."Outstanding Qty. (Base)", Rec."Expected Receipt Date", Rec."Expected Receipt Date");
        OrderTracking.RunModal();
    end;

    internal procedure UpdateForm(SetSaveRecord: Boolean)
    begin
        CurrPage.Update(SetSaveRecord);
    end;

    local procedure CreatePurchOrderConfirmations()
    var
        purchLineLoc: Record "Purchase Line";
    begin
        CurrPage.SetSelectionFilter(purchLineLoc);
        PurchaseProc.CreatePurchOrderConfLines(
          purchLineLoc);
    end;

    local procedure ExplodeBOM()
    begin
        if Rec."Prepmt. Amt. Inv." <> 0 then
            Error(Text001);
        Codeunit.Run(Codeunit::"Purch.-Explode BOM", Rec);
    end;

    // local procedure GetActivity()
    // begin
    //     // START PSA031.stw
    //     GetActivitySingleLine;
    //     CurrPage.Update;
    //     // STOP PSA031.stw
    // end;

    // local procedure GetActivityForMarkedLines()
    // var
    //     PurchLineLoc: Record "Purchase Line";
    // begin
    //     // Start psa14.ms
    //     CurrPage.SetSelectionFilter(PurchLineLoc);
    //     GetActivityMultipleLines(PurchLineLoc);
    //     CurrPage.Update;
    //     // Stop psa14.ms
    // end;

    local procedure GetVendorName(): Text[100]
    var
        irVend: Record Vendor;
    begin
        if irVend.Get(Rec."Buy-from Vendor No.") then
            exit(irVend.Name)
        else
            exit('');
    end;

    local procedure InsertExtendedText(Unconditionally: Boolean)
    begin
        if TransferExtendedText.PurchCheckIfAnyExtText(Rec, Unconditionally) then begin
            CurrPage.SaveRecord();
            TransferExtendedText.InsertPurchExtText(Rec);
        end;
        if TransferExtendedText.MakeUpdate() then
            UpdateForm(true);
    end;

    local procedure NewCalcDUCostLDiscPurchLine(var purchLineVar: Record "Purchase Line"; OldPurchLinePar: Record "Purchase Line")
    var
        purchLineLoc: Record "Purchase Line";
    begin
        // This function starts a new calculation of the fields "Direct Unit Cost" and "Line Discount %" of purchLineVar.
        // Note: The function does not depend if the line is unposted or already posted (like T39."No."-OnValidate).
        // It is used in function NewCalcDUCostLDiscPurchLines (and can also be used on other places).

        purchLineLoc := purchLineVar;

        purchLineLoc.KVSKBAPriceOrigin := purchLineLoc.KVSKBAPriceOrigin::" ";
        purchLineLoc.KVSKBALineDiscountOrigin := purchLineLoc.KVSKBALineDiscountOrigin::" ";

        UpdateDUnitCostByExternCall(purchLineLoc, OldPurchLinePar); // In function, xRec is temporarily set to OldPurchLinePar

        purchLineVar := purchLineLoc;
    end;

    local procedure OpenSalesOrderForm()
    var
        SalesHeader: Record "Sales Header";
        SalesOrderPage: Page "Sales Order";
    begin
        Rec.TestField("Sales Order No.");
        SalesHeader.SetRange("No.", Rec."Sales Order No.");
        SalesOrderPage.SetTableView(SalesHeader);
        SalesOrderPage.Editable := false;
        SalesOrderPage.Run();
    end;

    local procedure OpenSpecOrderSalesOrderForm()
    var
        SalesHeader: Record "Sales Header";
        SalesOrderPage: Page "Sales Order";
    begin
        Rec.TestField("Special Order Sales No.");
        SalesHeader.SetRange("No.", Rec."Special Order Sales No.");
        SalesOrderPage.SetTableView(SalesHeader);
        SalesOrderPage.Editable := false;
        SalesOrderPage.Run();
    end;

    local procedure ShowPurchDocText(positionPar: Enum KVSKBATextPosition)
    begin
        PurchaseProc.ShowPurchDocTextLines(
          Rec."Document Type", Rec."Document No.", Rec."Line No.",
          positionPar)
    end;

    local procedure ShowPurchOrderConfirmations()
    begin
        PurchaseProc.ShowPurchOrderConfLines(
          Rec."Document Type", Rec."Document No.", Rec."Line No.");
    end;

    local procedure ShowPurchPriceDiscCalc(lineTypePar: Option Price,"Line Discount")
    begin
        PurchasePrice.ShowPurchPriceDiscCalcLines(
          Rec,
          lineTypePar);
    end;

    local procedure UpdateDUnitCostByExternCall(PurchaseLine: Record "Purchase Line"; OldPurchLinePar: Record "Purchase Line")
    var
        OriginalRecLoc: Record "Purchase Line";
        OriginalXRecLoc: Record "Purchase Line";
    begin
        // This function updates the fields "Direct Unit Cost" and "Line Discount %" by an external call

        OriginalRecLoc := PurchaseLine;
        OriginalXRecLoc := xRec;
        xRec := OldPurchLinePar;
        PurchaseLine.UpdateDirectUnitCost(PurchaseLine.FieldNo("No."));

        xRec := OriginalXRecLoc;

        PurchaseLine.Description := OriginalRecLoc.Description;
        PurchaseLine."Description 2" := OriginalRecLoc."Description 2";
    end;
}
