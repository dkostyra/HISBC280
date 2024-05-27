page 50087 "HISEquipment Assign Inv"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Equipment Assign';
    DeleteAllowed = true;
    InsertAllowed = false;
    PageType = List;
    SourceTable = HISEquipment;
    SourceTableTemporary = true;

    layout
    {
        area(Content)
        {
            repeater(RepeaterCtrl)
            {
                field("Equipment No."; Rec."Equipment No.") { }
                field(Type; Rec.Type) { }
                field("No."; Rec."No.") { }
                field(Description; Rec.Description) { }
                field(Quantity; Rec.ID)
                {
                    Caption = 'Quantity';

                    trigger OnValidate()
                    begin
                        if GetRemainingQty(Rec."Posted Purchase Invoice No.", Rec."Posted Purch. Invoice Line No.", Rec.ID) < 0 then
                            Rec.ID := xRec.ID;
                    end;
                }
                field("Main Item"; Rec."Internal Test")
                {
                    Caption = 'Main Item';

                    trigger OnValidate()
                    begin
                        if Rec."Internal Test" then begin
                            Rec.ID := 1;
                            Rec.SetFilter("Equipment No.", '<>%1', Rec."Equipment No.");
                            Rec.ModifyAll("Internal Test", false);
                            Rec.ModifyAll("Category Code", Rec."Category Code");
                            Rec.SetRange("Equipment No.");
                        end;
                    end;
                }
                field("Category Code"; Rec."Category Code")
                {
                    trigger OnValidate()
                    begin
                        if Rec."Internal Test" then begin
                            Rec.SetFilter("Equipment No.", '<>%1', Rec."Equipment No.");
                            Rec.ModifyAll("Category Code", Rec."Category Code");
                            Rec.SetRange("Equipment No.");
                        end;
                    end;
                }
                field("Item Category Code"; Rec."Item Category Code") { }
                field("Product Group Code"; Rec."Product Group Code") { }
                field("Belongs to Equipment No."; Rec."Belongs to Equipment No.")
                {
                    DrillDownPageId = "HISEquipment List";
                    LookupPageId = "HISEquipment List";

                    trigger OnValidate()
                    begin
                        if Rec."Belongs to Equipment No." <> '' then
                            Rec."Internal Test" := false;
                    end;
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        if InvoiceNumber = '' then
            Error('Keine Rechnungsnummer!');
        CreateTmpEquipment(InvoiceNumber);
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    var
        PurchInvLine: Record "Purch. Inv. Line";
    begin

        if CloseAction = Action::LookupOK then begin
            MainEquipmentExists := false;
            Rec.SetRange("Internal Test", true);
            if Rec.FindFirst() then begin
                PurchInvLine.Get(Rec."Posted Purchase Invoice No.", Rec."Posted Purch. Invoice Line No.");
                InsertFromTempRecords(PurchInvLine);
                MainEquipmentNumber := LastEquipmentNumber;
                MainEquipmentExists := true;
            end;
            Rec.SetRange("Internal Test", false);
            if Rec.FindSet() then
                repeat
                    PurchInvLine.Get(Rec."Posted Purchase Invoice No.", Rec."Posted Purch. Invoice Line No.");
                    InsertFromTempRecords(PurchInvLine);
                until Rec.Next() = 0;
            Message(MsgEquipmentCreatedLabel, NoCreated);
        end;
    end;

    var
        MainEquipmentExists: Boolean;
        InvoiceNumber: Code[20];
        LastEquipmentNumber: Code[20];
        MainEquipmentNumber: Code[20];
        NoCreated: Integer;
        ErrEquipmentQuantityLabel: Label 'You cannot create more than %1 Equipment Cards for %2.';
        MsgEquipmentCreatedLabel: Label '%1 Equipment Cards created.';

    internal procedure InsertFromTempRecords(pPurchInvLine: Record "Purch. Inv. Line")
    var
        Equipment: Record HISEquipment;
        i: Integer;
        NoOfRemaining: Integer;
    begin
        Equipment.SetRange("Posted Purchase Invoice No.", pPurchInvLine."Document No.");
        Equipment.SetRange("Posted Purch. Invoice Line No.", pPurchInvLine."Line No.");
        NoOfRemaining := GetRemainingQty(pPurchInvLine."Document No.", pPurchInvLine."Line No.", Round(pPurchInvLine."Quantity (Base)", 1));
        if Rec.ID > NoOfRemaining then
            Error(ErrEquipmentQuantityLabel, NoOfRemaining, pPurchInvLine."No.");

        if Rec.ID > 0 then begin
            Equipment.LockTable(true);
            if pPurchInvLine.Type in [pPurchInvLine.Type::"Fixed Asset", pPurchInvLine.Type::Resource] then
                NoOfRemaining := 1;
            for i := 1 to Rec.ID do begin
                Equipment.Reset();
                Clear(Equipment);
                Equipment.Init();
                case pPurchInvLine.Type of
                    pPurchInvLine.Type::"Fixed Asset":
                        begin
                            Equipment.Type := Equipment.Type::Equipment;
                            Equipment.Validate("No.", pPurchInvLine."No.");
                        end;
                    pPurchInvLine.Type::Resource:
                        begin
                            Equipment.Type := Equipment.Type::Resource;
                            Equipment.Validate("No.", pPurchInvLine."No.");
                        end;
                    pPurchInvLine.Type::Item:
                        begin
                            Equipment.Type := Equipment.Type::Equipment;
                            Equipment."Item No." := pPurchInvLine."No.";
                        end;
                    else
                        Equipment.Type := Equipment.Type::Equipment;
                end;  //CASE

                Equipment.Description := pPurchInvLine.Description;
                Equipment.Validate("Posted Purchase Invoice No.", pPurchInvLine."Document No.");
                Equipment.Validate("Posted Purch. Invoice Line No.", pPurchInvLine."Line No.");
                Equipment."Category Code" := Rec."Category Code";
                Equipment."Item Category Code" := Rec."Item Category Code";
                Equipment."Product Group Code" := Rec."Product Group Code";
                if (MainEquipmentExists) and (Rec."Belongs to Equipment No." = '') then
                    Equipment."Belongs to Equipment No." := MainEquipmentNumber
                else
                    Equipment."Belongs to Equipment No." := Rec."Belongs to Equipment No.";
                Equipment.Status_old := Equipment.Status_old::new;
                Equipment.Insert(true);
                LastEquipmentNumber := Equipment."Equipment No.";
                NoCreated += 1;
            end;
        end;
    end;

    internal procedure SetOrderNo(pInvNo: Code[20])
    begin
        InvoiceNumber := pInvNo;
    end;

    local procedure CreateTmpEquipment(pInvNo: Code[20])
    var
        PurchInvLine: Record "Purch. Inv. Line";
        NoStr: Code[20];
    begin
        Rec.DeleteAll();
        NoStr := '1';
        PurchInvLine.SetRange("Document No.", pInvNo);
        PurchInvLine.SetFilter(Type, '%1|%2|%3|%4', PurchInvLine.Type::Item, PurchInvLine.Type::"Fixed Asset", PurchInvLine.Type::Resource, PurchInvLine.Type::"G/L Account");
        if PurchInvLine.FindSet() then
            repeat
                Rec.Init();
                Rec."Equipment No." := NoStr;
                NoStr := IncStr(NoStr);
                case PurchInvLine.Type of
                    PurchInvLine.Type::"Fixed Asset":
                        begin
                            Rec.Type := Rec.Type::Equipment;
                            Rec."No." := PurchInvLine."No.";
                        end;
                    PurchInvLine.Type::Resource:
                        begin
                            Rec.Type := Rec.Type::Resource;
                            Rec."No." := PurchInvLine."No.";
                        end;
                    else begin
                        Rec.Type := Rec.Type::Equipment;
                        Rec."No." := PurchInvLine."No.";
                    end;
                end;  //CASE

                Rec.Description := PurchInvLine.Description;
                Rec.Validate("Posted Purchase Invoice No.", PurchInvLine."Document No.");
                Rec.Validate("Posted Purch. Invoice Line No.", PurchInvLine."Line No.");
                Rec.Status_old := Rec.Status_old::new;
                Rec.ID := GetRemainingQty(PurchInvLine."Document No.", PurchInvLine."Line No.", Round(PurchInvLine."Quantity (Base)", 1));
                Rec.Insert();
                Commit();
            until PurchInvLine.Next() = 0;
    end;

    local procedure GetRemainingQty(pInvNo: Code[20]; pInvLineNo: Integer; pQuantity: Integer): Integer
    var
        irEq: Record HISEquipment;
    begin
        irEq.SetRange("Posted Purchase Invoice No.", pInvNo);
        irEq.SetRange("Posted Purch. Invoice Line No.", pInvLineNo);
        exit(pQuantity - irEq.Count);
    end;
}
