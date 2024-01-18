page 50079 "HISEquipment Assign"
{
    Caption = 'Equipment Assign';
    DeleteAllowed = true;
    InsertAllowed = false;
    PageType = List;
    SourceTable = Equipment;
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Equipment No."; "Equipment No.")
                {
                }
                field(Type; Type)
                {
                }
                field("No."; "No.")
                {
                }
                field(Description; Description)
                {
                }
                field(Quantity; ID)
                {
                    Caption = 'Quantity';

                    trigger OnValidate()
                    begin
                        if GetRemainingQty("Order No.", "Order Line No.", ID) < 0 then
                            ID := xRec.ID;
                    end;
                }
                field("Main Item"; "Internal Test")
                {
                    Caption = 'Main Item';

                    trigger OnValidate()
                    begin
                        if "Internal Test" then begin
                            ID := 1;
                            SetFilter("Equipment No.", '<>%1', "Equipment No.");
                            ModifyAll("Internal Test", false);
                            ModifyAll("Category Code", "Category Code");
                            SetRange("Equipment No.");
                        end;
                    end;
                }
                field("Category Code"; "Category Code")
                {

                    trigger OnValidate()
                    begin
                        if "Internal Test" then begin
                            SetFilter("Equipment No.", '<>%1', "Equipment No.");
                            ModifyAll("Category Code", "Category Code");
                            SetRange("Equipment No.");
                        end;
                    end;
                }
                field("Item Category Code"; "Item Category Code")
                {
                }
                field("Product Group Code"; "Product Group Code")
                {
                }
                field("Belongs to Equipment No."; "Belongs to Equipment No.")
                {
                    DrillDownPageID = "Equipment List";
                    LookupPageID = "Equipment List";

                    trigger OnValidate()
                    begin
                        if "Belongs to Equipment No." <> '' then
                            "Internal Test" := false;
                    end;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        GetSourceRecords;
        CreateTmpEquipment;
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    var
        PurchLine: Record "Purchase Line";
    begin

        if CloseAction = ACTION::LookupOK then begin
            MainEqExists := false;
            SetRange("Internal Test", true);
            if FindFirst then begin
                PurchLine.Get(PurchLine."Document Type"::Order, "Order No.", "Order Line No.");
                InsertFromTempRecords;
                MainEqNo := LastEqNo;
                MainEqExists := true;
            end;
            SetRange("Internal Test", false);
            if FindSet then
                repeat
                    PurchLine.Get(PurchLine."Document Type"::Order, "Order No.", "Order Line No.");
                    InsertFromTempRecords;
                until Next = 0;
            Message(Text001, NoCreated);
        end;
    end;

    var
        MainEqNo: Code[20];
        LastEqNo: Code[20];
        OrderNo: Code[20];
        NoCreated: Integer;
        Text001: Label '%1 Equipment Cards created.';
        MainEqExists: Boolean;
        Text002: Label 'You cannot create more than %1 Equipment Cards for %2.';
        DocType: Option "Order",Invoice,"Posted Invoice";
        DocNo: Code[20];
        gPurchHeader: Record "Purchase Header";
        gPurchInvHeader: Record "Purch. Inv. Header";
        gPurchLine: Record "Purchase Line";
        gPurchInvLine: Record "Purch. Inv. Line";
        Text003: Label 'No Lines found for Equipment Creation';

    local procedure CreateTmpEquipment()
    var
        PurchLine: Record "Purchase Line";
        NoStr: Code[20];
    begin
        DeleteAll;
        NoStr := '1';
        /*
        PurchLine.SETRANGE("Document Type",PurchLine."Document Type"::Order);
        PurchLine.SETRANGE("Document No.",pOrderNo);
        PurchLine.SETFILTER(Type,'%1|%2|%3|%4',PurchLine.Type::Item,PurchLine.Type::"Fixed Asset",PurchLine.Type::Resource,PurchLine.Type::"G/L Account");
        */
        if DocType <> DocType::"Posted Invoice" then begin
            if gPurchLine.FindSet then
                repeat
                    Init;
                    "Equipment No." := NoStr;
                    NoStr := IncStr(NoStr);
                    case gPurchLine.Type of
                        gPurchLine.Type::"Fixed Asset":
                            begin
                                Type := Type::Equipment;
                                "No." := gPurchLine."No.";
                            end;
                        gPurchLine.Type::Resource:
                            begin
                                Type := Type::Resource;
                                "No." := gPurchLine."No.";
                            end;
                        else begin
                                Type := Type::Equipment;
                                "No." := gPurchLine."No.";
                            end;
                    end;  //CASE

                    Description := gPurchLine.Description;
                    if DocType = DocType::Order then begin
                        Validate("Order No.", gPurchLine."Document No.");
                        Validate("Order Line No.", gPurchLine."Line No.");
                    end else begin
                        Validate("Order No.", gPurchLine."Order No.");
                        Validate("Order Line No.", gPurchLine."Order Line No.");
                        "Posted Purchase Invoice No." := gPurchLine."Document No.";
                        "Posted Purch. Invoice Line No." := gPurchLine."Line No.";
                    end;
                    Status_old := Status_old::new;
                    ID := GetRemainingQty("Order No.", "Order Line No.", Round(gPurchLine."Quantity (Base)", 1));
                    Insert;
                    Commit;
                until gPurchLine.Next = 0;
        end else begin
            if gPurchInvLine.FindSet then
                repeat
                    Init;
                    "Equipment No." := NoStr;
                    NoStr := IncStr(NoStr);
                    case gPurchInvLine.Type of
                        gPurchInvLine.Type::"Fixed Asset":
                            begin
                                Type := Type::Equipment;
                                "No." := gPurchInvLine."No.";
                            end;
                        gPurchInvLine.Type::Resource:
                            begin
                                Type := Type::Resource;
                                "No." := gPurchInvLine."No.";
                            end;
                        else begin
                                Type := Type::Equipment;
                                "No." := gPurchInvLine."No.";
                            end;
                    end;  //CASE

                    Description := gPurchInvLine.Description;
                    Validate("Order No.", gPurchInvLine."Order No.");
                    Validate("Order Line No.", gPurchInvLine."Order Line No.");
                    "Posted Purchase Invoice No." := gPurchInvLine."Document No.";
                    "Posted Purch. Invoice Line No." := gPurchInvLine."Line No.";
                    Status_old := Status_old::new;
                    ID := GetRemainingQty("Order No.", "Order Line No.", Round(gPurchInvLine."Quantity (Base)", 1));
                    Insert;
                    Commit;
                until gPurchInvLine.Next = 0;
        end;

    end;

    [Scope('Internal')]
    procedure InsertFromTempRecords()
    var
        rEq: Record Equipment;
        fEq: Page "Equipment Card";
        fEqList: Page "Equipment List";
        i: Integer;
        NoOfRemaining: Integer;
        rPurchLineRel: Record "CDC Purchase Line Relationship";
        txtErrNoPurchLineExists: Label 'To create a relation to Equipment from a Purchase Invoice, you need to connect your Invoice Line with a Order Line (Function "Get order Lines DC"), ';
    begin
        if DocType = DocType::Order then begin
            gPurchLine.Get(gPurchLine."Document Type"::Order, "Order No.", "Order Line No.");
            rEq.SetRange("Order No.", gPurchLine."Document No.");
            rEq.SetRange("Order Line No.", gPurchLine."Line No.");
            NoOfRemaining := GetRemainingQty(gPurchLine."Document No.", gPurchLine."Line No.", Round(gPurchLine."Quantity (Base)", 1));
        end;
        if DocType = DocType::Invoice then begin
            gPurchLine.Get(gPurchLine."Document Type"::Invoice, "Posted Purchase Invoice No.", "Posted Purch. Invoice Line No.");
            // Check Purch.-Line Relation
            rPurchLineRel.SetRange("Document Type", gPurchLine."Document Type");
            rPurchLineRel.SetRange("Document No.", gPurchLine."Document No.");
            rPurchLineRel.SetRange("Document Line No.", gPurchLine."Line No.");
            rPurchLineRel.SetRange("Related Document Type", rPurchLineRel."Related Document Type"::Order);
            if not rPurchLineRel.FindLast then
                Error(txtErrNoPurchLineExists);

            rEq.SetRange("Order No.", gPurchLine."Order No.");
            rEq.SetRange("Order Line No.", gPurchLine."Order Line No.");
            NoOfRemaining := GetRemainingQty(gPurchLine."Order No.", gPurchLine."Order Line No.", Round(gPurchLine."Quantity (Base)", 1));
        end;
        if DocType = DocType::"Posted Invoice" then begin
            gPurchInvLine.Get("Posted Purchase Invoice No.", "Posted Purch. Invoice Line No.");
            rEq.SetRange("Order No.", gPurchInvLine."Order No.");
            rEq.SetRange("Order Line No.", gPurchInvLine."Order Line No.");
            NoOfRemaining := GetRemainingQty(gPurchInvLine."Order No.", gPurchInvLine."Order Line No.", Round(gPurchInvLine."Quantity (Base)", 1));
        end;



        if ID > NoOfRemaining then begin
            if DocType <> DocType::"Posted Invoice" then
                Error(Text002, NoOfRemaining, gPurchLine."No.")
            else
                Error(Text002, NoOfRemaining, gPurchInvLine."No.");
        end;

        if ID > 0 then begin
            //ERROR(ErrOrderLineExists,pPurchOrderLine."Document No.",pPurchOrderLine."Line No.");
            rEq.LockTable(true);
            if DocType <> DocType::"Posted Invoice" then begin

                if gPurchLine.Type in [gPurchLine.Type::"Fixed Asset", gPurchLine.Type::Resource] then
                    NoOfRemaining := 1;

                for i := 1 to ID do begin
                    rEq.Reset;
                    Clear(rEq);
                    rEq.Init;
                    case gPurchLine.Type of
                        gPurchLine.Type::"Fixed Asset":
                            begin
                                rEq.Type := rEq.Type::Equipment;
                                rEq.Validate("No.", gPurchLine."No.");
                            end;
                        gPurchLine.Type::Resource:
                            begin
                                rEq.Type := rEq.Type::Resource;
                                rEq.Validate("No.", gPurchLine."No.");
                            end;
                        gPurchLine.Type::Item:
                            begin
                                rEq.Type := rEq.Type::Equipment;
                                rEq."Item No." := gPurchLine."No.";
                            end;
                        else begin
                                rEq.Type := rEq.Type::Equipment;
                            end;
                    end;  //CASE

                    rEq.Description := gPurchLine.Description;
                    if gPurchLine."Document Type" = gPurchLine."Document Type"::Invoice then begin
                        rEq.Validate("Order No.", rPurchLineRel."Related Document No.");
                        rEq.Validate("Order Line No.", rPurchLineRel."Related Line No.");
                    end else begin
                        rEq.Validate("Order No.", gPurchLine."Document No.");
                        rEq.Validate("Order Line No.", gPurchLine."Line No.");
                    end;
                    rEq."Category Code" := "Category Code";
                    rEq."Item Category Code" := "Item Category Code";
                    rEq."Product Group Code" := "Product Group Code";
                    if (MainEqExists) and ("Belongs to Equipment No." = '') then
                        rEq."Belongs to Equipment No." := MainEqNo
                    else
                        rEq."Belongs to Equipment No." := "Belongs to Equipment No.";
                    rEq.Status_old := rEq.Status_old::new;
                    rEq.Insert(true);
                    LastEqNo := rEq."Equipment No.";
                    NoCreated += 1;
                end;
            end else begin
                if gPurchInvLine.Type in [gPurchInvLine.Type::"Fixed Asset", gPurchInvLine.Type::Resource] then
                    NoOfRemaining := 1;
                for i := 1 to ID do begin
                    rEq.Reset;
                    Clear(rEq);
                    rEq.Init;
                    case gPurchInvLine.Type of
                        gPurchInvLine.Type::"Fixed Asset":
                            begin
                                rEq.Type := rEq.Type::Equipment;
                                rEq.Validate("No.", gPurchInvLine."No.");
                            end;
                        gPurchInvLine.Type::Resource:
                            begin
                                rEq.Type := rEq.Type::Resource;
                                rEq.Validate("No.", gPurchInvLine."No.");
                            end;
                        gPurchInvLine.Type::Item:
                            begin
                                rEq.Type := rEq.Type::Equipment;
                                rEq."Item No." := gPurchInvLine."No.";
                            end;
                        else begin
                                rEq.Type := rEq.Type::Equipment;
                            end;
                    end;  //CASE

                    rEq.Description := gPurchInvLine.Description;
                    rEq.Validate("Order No.", gPurchInvLine."Order No.");
                    rEq.Validate("Order Line No.", gPurchInvLine."Order Line No.");
                    rEq.Validate("Posted Purchase Invoice No.", gPurchInvLine."Document No.");
                    rEq.Validate("Posted Purch. Invoice Line No.", gPurchInvLine."Line No.");
                    rEq."Category Code" := "Category Code";
                    rEq."Item Category Code" := "Item Category Code";
                    rEq."Product Group Code" := "Product Group Code";
                    if (MainEqExists) and ("Belongs to Equipment No." = '') then
                        rEq."Belongs to Equipment No." := MainEqNo
                    else
                        rEq."Belongs to Equipment No." := "Belongs to Equipment No.";
                    rEq.Status_old := rEq.Status_old::new;
                    rEq.Insert(true);
                    LastEqNo := rEq."Equipment No.";
                    NoCreated += 1;
                end;
            end;
        end;
    end;

    local procedure GetRemainingQty(pOrderNo: Code[20]; pOrderLineNo: Integer; pQuantity: Integer): Integer
    var
        irEq: Record Equipment;
    begin
        irEq.SetRange("Order No.", pOrderNo);
        irEq.SetRange("Order Line No.", pOrderLineNo);
        exit(pQuantity - irEq.Count);
    end;

    [Scope('Internal')]
    procedure SetSourceDocument(pDocType: Option "Order",Invoice,"Posted Invoice"; pDocNo: Code[20])
    begin
        DocType := pDocType;
        DocNo := pDocNo;
    end;

    local procedure GetSourceRecords()
    begin
        if DocType = DocType::"Posted Invoice" then begin
            gPurchInvHeader.Get(DocNo);
            gPurchInvLine.SetRange("Document No.", DocNo);
            gPurchInvLine.SetFilter(Type, '%1|%2|%3|%4', gPurchInvLine.Type::"Fixed Asset", gPurchInvLine.Type::Item, gPurchInvLine.Type::Resource, gPurchInvLine.Type::"G/L Account");
            gPurchInvLine.SetFilter("Quantity (Base)", '>%1', 0);
            if not gPurchInvLine.FindSet then
                Error(Text003);
        end else begin
            if DocType = DocType::Invoice then
                gPurchHeader.Get(gPurchHeader."Document Type"::Invoice, DocNo)
            else
                gPurchHeader.Get(gPurchHeader."Document Type"::Order, DocNo);
            gPurchLine.SetRange("Document No.", DocNo);
            gPurchLine.SetFilter(Type, '%1|%2|%3|%4', gPurchLine.Type::"Fixed Asset", gPurchLine.Type::Item, gPurchLine.Type::Resource, gPurchLine.Type::"G/L Account");
            gPurchLine.SetFilter("Quantity (Base)", '>%1', 0);
            if not gPurchLine.FindSet then
                Error(Text003);
        end;
    end;
}

