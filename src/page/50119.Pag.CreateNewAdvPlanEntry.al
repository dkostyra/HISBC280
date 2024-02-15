#pragma implicitwith disable
page 50119 HISCreateNewAdvPlanEntry
{
    /*
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 000 2023-10-06  stw  HOER99-1763  Created

    Caption = 'Create new Advance Planning Entry';
    PageType = StandardDialog;
    SourceTable = "KVSADVAdvance Planning Entry";
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            group(OrderGroup)
            {
                Caption = 'Order';
                field(OrderNo; OrderNo)
                {
                    Caption = 'Order No.';
                    Editable = Not OrderNoIsFixed;
                    ShowMandatory = Not OrderNoIsFixed;
                    TableRelation = "Purchase Header"."No." WHERE("Document Type" = CONST(Order),
                                                                   "Pay-to Vendor No." = FIELD("Source Account No."));

                    trigger OnValidate()
                    begin
                        if Rec."Percent of Amount" <> 0 then
                            Rec.Validate("Percent of Amount")
                        else
                            Rec.Validate("Adv.Amount");

                        Rec.Validate("Date of Invoice");
                    end;
                }
                field(OrderBaseAmount; OrderBaseAmount)
                {
                    BlankZero = true;
                    Caption = 'Order Amount';
                    Editable = false;
                }
            }
            group(DataForAdvancePlanningEntry)
            {
                Caption = 'Data for new Advance Planning Entry';
                Editable = OrderNo <> '';
                field("Date of Invoice"; Rec."Date of Invoice")
                {
                    ShowMandatory = true;
                }
                field("Percent of Amount"; Rec."Percent of Amount")
                {
                    ShowMandatory = true;
                }
                field("Adv. Amount"; Rec."Adv.Amount")
                {
                    ShowMandatory = true;
                }
                field(Description; Rec.Description) { }
                field("Description 2"; Rec."Description 2") { }
                field("Job No."; Rec."Job No.") { }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    var
        PurchPayablesSetup: Record "Purchases & Payables Setup";
        NewEntryRequiredNotification: Notification;
    begin
        PurchPayablesSetup.Get;

        if ShowNewEntryRequiredMessage then begin
            NewEntryRequiredNotification.Id := '0904B17B-B837-4F4A-B984-F2EB21B7B802';
            NewEntryRequiredNotification.Message := NewEntryRequiredLbl;
            NewEntryRequiredNotification.Send;
        end;
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        if CloseAction in [ACTION::LookupOK, ACTION::OK, ACTION::Yes] then begin
            if OrderNo = '' then
                Error(OrderNoMissingErr);
            Rec.TestField("Date of Invoice");
            Rec.TestField("Adv.Amount");
        end;

        exit(true);
    end;

    var
        OrderNoMissingErr: Label 'Please assign an Order No.';
        NewEntryRequiredLbl: Label 'No open Advance Planning Entry could been found. To continue you have to create a new advance planning entry using this page.';
        OrderNo: Code[20];
        ShowNewEntryRequiredMessage: Boolean;
        OrderNoIsFixed: Boolean;
        OrderBaseAmount: Decimal;

    internal procedure SetParameter(NewVendorNo: Code[20]; NewOrderNo: Code[20]; NewInvoiceDate: Date; NewAmount: Decimal; NewDescription: Text[100]; NewShowNewEntryRequiredMessage: Boolean)
    var
        PurchaseHeader: Record "Purchase Header";
    begin
        Rec.Init;
        Rec."Source Type" := Rec."Source Type"::Purchase;
        Rec."Source Account No." := NewVendorNo;

        if NewOrderNo <> '' then
            if PurchaseHeader.Get(PurchaseHeader."Document Type"::Order, NewOrderNo) then begin
                OrderNo := NewOrderNo;
                OrderNoIsFixed := true;
            end;

        Rec.Insert(false);

        if NewInvoiceDate <> 0D then
            Rec.Validate("Date of Invoice", NewInvoiceDate);

        if NewAmount <> 0 then
            Rec."Adv.Amount" := NewAmount;

        if NewDescription <> '' then
            Rec.Validate(Description, NewDescription);

        Rec.Modify(false);

        ShowNewEntryRequiredMessage := NewShowNewEntryRequiredMessage;
    end;
    */
}

#pragma implicitwith restore

