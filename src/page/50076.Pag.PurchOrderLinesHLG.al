#pragma implicitwith disable
page 50076 "HISPurch. Order Lines HLG"
{
    Caption = 'Purch. Order Lines';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = List;
    SourceTable = "Purchase Line";
    SourceTableView = SORTING("Document Type", "Document No.", "Line No.")
                      WHERE("Document Type" = CONST(Order));

    layout
    {
        area(content)
        {
            group(Control50058)
            {
                ShowCaption = false;
                field(DocNoFilter; DocNoFilter)
                {
                    Caption = 'Document No. Filter';
                    Lookup = true;
                    TableRelation = "Purchase Header"."No." WHERE("Document Type" = CONST(Order));

                    trigger OnValidate()
                    begin
                        if DocNoFilter = '' then
                            Rec.SetRange("Document No.")
                        else
                            Rec.SetRange("Document No.", DocNoFilter);
                        CurrPage.Update;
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
                        CurrPage.Update;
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
                        CurrPage.Update;
                    end;
                }
            }
            repeater(Group)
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
                FIELD("HISGuarantee Statement No."; Rec."HISGuarantee Statement No.") { }
                FIELD("HISGuarantee Statement Status"; Rec."HISGuarantee Statement Status")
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
        area(factboxes)
        {
            part(Control50057; "Purchase Order Subform")
            {
                SubPageLink = "Document Type" = FIELD("Document Type"),
                              "Document No." = FIELD("Document No.");
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(Standardsortierung)
            {
                Caption = 'Standard Sorting';
                Image = Worksheet;
                ShortCutKey = 'Ctrl+S';
                ToolTip = 'Stellt die ursprüngliche Standardsortierung der Daten wieder her.';

                trigger OnAction()
                begin
                    Rec.SetCurrentKey("Document Type", "Document No.", "Line No.");
                    CurrPage.Update;
                end;
            }
            group("&Line")
            {
                Caption = '&Line';
                Image = Line;
                group("Item Availability by")
                {
                    Caption = 'Item Availability by';
                    Image = ItemAvailability;
                    action("Event")
                    {
                        Caption = 'Event';
                        Image = "Event";

                        trigger OnAction()
                        begin
                            ItemAvailFormsMgt.ShowItemAvailFromPurchLine(Rec, ItemAvailFormsMgt.ByEvent)
                        end;
                    }
                    action(Period)
                    {
                        Caption = 'Period';
                        Image = Period;

                        trigger OnAction()
                        begin
                            ItemAvailFormsMgt.ShowItemAvailFromPurchLine(Rec, ItemAvailFormsMgt.ByPeriod)
                        end;
                    }
                    action("Variant")
                    {
                        Caption = 'Variant';
                        Image = ItemVariant;

                        trigger OnAction()
                        begin
                            ItemAvailFormsMgt.ShowItemAvailFromPurchLine(Rec, ItemAvailFormsMgt.ByVariant)
                        end;
                    }
                    action(Location)
                    {
                        AccessByPermission = TableData Location = R;
                        Caption = 'Location';
                        Image = Warehouse;

                        trigger OnAction()
                        begin
                            ItemAvailFormsMgt.ShowItemAvailFromPurchLine(Rec, ItemAvailFormsMgt.ByLocation)
                        end;
                    }
                    action("BOM Level")
                    {
                        Caption = 'BOM Level';
                        Image = BOMLevel;

                        trigger OnAction()
                        begin
                            ItemAvailFormsMgt.ShowItemAvailFromPurchLine(Rec, ItemAvailFormsMgt.ByBOM)
                        end;
                    }
                }
                action("Reservation Entries")
                {
                    AccessByPermission = TableData Item = R;
                    Caption = 'Reservation Entries';
                    Image = ReservationLedger;

                    trigger OnAction()
                    begin
                        Rec.ShowReservationEntries(true);
                    end;
                }
                action("Item Tracking Lines")
                {
                    Caption = 'Item &Tracking Lines';
                    Image = ItemTrackingLines;
                    ShortCutKey = 'Shift+Ctrl+I';

                    trigger OnAction()
                    begin
                        Rec.OpenItemTrackingLines;
                    end;
                }
                action(Dimensions)
                {
                    AccessByPermission = TableData Dimension = R;
                    Caption = 'Dimensions';
                    Image = Dimensions;
                    ShortCutKey = 'Shift+Ctrl+D';

                    trigger OnAction()
                    begin
                        Rec.ShowDimensions;
                    end;
                }
                action("Co&mments")
                {
                    Caption = 'Co&mments';
                    Image = ViewComments;

                    trigger OnAction()
                    begin
                        Rec.ShowLineComments;
                    end;
                }
                action(ItemChargeAssignment)
                {
                    AccessByPermission = TableData "Item Charge" = R;
                    Caption = 'Item Charge &Assignment';
                    Image = ItemCosts;

                    trigger OnAction()
                    begin
                        Rec.ShowItemChargeAssgnt;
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
                // action("Navigate Doc. Proc. ID")
                // {
                //     Caption = 'Navigate Doc. Proc. ID';
                //     Image = Navigate;

                //     trigger OnAction()
                //     begin
                //         NavigateDocProcID;
                //     end;
                // }
                // action("S&ubcontracting Tracking")
                // {
                //     Caption = 'S&ubcontracting Tracking';
                //     Image = SubcontractingWorksheet;
                //     Visible = false;

                //     trigger OnAction()
                //     begin
                //         // start kfw03.usc
                //         ShowSubcontrTracking;
                //         // stop kfw03.usc
                //     end;
                // }
                action("Order C&onfirmations")
                {
                    Caption = 'Order C&onfirmations';
                    Image = Documents;

                    trigger OnAction()
                    begin
                        // start KFW14.MS
                        ShowPurchOrderConfirmations;
                        // stop KFW14.MS
                    end;
                }
                action("&Beginning Text")
                {
                    Caption = '&Beginning Text';
                    Image = BeginningText;

                    trigger OnAction()
                    begin
                        // start kfw06.MS
                        ShowPurchDocText(0);  // 0: Beginning Text
                        // stop Kfw06.MS
                    end;
                }
                action("&Ending Text")
                {
                    Caption = '&Ending Text';
                    Image = EndingText;

                    trigger OnAction()
                    begin
                        // start kfw06.MS
                        ShowPurchDocText(1);  // 1: Ending Text
                        // stop Kfw06.MS
                    end;
                }
                action("Equipment Card")
                {
                    Caption = 'Equipment Card';
                    Image = MaintenanceRegistrations;

                    trigger OnAction()
                    var
                        rEq: Record HISEquipment;
                        fEq: Page "HISEquipment Card";
                        txtConfEqNew: Label 'Do you want to create a new Equipment Card for %1 %2?';
                        i: Integer;
                    begin
                        // HIS215.DAKO++
                        rEq.InsertFromPurchOrder(Rec);
                        // HIS215.DAKO--
                    end;
                }
                group("Price/Dis&count Calculation")
                {
                    Caption = 'Price/Dis&count Calculation';
                    Image = LineDiscount;
                    action("&Price")
                    {
                        Caption = '&Price';
                        Image = Price;

                        trigger OnAction()
                        begin
                            // start kfw10.MS
                            ShowPurchPriceDiscCalc(0);  // 0: LineType::Price
                            // stop kfw10.MS
                        end;
                    }
                    action("&Line Discount")
                    {
                        Caption = '&Line Discount';
                        Image = Discount;

                        trigger OnAction()
                        begin
                            // start kfw10.MS
                            ShowPurchPriceDiscCalc(1);  // 1: LineType::Line Discount
                            // stop kfw10.MS
                        end;
                    }
                }
                // action("Purch. Inv. Ledger Entries")
                // {
                //     Caption = 'Purch. Inv. Ledger Entries';
                //     Image = Entry;

                //     trigger OnAction()
                //     begin
                //         ShowPurchInvLederEntries;
                //     end;
                // }
                // action("Purchase Line Job Split")
                // {
                //     Caption = 'Purchase Line Job Split';
                //     Image = Splitlines;

                //     trigger OnAction()
                //     begin
                //         // Start psa22.ms
                //         ShowPurchLineJobSplit;
                //         // Stop psa22.ms
                //     end;
                // }
            }
            group("F&unctions")
            {
                Caption = 'F&unctions';
                Image = "Action";
                // action("&Update Direct Unit Costs and Line Discounts")
                // {
                //     Caption = '&Update Direct Unit Costs and Line Discounts';
                //     Image = RefreshDiscount;

                //     trigger OnAction()
                //     begin
                //         // start TKFW15.MS
                //         NewCalcDUnitCostLineDisc();
                //         // stop TKFW15.MS
                //     end;
                // }
                action("E&xplode BOM")
                {
                    AccessByPermission = TableData "BOM Component" = R;
                    Caption = 'E&xplode BOM';
                    Image = ExplodeBOM;

                    trigger OnAction()
                    begin
                        ExplodeBOM;
                    end;
                }
                action("Insert Ext. Texts")
                {
                    AccessByPermission = TableData "Extended Text Header" = R;
                    Caption = 'Insert &Ext. Texts';
                    Image = Text;

                    trigger OnAction()
                    begin
                        InsertExtendedText(true);
                    end;
                }
                action(Reserve)
                {
                    Caption = '&Reserve';
                    Ellipsis = true;
                    Image = Reserve;

                    trigger OnAction()
                    begin
                        Rec.Find;
                        Rec.ShowReservation;
                    end;
                }
                action(OrderTracking)
                {
                    Caption = 'Order &Tracking';
                    Image = OrderTracking;

                    trigger OnAction()
                    begin
                        ShowTracking;
                    end;
                }
                action("Create Purch. Order C&onfirmations")
                {
                    Caption = 'Create Purch. Order C&onfirmations';
                    Ellipsis = true;
                    Image = CreateDocument;

                    trigger OnAction()
                    begin
                        // start KFW14.MS
                        CreatePurchOrderConfirmations;
                        // stop KFW14.MS
                    end;
                }
                // group("Get &Work Package")
                // {
                //     Caption = 'Get &Work Package';
                //     Image = TransferToLines;
                //     action("For &current Line")
                //     {
                //         Caption = 'For &current Line';
                //         Ellipsis = true;
                //         Image = TransferToLines;

                //         trigger OnAction()
                //         begin
                //             GetActivity;
                //         end;
                //     }
                //     action("For &marked Lines")
                //     {
                //         Caption = 'For &marked Lines';
                //         Ellipsis = true;
                //         Image = TransferToLines;

                //         trigger OnAction()
                //         begin
                //             GetActivityForMarkedLines;
                //         end;
                //     }
                // }
            }
            group("O&rder")
            {
                Caption = 'O&rder';
                Image = "Order";
                group("Dr&op Shipment")
                {
                    Caption = 'Dr&op Shipment';
                    Image = Delivery;
                    action("Sales &Order")
                    {
                        AccessByPermission = TableData "Sales Shipment Header" = R;
                        Caption = 'Sales &Order';
                        Image = Document;

                        trigger OnAction()
                        begin
                            OpenSalesOrderForm;
                        end;
                    }
                }
                group("Speci&al Order")
                {
                    Caption = 'Speci&al Order';
                    Image = SpecialOrder;
                    action(Action50063)
                    {
                        AccessByPermission = TableData "Sales Shipment Header" = R;
                        Caption = 'Sales &Order';
                        Image = Document;

                        trigger OnAction()
                        begin
                            OpenSpecOrderSalesOrderForm;
                        end;
                    }
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        VendorName := GetVendorName;
    end;

    trigger OnOpenPage()
    begin
        DocNoFilter := Rec.GetFilter("Document No.");


    end;

    var
        DocNoFilter: Text[250];
        JobNoFilter: Text[250];
        VendNoFilter: Text[250];
        TotalPurchaseHeader: Record "Purchase Header";
        TotalPurchaseLine: Record "Purchase Line";
        PurchHeader: Record "Purchase Header";
        TransferExtendedText: Codeunit "Transfer Extended Text";
        ItemAvailFormsMgt: Codeunit "Item Availability Forms Mgt";
        PurchPriceCalcMgt: Codeunit "Purch. Price Calc. Mgt.";
        PurchCalcDiscByType: Codeunit "Purch - Calc Disc. By Type";
        DocumentTotals: Codeunit "Document Totals";
        ShortcutDimCode: array[8] of Code[20];
        UpdateAllowedVar: Boolean;
        VATAmount: Decimal;
        InvDiscAmountEditable: Boolean;
        TotalAmountStyle: Text;
        RefreshMessageEnabled: Boolean;
        RefreshMessageText: Text;
        TypeChosen: Boolean;
        _KFW_: Boolean;
        PurchaseProc: Codeunit KVSKBAPurchaseLib;
        PurchasePrice: Codeunit "KVSKBAPurchasePriceLib";
        SpecialNoteText: Text[50];

        SpecialNoteBtnVisible: Boolean;

        DescriptionIndent: Integer;
        _PSA_: Boolean;
        Job: Record Job;

        PrintBold: Boolean;
        Text000: Label 'Unable to run this function while in View mode.';
        Text001: Label 'You cannot use the Explode BOM function because a prepayment of the purchase order has been invoiced.';
        UpdateInvDiscountQst: Label 'One or more lines have been invoiced. The discount distributed to invoiced lines will not be taken into account.\\Do you want to update the invoice discount?';
        VendorName: Text[100];

    internal procedure ApproveCalcInvDisc()
    begin
        CODEUNIT.Run(CODEUNIT::"Purch.-Disc. (Yes/No)", Rec);
    end;

    local procedure CalcInvDisc()
    begin
        CODEUNIT.Run(CODEUNIT::"Purch.-Calc.Discount", Rec);
    end;

    local procedure ExplodeBOM()
    begin
        if Rec."Prepmt. Amt. Inv." <> 0 then
            Error(Text001);
        CODEUNIT.Run(CODEUNIT::"Purch.-Explode BOM", Rec);
    end;

    local procedure OpenSalesOrderForm()
    var
        SalesHeader: Record "Sales Header";
        SalesOrder: Page "Sales Order";
    begin
        Rec.TestField("Sales Order No.");
        SalesHeader.SetRange("No.", Rec."Sales Order No.");
        SalesOrder.SetTableView(SalesHeader);
        SalesOrder.Editable := false;
        SalesOrder.Run;
    end;

    local procedure InsertExtendedText(Unconditionally: Boolean)
    begin
        if TransferExtendedText.PurchCheckIfAnyExtText(Rec, Unconditionally) then begin
            CurrPage.SaveRecord;
            TransferExtendedText.InsertPurchExtText(Rec);
        end;
        if TransferExtendedText.MakeUpdate then
            UpdateForm(true);
    end;

    internal procedure ShowTracking()
    var
        TrackingForm: Page "Order Tracking";
    begin
        TrackingForm.SetPurchLine(Rec);
        TrackingForm.RunModal;
    end;

    local procedure OpenSpecOrderSalesOrderForm()
    var
        SalesHeader: Record "Sales Header";
        SalesOrder: Page "Sales Order";
    begin
        Rec.TestField("Special Order Sales No.");
        SalesHeader.SetRange("No.", Rec."Special Order Sales No.");
        SalesOrder.SetTableView(SalesHeader);
        SalesOrder.Editable := false;
        SalesOrder.Run;
    end;

    internal procedure UpdateForm(SetSaveRecord: Boolean)
    begin
        CurrPage.Update(SetSaveRecord);
    end;

    internal procedure SetUpdateAllowed(UpdateAllowed: Boolean)
    begin
        UpdateAllowedVar := UpdateAllowed;
    end;

    local procedure UpdateAllowed(): Boolean
    begin
        if UpdateAllowedVar = false then begin
            Message(Text000);
            exit(false);
        end;
        exit(true);
    end;

    local procedure ShowPrices()
    begin
        PurchHeader.Get(Rec."Document Type", Rec."Document No.");
        Clear(PurchPriceCalcMgt);
        PurchPriceCalcMgt.GetPurchLinePrice(PurchHeader, Rec);
    end;

    local procedure ShowLineDisc()
    begin
        PurchHeader.Get(Rec."Document Type", Rec."Document No.");
        Clear(PurchPriceCalcMgt);
        PurchPriceCalcMgt.GetPurchLineLineDisc(PurchHeader, Rec);
    end;

    local procedure NoOnAfterValidate()
    begin
        InsertExtendedText(false);
        if (Rec.Type = Rec.Type::"Charge (Item)") and (Rec."No." <> xRec."No.") and
           (xRec."No." <> '')
        then
            CurrPage.SaveRecord;
    end;

    local procedure CrossReferenceNoOnAfterValidat()
    begin
        InsertExtendedText(false);
    end;

    local procedure RedistributeTotalsOnAfterValidate()
    begin
        CurrPage.SaveRecord;

        PurchHeader.Get(Rec."Document Type", Rec."Document No.");
        if DocumentTotals.PurchaseCheckNumberOfLinesLimit(PurchHeader) then
            DocumentTotals.PurchaseRedistributeInvoiceDiscountAmounts(Rec, VATAmount, TotalPurchaseLine);
        CurrPage.Update;
    end;

    local procedure ValidateSaveShortcutDimCode(FieldNumber: Integer; var ShortcutDimCode: Code[20])
    begin
        Rec.ValidateShortcutDimCode(FieldNumber, ShortcutDimCode);
        CurrPage.SaveRecord;
    end;

    internal procedure _KFWF_()
    begin
    end;

    // local procedure ShowSubcontrTracking()
    // var
    //     FormSubcontrTrackingLoc: Page "Subcontracting Tracking";
    // begin
    //     // start kfw02.usc, kfw08.MS
    //     // displaying part providing tracking lines

    //     Clear(FormSubcontrTrackingLoc);
    //     FormSubcontrTrackingLoc.SetPurchLine(Rec);
    //     FormSubcontrTrackingLoc.RunModal;
    //     // stop kfw02.usc, kfw08.MS
    // end;

    local procedure ShowPurchDocText(positionPar: Option Beginning,Ending)
    begin
        // Start kfw05.MS
        PurchaseProc.ShowPurchDocTextLines(
          Rec."Document Type", Rec."Document No.", Rec."Line No.",
          positionPar)
        // Stop kfw05.MS
    end;

    local procedure ShowPurchPriceDiscCalc(lineTypePar: Option Price,"Line Discount")
    begin
        // start kfw09.MS
        PurchasePrice.ShowPurchPriceDiscCalcLines(
          Rec,
          lineTypePar);
        // stop kfw09.MS
    end;

    local procedure CreatePurchOrderConfirmations()
    var
        purchLineLoc: Record "Purchase Line";
    begin
        // start KFW13.MS
        CurrPage.SetSelectionFilter(purchLineLoc);
        PurchaseProc.CreatePurchOrderConfLines(
          purchLineLoc);
    end;

    local procedure ShowPurchOrderConfirmations()
    begin
        // stop KFW13.MS
        PurchaseProc.ShowPurchOrderConfLines(
          Rec."Document Type", Rec."Document No.", Rec."Line No.");
        // start KFW13.MS
    end;

    // local procedure NewCalcDUnitCostLineDisc()
    // var
    //     purchLineLoc: Record "Purchase Line";
    //     purchPriceLibLoc: Codeunit KVSKBAPurchasePriceLib;
    //     C_PSA001Loc: Label 'Do you want to update the Unit Price and Line Discount of marked lines?';
    // begin
    //     // start TKFW15.MS
    //     if not Confirm(C_PSA001Loc, false) then
    //         exit;

    //     CurrPage.SetSelectionFilter(purchLineLoc);
    //     purchPriceLibLoc.NewCalcDUCostLDiscPurchLines(purchLineLoc);

    //     CurrPage.Update;
    //     // stop TKFW15.MS
    // end;

    local procedure PreviousTextOnPush()
    begin
        // start kfw12.sm
        ShowPurchDocText(0);
        CurrPage.Update;
        // stop kfw12.sm
    end;

    local procedure AfterTextOnPush()
    begin
        // start kfw12.sm
        ShowPurchDocText(1);
        CurrPage.Update;
        // stop kfw12.sm
    end;

    // local procedure DescriptionOnFormat()
    // begin
    //     // Start kfw04.MS
    //     if Indentation > 0 then begin
    //         DescriptionIndent := Indentation - 1;
    //     end;
    //     // Stop kfw04.MS
    // end;

    internal procedure _PSAF_()
    begin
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
}

#pragma implicitwith restore

