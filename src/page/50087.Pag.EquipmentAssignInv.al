#pragma implicitwith disable
page 50087 "HISEquipment Assign Inv"
{
    Caption = 'Equipment Assign';
    DeleteAllowed = true;
    InsertAllowed = false;
    PageType = List;
    SourceTable = HISEquipment;
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            repeater(Group)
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
                    DrillDownPageID = "HISEquipment List";
                    LookupPageID = "HISEquipment List";

                    trigger OnValidate()
                    begin
                        if Rec."Belongs to Equipment No." <> '' then
                            Rec."Internal Test" := false;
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
        if InvNo = '' then
            Error('Keine Rechnungsnummer!');
        CreateTmpEquipment(InvNo);
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    var
        InvLine: Record "Purch. Inv. Line";
    begin

        if CloseAction = ACTION::LookupOK then begin
            MainEqExists := false;
            Rec.SetRange("Internal Test", true);
            if Rec.FindFirst then begin
                InvLine.Get(Rec."Posted Purchase Invoice No.", Rec."Posted Purch. Invoice Line No.");
                InsertFromTempRecords(InvLine);
                MainEqNo := LastEqNo;
                MainEqExists := true;
            end;
            Rec.SetRange("Internal Test", false);
            if Rec.FindSet then
                repeat
                    InvLine.Get(Rec."Posted Purchase Invoice No.", Rec."Posted Purch. Invoice Line No.");
                    InsertFromTempRecords(InvLine);
                until Rec.Next = 0;
            Message(Text001, NoCreated);
        end;
    end;

    var
        MainEqNo: Code[20];
        LastEqNo: Code[20];
        InvNo: Code[20];
        NoCreated: Integer;
        Text001: Label '%1 Equipment Cards created.';
        MainEqExists: Boolean;
        Text002: Label 'You cannot create more than %1 Equipment Cards for %2.';

    local procedure CreateTmpEquipment(pInvNo: Code[20])
    var
        InvLine: Record "Purch. Inv. Line";
        NoStr: Code[20];
    begin
        Rec.DeleteAll;
        NoStr := '1';
        InvLine.SetRange("Document No.", pInvNo);
        InvLine.SetFilter(Type, '%1|%2|%3|%4', InvLine.Type::Item, InvLine.Type::"Fixed Asset", InvLine.Type::Resource, InvLine.Type::"G/L Account");
        if InvLine.FindSet then
            repeat
                Rec.Init;
                Rec."Equipment No." := NoStr;
                NoStr := IncStr(NoStr);
                case InvLine.Type of
                    InvLine.Type::"Fixed Asset":
                        begin
                            Rec.Type := Rec.Type::Equipment;
                            Rec."No." := InvLine."No.";
                        end;
                    InvLine.Type::Resource:
                        begin
                            Rec.Type := Rec.Type::Resource;
                            Rec."No." := InvLine."No.";
                        end;
                    else begin
                        Rec.Type := Rec.Type::Equipment;
                        Rec."No." := InvLine."No.";
                    end;
                end;  //CASE

                Rec.Description := InvLine.Description;
                Rec.Validate("Posted Purchase Invoice No.", InvLine."Document No.");
                Rec.Validate("Posted Purch. Invoice Line No.", InvLine."Line No.");
                Rec.Status_old := Rec.Status_old::new;
                Rec.ID := GetRemainingQty(InvLine."Document No.", InvLine."Line No.", Round(InvLine."Quantity (Base)", 1));
                Rec.Insert;
                Commit;
            until InvLine.Next = 0;
    end;

    internal procedure InsertFromTempRecords(pPurchInvLine: Record "Purch. Inv. Line")
    var
        rEq: Record HISEquipment;
        fEq: Page "HISEquipment Card";
        fEqList: Page "HISEquipment List";
        i: Integer;
        NoOfRemaining: Integer;
        rPurchLineRel: Record "CDC Purchase Line Relationship";
        txtErrNoPurchLineExists: Label 'To create a relation to Equipment from a Purchase Invoice, you need to connect your Invoice Line with a Order Line (Function "Get order Lines DC"), ';
    begin
        rEq.SetRange("Posted Purchase Invoice No.", pPurchInvLine."Document No.");
        rEq.SetRange("Posted Purch. Invoice Line No.", pPurchInvLine."Line No.");
        /*
        IF rEq.FINDLAST THEN
          NoOfRemaining := ROUND(ID,1) - rEq.COUNT
        ELSE
          NoOfRemaining := ROUND(ID,1);
        */
        NoOfRemaining := GetRemainingQty(pPurchInvLine."Document No.", pPurchInvLine."Line No.", Round(pPurchInvLine."Quantity (Base)", 1));
        if Rec.ID > NoOfRemaining then
            Error(Text002, NoOfRemaining, pPurchInvLine."No.");

        if Rec.ID > 0 then begin
            //ERROR(ErrOrderLineExists,pPurchOrderLine."Document No.",pPurchOrderLine."Line No.");
            rEq.LockTable(true);
            if pPurchInvLine.Type in [pPurchInvLine.Type::"Fixed Asset", pPurchInvLine.Type::Resource] then
                NoOfRemaining := 1;
            for i := 1 to Rec.ID do begin
                rEq.Reset;
                Clear(rEq);
                rEq.Init;
                case pPurchInvLine.Type of
                    pPurchInvLine.Type::"Fixed Asset":
                        begin
                            rEq.Type := rEq.Type::Equipment;
                            rEq.Validate("No.", pPurchInvLine."No.");
                        end;
                    pPurchInvLine.Type::Resource:
                        begin
                            rEq.Type := rEq.Type::Resource;
                            rEq.Validate("No.", pPurchInvLine."No.");
                        end;
                    pPurchInvLine.Type::Item:
                        begin
                            rEq.Type := rEq.Type::Equipment;
                            rEq."Item No." := pPurchInvLine."No.";
                        end;
                    else begin
                        rEq.Type := rEq.Type::Equipment;
                    end;
                end;  //CASE

                rEq.Description := pPurchInvLine.Description;
                rEq.Validate("Posted Purchase Invoice No.", pPurchInvLine."Document No.");
                rEq.Validate("Posted Purch. Invoice Line No.", pPurchInvLine."Line No.");
                rEq."Category Code" := Rec."Category Code";
                rEq."Item Category Code" := Rec."Item Category Code";
                rEq."Product Group Code" := Rec."Product Group Code";
                if (MainEqExists) and (Rec."Belongs to Equipment No." = '') then
                    rEq."Belongs to Equipment No." := MainEqNo
                else
                    rEq."Belongs to Equipment No." := Rec."Belongs to Equipment No.";
                rEq.Status_old := rEq.Status_old::new;
                rEq.Insert(true);
                LastEqNo := rEq."Equipment No.";
                NoCreated += 1;
            end;
        end;

    end;

    internal procedure SetOrderNo(pInvNo: Code[20])
    begin
        InvNo := pInvNo;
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

#pragma implicitwith restore

