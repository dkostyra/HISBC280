page 50079 "HISEquipment Assign"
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
                        if GetRemainingQty(Rec."Order No.", Rec."Order Line No.", Rec.ID) < 0 then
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
        GetSourceRecords();
        CreateTmpEquipment();
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    var
        PurchaseLine: Record "Purchase Line";
    begin

        if CloseAction = Action::LookupOK then begin
            MainEquipmentExists := false;
            Rec.SetRange("Internal Test", true);
            if Rec.FindFirst() then begin
                PurchaseLine.Get(PurchaseLine."Document Type"::Order, Rec."Order No.", Rec."Order Line No.");
                InsertFromTempRecords();
                MainEquipmentNumber := LastEquipmentNumber;
                MainEquipmentExists := true;
            end;
            Rec.SetRange("Internal Test", false);
            if Rec.FindSet() then
                repeat
                    PurchaseLine.Get(PurchaseLine."Document Type"::Order, Rec."Order No.", Rec."Order Line No.");
                    InsertFromTempRecords();
                until Rec.Next() = 0;
            Message(MsgEquipmentCreatedLabel, NoCreated);
        end;
    end;

    var
        GlobalPurchInvHeader: Record "Purch. Inv. Header";
        GlobalPurchInvLine: Record "Purch. Inv. Line";
        GlobalPurchaseHeader: Record "Purchase Header";
        GlobalPurchaseLine: Record "Purchase Line";
        MainEquipmentExists: Boolean;
        DocumentNumber: Code[20];
        LastEquipmentNumber: Code[20];
        MainEquipmentNumber: Code[20];
        NoCreated: Integer;
        ErrNoLinesForEquipmentFoundLabel: Label 'No Lines found for Equipment Creation';
        ErrQuantityEnterLabel: Label 'You cannot create more than %1 Equipment Cards for %2.';
        MsgEquipmentCreatedLabel: Label '%1 Equipment Cards created.';
        DocumentType: Option "Order",Invoice,"Posted Invoice";

    internal procedure InsertFromTempRecords()
    var
        CDCPurchaseLineRelation: Record "CDC Purchase Line Relationship";
        Equipment: Record HISEquipment;
        i: Integer;
        NoOfRemaining: Integer;
        ErrNoPurchLineExistsLabel: Label 'To create a relation to Equipment from a Purchase Invoice, you need to connect your Invoice Line with a Order Line (Function "Get order Lines DC"), ';
    begin
        if DocumentType = DocumentType::Order then begin
            GlobalPurchaseLine.Get(GlobalPurchaseLine."Document Type"::Order, Rec."Order No.", Rec."Order Line No.");
            Equipment.SetRange("Order No.", GlobalPurchaseLine."Document No.");
            Equipment.SetRange("Order Line No.", GlobalPurchaseLine."Line No.");
            NoOfRemaining := GetRemainingQty(GlobalPurchaseLine."Document No.", GlobalPurchaseLine."Line No.", Round(GlobalPurchaseLine."Quantity (Base)", 1));
        end;
        if DocumentType = DocumentType::Invoice then begin
            GlobalPurchaseLine.Get(GlobalPurchaseLine."Document Type"::Invoice, Rec."Posted Purchase Invoice No.", Rec."Posted Purch. Invoice Line No.");
            // Check Purch.-Line Relation
            CDCPurchaseLineRelation.SetRange("Document Type", GlobalPurchaseLine."Document Type");
            CDCPurchaseLineRelation.SetRange("Document No.", GlobalPurchaseLine."Document No.");
            CDCPurchaseLineRelation.SetRange("Document Line No.", GlobalPurchaseLine."Line No.");
            CDCPurchaseLineRelation.SetRange("Related Document Type", CDCPurchaseLineRelation."Related Document Type"::Order);
            if not CDCPurchaseLineRelation.FindLast() then
                Error(ErrNoPurchLineExistsLabel);

            Equipment.SetRange("Order No.", GlobalPurchaseLine."Order No.");
            Equipment.SetRange("Order Line No.", GlobalPurchaseLine."Order Line No.");
            NoOfRemaining := GetRemainingQty(GlobalPurchaseLine."Order No.", GlobalPurchaseLine."Order Line No.", Round(GlobalPurchaseLine."Quantity (Base)", 1));
        end;
        if DocumentType = DocumentType::"Posted Invoice" then begin
            GlobalPurchInvLine.Get(Rec."Posted Purchase Invoice No.", Rec."Posted Purch. Invoice Line No.");
            Equipment.SetRange("Order No.", GlobalPurchInvLine."Order No.");
            Equipment.SetRange("Order Line No.", GlobalPurchInvLine."Order Line No.");
            NoOfRemaining := GetRemainingQty(GlobalPurchInvLine."Order No.", GlobalPurchInvLine."Order Line No.", Round(GlobalPurchInvLine."Quantity (Base)", 1));
        end;

        if Rec.ID > NoOfRemaining then
            if DocumentType <> DocumentType::"Posted Invoice" then
                Error(ErrQuantityEnterLabel, NoOfRemaining, GlobalPurchaseLine."No.")
            else
                Error(ErrQuantityEnterLabel, NoOfRemaining, GlobalPurchInvLine."No.");

        if Rec.ID > 0 then begin
            Equipment.LockTable(true);
            if DocumentType <> DocumentType::"Posted Invoice" then begin

                if GlobalPurchaseLine.Type in [GlobalPurchaseLine.Type::"Fixed Asset", GlobalPurchaseLine.Type::Resource] then
                    NoOfRemaining := 1;

                for i := 1 to Rec.ID do begin
                    Equipment.Reset();
                    Clear(Equipment);
                    Equipment.Init();
                    case GlobalPurchaseLine.Type of
                        GlobalPurchaseLine.Type::"Fixed Asset":
                            begin
                                Equipment.Type := Equipment.Type::Equipment;
                                Equipment.Validate("No.", GlobalPurchaseLine."No.");
                            end;
                        GlobalPurchaseLine.Type::Resource:
                            begin
                                Equipment.Type := Equipment.Type::Resource;
                                Equipment.Validate("No.", GlobalPurchaseLine."No.");
                            end;
                        GlobalPurchaseLine.Type::Item:
                            begin
                                Equipment.Type := Equipment.Type::Equipment;
                                Equipment."Item No." := GlobalPurchaseLine."No.";
                            end;
                        else
                            Equipment.Type := Equipment.Type::Equipment;
                    end;  //CASE

                    Equipment.Description := GlobalPurchaseLine.Description;
                    if GlobalPurchaseLine."Document Type" = GlobalPurchaseLine."Document Type"::Invoice then begin
                        Equipment.Validate("Order No.", CDCPurchaseLineRelation."Related Document No.");
                        Equipment.Validate("Order Line No.", CDCPurchaseLineRelation."Related Line No.");
                    end else begin
                        Equipment.Validate("Order No.", GlobalPurchaseLine."Document No.");
                        Equipment.Validate("Order Line No.", GlobalPurchaseLine."Line No.");
                    end;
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
            end else begin
                if GlobalPurchInvLine.Type in [GlobalPurchInvLine.Type::"Fixed Asset", GlobalPurchInvLine.Type::Resource] then
                    NoOfRemaining := 1;
                for i := 1 to Rec.ID do begin
                    Equipment.Reset();
                    Clear(Equipment);
                    Equipment.Init();
                    case GlobalPurchInvLine.Type of
                        GlobalPurchInvLine.Type::"Fixed Asset":
                            begin
                                Equipment.Type := Equipment.Type::Equipment;
                                Equipment.Validate("No.", GlobalPurchInvLine."No.");
                            end;
                        GlobalPurchInvLine.Type::Resource:
                            begin
                                Equipment.Type := Equipment.Type::Resource;
                                Equipment.Validate("No.", GlobalPurchInvLine."No.");
                            end;
                        GlobalPurchInvLine.Type::Item:
                            begin
                                Equipment.Type := Equipment.Type::Equipment;
                                Equipment."Item No." := GlobalPurchInvLine."No.";
                            end;
                        else
                            Equipment.Type := Equipment.Type::Equipment;
                    end;  //CASE

                    Equipment.Description := GlobalPurchInvLine.Description;
                    Equipment.Validate("Order No.", GlobalPurchInvLine."Order No.");
                    Equipment.Validate("Order Line No.", GlobalPurchInvLine."Order Line No.");
                    Equipment.Validate("Posted Purchase Invoice No.", GlobalPurchInvLine."Document No.");
                    Equipment.Validate("Posted Purch. Invoice Line No.", GlobalPurchInvLine."Line No.");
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
    end;

    internal procedure SetSourceDocument(pDocType: Option "Order",Invoice,"Posted Invoice"; pDocNo: Code[20])
    begin
        DocumentType := pDocType;
        DocumentNumber := pDocNo;
    end;

    local procedure CreateTmpEquipment()
    var
        NoStr: Code[20];
    begin
        Rec.DeleteAll();
        NoStr := '1';
        if DocumentType <> DocumentType::"Posted Invoice" then begin
            if GlobalPurchaseLine.FindSet() then
                repeat
                    Rec.Init();
                    Rec."Equipment No." := NoStr;
                    NoStr := IncStr(NoStr);
                    case GlobalPurchaseLine.Type of
                        GlobalPurchaseLine.Type::"Fixed Asset":
                            begin
                                Rec.Type := Rec.Type::Equipment;
                                Rec."No." := GlobalPurchaseLine."No.";
                            end;
                        GlobalPurchaseLine.Type::Resource:
                            begin
                                Rec.Type := Rec.Type::Resource;
                                Rec."No." := GlobalPurchaseLine."No.";
                            end;
                        else begin
                            Rec.Type := Rec.Type::Equipment;
                            Rec."No." := GlobalPurchaseLine."No.";
                        end;
                    end;  //CASE

                    Rec.Description := GlobalPurchaseLine.Description;
                    if DocumentType = DocumentType::Order then begin
                        Rec.Validate("Order No.", GlobalPurchaseLine."Document No.");
                        Rec.Validate("Order Line No.", GlobalPurchaseLine."Line No.");
                    end else begin
                        Rec.Validate("Order No.", GlobalPurchaseLine."Order No.");
                        Rec.Validate("Order Line No.", GlobalPurchaseLine."Order Line No.");
                        Rec."Posted Purchase Invoice No." := GlobalPurchaseLine."Document No.";
                        Rec."Posted Purch. Invoice Line No." := GlobalPurchaseLine."Line No.";
                    end;
                    Rec.Status_old := Rec.Status_old::new;
                    Rec.ID := GetRemainingQty(Rec."Order No.", Rec."Order Line No.", Round(GlobalPurchaseLine."Quantity (Base)", 1));
                    Rec.Insert();
                    Commit();
                until GlobalPurchaseLine.Next() = 0;
        end else
            if GlobalPurchInvLine.FindSet() then
                repeat
                    Rec.Init();
                    Rec."Equipment No." := NoStr;
                    NoStr := IncStr(NoStr);
                    case GlobalPurchInvLine.Type of
                        GlobalPurchInvLine.Type::"Fixed Asset":
                            begin
                                Rec.Type := Rec.Type::Equipment;
                                Rec."No." := GlobalPurchInvLine."No.";
                            end;
                        GlobalPurchInvLine.Type::Resource:
                            begin
                                Rec.Type := Rec.Type::Resource;
                                Rec."No." := GlobalPurchInvLine."No.";
                            end;
                        else begin
                            Rec.Type := Rec.Type::Equipment;
                            Rec."No." := GlobalPurchInvLine."No.";
                        end;
                    end;  //CASE

                    Rec.Description := GlobalPurchInvLine.Description;
                    Rec.Validate("Order No.", GlobalPurchInvLine."Order No.");
                    Rec.Validate("Order Line No.", GlobalPurchInvLine."Order Line No.");
                    Rec."Posted Purchase Invoice No." := GlobalPurchInvLine."Document No.";
                    Rec."Posted Purch. Invoice Line No." := GlobalPurchInvLine."Line No.";
                    Rec.Status_old := Rec.Status_old::new;
                    Rec.ID := GetRemainingQty(Rec."Order No.", Rec."Order Line No.", Round(GlobalPurchInvLine."Quantity (Base)", 1));
                    Rec.Insert();
                    Commit();
                until GlobalPurchInvLine.Next() = 0;
    end;

    local procedure GetRemainingQty(pOrderNo: Code[20]; pOrderLineNo: Integer; pQuantity: Integer): Integer
    var
        Equipment: Record HISEquipment;
    begin
        Equipment.SetRange("Order No.", pOrderNo);
        Equipment.SetRange("Order Line No.", pOrderLineNo);
        exit(pQuantity - Equipment.Count);
    end;

    local procedure GetSourceRecords()
    begin
        if DocumentType = DocumentType::"Posted Invoice" then begin
            GlobalPurchInvHeader.Get(DocumentNumber);
            GlobalPurchInvLine.SetRange("Document No.", DocumentNumber);
            GlobalPurchInvLine.SetFilter(Type, '%1|%2|%3|%4', GlobalPurchInvLine.Type::"Fixed Asset", GlobalPurchInvLine.Type::Item, GlobalPurchInvLine.Type::Resource, GlobalPurchInvLine.Type::"G/L Account");
            GlobalPurchInvLine.SetFilter("Quantity (Base)", '>%1', 0);
            if not GlobalPurchInvLine.FindSet() then
                Error(ErrNoLinesForEquipmentFoundLabel);
        end else begin
            if DocumentType = DocumentType::Invoice then
                GlobalPurchaseHeader.Get(GlobalPurchaseHeader."Document Type"::Invoice, DocumentNumber)
            else
                GlobalPurchaseHeader.Get(GlobalPurchaseHeader."Document Type"::Order, DocumentNumber);
            GlobalPurchaseLine.SetRange("Document No.", DocumentNumber);
            GlobalPurchaseLine.SetFilter(Type, '%1|%2|%3|%4', GlobalPurchaseLine.Type::"Fixed Asset", GlobalPurchaseLine.Type::Item, GlobalPurchaseLine.Type::Resource, GlobalPurchaseLine.Type::"G/L Account");
            GlobalPurchaseLine.SetFilter("Quantity (Base)", '>%1', 0);
            if not GlobalPurchaseLine.FindSet() then
                Error(ErrNoLinesForEquipmentFoundLabel);
        end;
    end;
}
