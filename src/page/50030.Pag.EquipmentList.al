#pragma implicitwith disable
page 50030 "HISEquipment List"
{
    // HIS377 - New Field "Manufacturer"

    Caption = 'Equipment List';
    CardPageID = "HISEquipment Card";
    DeleteAllowed = false;
    Editable = true;
    InsertAllowed = false;
    ModifyAllowed = true;
    PageType = List;
    SourceTable = HISEquipment;
    SourceTableView = SORTING("Equipment No.");

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Equipment No."; Rec."Equipment No.") { }
                field(Type; Rec.Type) { }
                field("No."; Rec."No.") { }
                field("Resource Name"; Rec."Resource Name")
                {
                    Visible = false;
                }
                field("Dimension Code"; Rec."Dimension Code") { }
                field(Description; Rec.Description) { }
                field("Serial No."; Rec."Serial No.") { }
                field(Manufacturer; Rec.Manufacturer) { }
                field("Serial No. Manufacturer"; Rec."Serial No. Manufacturer") { }
                field("Tool Type"; Rec."Tool Type") { }
                field(Model; Rec.Model) { }
                field("Category Code"; Rec."Category Code")
                {
                    Editable = false;
                }
                field("Category Description"; Rec."Category Description")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Location Code"; Rec."Location Code") { }
                field("Belongs to Equipment No."; Rec."Belongs to Equipment No.") { }
                field(Responsible; Rec.Responsible) { }
                field("Responsible Name"; Rec."Responsible Name") { }
                field("Responsible from"; Rec."Responsible from") { }
                field("Responsible to"; Rec."Responsible to") { }
                field("Agiles Substitute No."; Rec."Agiles Substitute No.") { }
                //field("Agiles Substitute Name"; Rec."Agiles Substitute Name") { }
                field("Cost Center Code"; Rec."Cost Center Code") { }
                field("Test Mandatory"; Rec."Test Mandatory") { }
                field("Test Overdue"; Rec."Test Overdue") { }
                field("Latest Test Date"; Rec."Latest Test Date") { }
                field("Latest Test Result"; Rec."Latest Test Result") { }
                field("Next Test Date"; Rec."Next Test Date") { }
                field(HISGetNextTestType; GetNextTestType)
                {
                    Caption = 'Next Test Type';
                }
                field(Status_old; Rec.Status_old)
                {
                    Visible = false;
                }
                field(Status; Rec.Status) { }
                field("Block Reason"; Rec."Block Reason") { }
                field("Item Category Code"; Rec."Item Category Code") { }
                field("Item Category Description"; Rec."Item Category Description") { }
                field("Product Group Code"; Rec."Product Group Code") { }
                field("Product Group Description"; Rec."Product Group Description") { }
                field("Assigned to Vehicle"; Rec."Assigned to Vehicle") { }
                field("Last Modified"; Rec."Last Modified") { }
                field("Last Modified UserID"; Rec."Last Modified UserID") { }
                field("Insert Date"; Rec."Insert Date") { }
                field("Insert UserID"; Rec."Insert UserID") { }
                field("Contract No."; Rec."Contract No.") { }
                field("Contract monthly rate"; Rec."Contract monthly rate") { }
                field("Contract Begin Date"; Rec."Contract Begin Date") { }
                field("Contract Ending Date"; Rec."Contract Ending Date") { }
                field("Contractual Performance"; Rec."Contractual Performance") { }
                field("Contractual Performance UoM"; Rec."Contractual Performance UoM") { }
                field("Contract total running Time"; Rec."Contract total running Time") { }
                field("Contract running Time"; Rec."Contract running Time") { }
                field("Contract Latest Termination"; Rec."Contract Latest Termination") { }
                field("Contract Gross List Price"; Rec."Contract Gross List Price") { }
                field("Contract Comment"; Rec."Contract Comment") { }
                field("Contract First Registr. Date"; Rec."Contract First Registr. Date") { }
                field("Contract Successor necessary"; Rec."Contract Successor necessary") { }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("New Equipment")
            {
                Caption = 'New Equipment';
                Image = ProductDesign;
                group("Create from")
                {
                    Caption = 'Create from';
                    Image = Setup;
                    action("Choose Fixed Asset")
                    {
                        Caption = 'New Fixed Asset';
                        Image = FixedAssets;
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = New;

                        trigger OnAction()
                        var
                            fFixAsset: Page "Fixed Asset List";
                            rFixAsset: Record "Fixed Asset";
                        begin
                            fFixAsset.LookupMode(true);
                            if fFixAsset.RunModal = ACTION::LookupOK then begin
                                fFixAsset.GetRecord(rFixAsset);
                                Rec.InsertFromFixedAsset(rFixAsset);
                            end;
                        end;
                    }
                    action("Choose Resource")
                    {
                        Caption = 'New Resource';
                        Image = Resource;
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = New;

                        trigger OnAction()
                        var
                            fResource: Page "Resource List";
                            rResource: Record Resource;
                        begin
                            fResource.LookupMode(true);
                            if fResource.RunModal = ACTION::LookupOK then begin
                                fResource.GetRecord(rResource);
                                Rec.InsertFromResource(rResource);
                            end;
                        end;
                    }
                    action("Choose Dimension")
                    {
                        Caption = 'New Dimension';
                        Image = Dimensions;
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = New;

                        trigger OnAction()
                        var
                            fDimVal: Page "Dimension Value List";
                            rDimVal: Record "Dimension Value";
                            rDimMap: Record "HISDimension Mapping";
                        begin
                            fDimVal.LookupMode(true);
                            if fDimVal.RunModal = ACTION::LookupOK then begin
                                fDimVal.GetRecord(rDimVal);
                                Rec.InsertFromDimension(rDimVal);
                            end;
                        end;
                    }
                    action("Choose Post. Purch.-Invoice")
                    {
                        Caption = 'New from Post. Purch.-Invoice';
                        Image = NewInvoice;
                        Promoted = false;
                        //The property 'PromotedIsBig' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedIsBig = false;

                        trigger OnAction()
                        var
                            irPurchInvLine: Record "Purch. Inv. Line";
                            fPurchInvLines: Page "Posted Purchase Invoice Lines";
                        begin
                            fPurchInvLines.LookupMode(true);
                            if fPurchInvLines.RunModal = ACTION::LookupOK then begin
                                fPurchInvLines.GetRecord(irPurchInvLine);
                                Rec.InsertFromPurchInv(irPurchInvLine);
                            end;
                        end;
                    }
                    action("Choose from Purchase Order")
                    {
                        Caption = 'New from Purchase Order';
                        Image = "Order";
                        Promoted = false;

                        trigger OnAction()
                        var
                            irPurchOrderLine: Record "Purchase Line";
                            fPurchOrderLines: Page "Purchase Lines";
                        begin
                            irPurchOrderLine.SetRange("Document Type", irPurchOrderLine."Document Type"::Order);
                            fPurchOrderLines.SetTableView(irPurchOrderLine);
                            fPurchOrderLines.LookupMode(true);
                            if fPurchOrderLines.RunModal = ACTION::LookupOK then begin
                                fPurchOrderLines.GetRecord(irPurchOrderLine);
                                Rec.InsertFromPurchOrder(irPurchOrderLine);
                            end;
                        end;
                    }
                    action("Choose from Arch. Purch. Order")
                    {
                        Caption = 'New from Arch. Purch. Order';
                        Image = Archive;
                        Promoted = false;

                        trigger OnAction()
                        var
                            irArchPurchOrderLine: Record "Purchase Line Archive";
                            fArchPurchOrderLines: Page "HISArch. Purch. Order Lines";
                        begin
                            irArchPurchOrderLine.SetRange("Document Type", irArchPurchOrderLine."Document Type"::Order);
                            fArchPurchOrderLines.SetTableView(irArchPurchOrderLine);
                            fArchPurchOrderLines.LookupMode(true);
                            if fArchPurchOrderLines.RunModal = ACTION::LookupOK then begin
                                fArchPurchOrderLines.GetRecord(irArchPurchOrderLine);
                                Rec.InsertFromArchPurchOrder(irArchPurchOrderLine);
                            end;
                        end;
                    }
                }
            }
            group(Process)
            {
                Caption = 'Process';
                action("Insert new Test")
                {
                    Caption = 'Insert new test';
                    Enabled = Rec.Type <> Rec.Type::Document;
                    Image = NewToDo;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Visible = Rec.Type <> Rec.Type::Document;

                    trigger OnAction()
                    var
                        pTestTypes: Page "HISEquipment Test Types";
                        rEqEntry: Record "HISEquipment Check Entry";
                        rTestType: Record "HISEquipment Test Type";
                        rEq: Record HISEquipment;
                    begin
                        CurrPage.SetSelectionFilter(rEq);
                        if rEq.FindSet then begin
                            rTestType.SetFilter(Type, '%1|%2', Rec.Type, rTestType.Type::Empty);
                            pTestTypes.SetTableView(rTestType);
                            pTestTypes.LookupMode(true);
                            if pTestTypes.RunModal = ACTION::LookupOK then begin
                                pTestTypes.GetRecord(rTestType);
                                repeat
                                    rEqEntry.SetRange("Equipment No.", rEq."Equipment No.");
                                    rEqEntry.SetRange("Test Type", rTestType.Code);
                                    if not rEqEntry.FindFirst then begin
                                        rEqEntry.Reset;
                                        rEqEntry.Init;
                                        rEqEntry."Equipment No." := rEq."Equipment No.";
                                        rEqEntry."Entry Type" := rEqEntry."Entry Type"::test;
                                        rEqEntry."Entry Date" := Today;
                                        rEqEntry.Date := Today;
                                        rEqEntry."Test Type" := rTestType.Code;
                                        rEqEntry.Open := true;
                                        rEqEntry."User ID" := UserId;
                                        rEqEntry."Internal Test" := rTestType."Internal Test";
                                        rEqEntry."Test Responsibility" := rTestType."Test Responsibility";
                                        if rEqEntry."Test Responsibility" = '' then
                                            rEqEntry."Test Responsibility" := rEq."Test Responsibility";
                                        rEqEntry.Insert(true);
                                        if (rTestType."Test Mandatory") and (rEq."Test Mandatory" = false) then begin
                                            rEq."Test Mandatory" := true;
                                            rEq.Modify;
                                        end;
                                    end;
                                until rEq.Next = 0;
                            end;
                        end;
                    end;
                }
                action("Handing Over")
                {
                    Caption = 'Handing Over';
                    Enabled = Rec.Type <> Rec.Type::Document;
                    Image = PersonInCharge;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Visible = Rec.Type <> Rec.Type::Document;

                    trigger OnAction()
                    var
                        pResource: Page "Resource List";
                        rResource: Record Resource;
                        rEqEntry: Record "HISEquipment Check Entry";
                        rEq: Record HISEquipment;
                    begin
                        CurrPage.SetSelectionFilter(rEq);
                        if rEq.FindSet then begin
                            pResource.LookupMode(true);
                            if pResource.RunModal = ACTION::LookupOK then begin
                                pResource.GetRecord(rResource);

                                repeat
                                    if (rResource."No." = rEq.Responsible) and (rEq.Status = rEq.Status::"loaned out") then
                                        Error(ErrResourceIsResponsible, rResource."No.");
                                    if rEq.Type = rEq.Type::Resource then
                                        Error(ErrTypeResource, rEqEntry."Entry Type"::handover);

                                    rEq.Validate(Responsible, rResource."No.");
                                until rEq.Next = 0;
                            end;
                        end;
                        /*
                        "Responsible from" := TODAY;
                        "Responsible to" := 0D;
                        Status := Status::"loaned out";
                        MODIFY;
                        rEqEntry.INIT;
                        rEqEntry."Equipment No." := "Equipment No.";
                        rEqEntry."Entry Type" := rEqEntry."Entry Type"::handover;
                        rEqEntry."Entry Date" := TODAY;
                        rEqEntry.VALIDATE("Handover to Resource No.",rResource."No.");
                        rEqEntry.Date := TODAY;
                        rEqEntry."User ID" := USERID;
                        rEqEntry.INSERT;
                        */

                    end;
                }
                action(Repair)
                {
                    Caption = 'Repair';
                    Enabled = Rec.Type <> Rec.Type::Document;
                    Image = ServiceSetup;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Visible = Rec.Type <> Rec.Type::Document;

                    trigger OnAction()
                    var
                        rEqEntry: Record "HISEquipment Check Entry";
                        rEq: Record HISEquipment;
                    begin
                        CurrPage.SetSelectionFilter(rEq);
                        if rEq.FindSet then
                            repeat
                                if rEq.Type = rEq.Type::Resource then
                                    Error(ErrTypeResource, rEqEntry."Entry Type"::repair);
                                rEqEntry.Init;
                                rEqEntry."Equipment No." := rEq."Equipment No.";
                                rEqEntry."Entry Type" := rEqEntry."Entry Type"::repair;
                                rEqEntry."Entry Date" := Today;
                                rEqEntry.Date := Today;
                                rEqEntry."User ID" := UserId;
                                rEqEntry.Insert;
                                rEq.Status_old := rEq.Status_old::"under repair";
                                rEq.Status := rEq.Status::"under repair";
                                rEq.Modify;
                            until rEq.Next = 0;
                    end;
                }
                action(Disposal)
                {
                    Caption = 'Disposal';
                    Enabled = Rec.Type <> Rec.Type::Document;
                    Image = DeleteExpiredComponents;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Visible = Rec.Type <> Rec.Type::Document;

                    trigger OnAction()
                    var
                        rEqEntry: Record "HISEquipment Check Entry";
                        rEq: Record HISEquipment;
                    begin
                        CurrPage.SetSelectionFilter(rEq);
                        if not Confirm(ConfTextScrapped, false, rEq.Count) then
                            exit;
                        if rEq.FindSet then
                            repeat
                                if Rec.Type = Rec.Type::Resource then
                                    Error(ErrTypeResource, rEqEntry."Entry Type"::scrapped);
                                rEqEntry.Init;
                                rEqEntry."Equipment No." := rEq."Equipment No.";
                                rEqEntry."Entry Type" := rEqEntry."Entry Type"::scrapped;
                                rEqEntry."Entry Date" := Today;
                                rEqEntry.Date := Today;
                                rEqEntry."User ID" := UserId;
                                rEqEntry.Insert;
                                rEqEntry.Reset;
                                rEqEntry.SetRange("Equipment No.", rEq."Equipment No.");
                                rEqEntry.SetRange(Open, true);
                                rEqEntry.ModifyAll(Open, false);
                                rEq.Responsible := '';
                                rEq."Responsible Name" := '';
                                rEq."Responsible from" := 0D;
                                rEq."Responsible to" := 0D;
                                rEq.Status_old := rEq.Status_old::scrapped;
                                rEq.Status := rEq.Status::blocked;
                                rEq."Block Reason" := rEq."Block Reason"::disposed;
                                rEq.Modify;
                            until rEq.Next = 0;
                    end;
                }
            }
            group(Return)
            {
                Caption = 'Return';
                Enabled = Rec.Type <> Rec.Type::Document;
                Image = Return;
                Visible = Rec.Type <> Rec.Type::Document;
                action("Return to Location")
                {
                    Caption = 'Return to Location';
                    Enabled = Rec.Type <> Rec.Type::Document;
                    Image = ReturnShipment;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Visible = Rec.Type <> Rec.Type::Document;

                    trigger OnAction()
                    var
                        rEqEntry: Record "HISEquipment Check Entry";
                        rLoc: Record Location;
                        fLoc: Page "Location List";
                        rResource: Record Resource;
                        rEq: Record HISEquipment;
                    begin
                        CurrPage.SetSelectionFilter(rEq);
                        if rEq.FindSet then begin
                            fLoc.LookupMode(true);
                            if fLoc.RunModal = ACTION::LookupOK then begin
                                fLoc.GetRecord(rLoc);
                                rLoc.CalcFields("HISResponsible Name", "HISWhse. Clerk Name");
                                repeat
                                    if rEq.Type = rEq.Type::Resource then
                                        Error(ErrTypeResource, rEqEntry."Entry Type"::return);

                                    rEqEntry.Init;
                                    rEqEntry."Equipment No." := rEq."Equipment No.";
                                    rEqEntry."Entry Type" := rEqEntry."Entry Type"::return;
                                    rEqEntry."Entry Date" := Today;
                                    rEqEntry.Date := Today;
                                    rEqEntry."User ID" := UserId;
                                    rEqEntry."Handover to Resource No." := rLoc."HISWhse. Clerk No.";
                                    rEqEntry."Handover to Resouce Name" := rLoc."HISWhse. Clerk Name";
                                    rEqEntry."Location Code" := rLoc.Code;
                                    rEqEntry.Insert;
                                    rEq.Status_old := 0;
                                    rEq.Status := rEq.Status::ready;
                                    rEq."Block Reason" := rEq."Block Reason"::Empty;
                                    rEq."Location Code" := rLoc.Code;
                                    rEq.Responsible := rLoc."HISWhse. Clerk No.";
                                    if rResource.Get(Rec.Responsible) then
                                        rEq."Responsible Name" := rResource.Name
                                    else
                                        rEq."Responsible Name" := '';
                                    rEq."Responsible from" := WorkDate;
                                    rEq."Responsible to" := 0D;
                                    rEq.Modify;
                                until rEq.Next = 0;
                            end;
                        end;
                    end;
                }
                action("Return to Owner")
                {
                    Caption = 'Return to Owner';
                    Enabled = Rec.Type <> Rec.Type::Document;
                    Image = ReturnCustomerBill;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Visible = Rec.Type <> Rec.Type::Document;

                    trigger OnAction()
                    var
                        rEqEntry: Record "HISEquipment Check Entry";
                        rEq: Record HISEquipment;
                    begin
                        CurrPage.SetSelectionFilter(rEq);
                        if rEq.FindSet then begin
                            repeat
                                if rEq.Type = rEq.Type::Resource then
                                    Error(ErrTypeResource, rEqEntry."Entry Type"::return);
                                rEqEntry.Init;
                                rEqEntry."Equipment No." := rEq."Equipment No.";
                                rEqEntry."Entry Type" := rEqEntry."Entry Type"::return;
                                rEqEntry."Entry Date" := Today;
                                rEqEntry.Date := Today;
                                rEqEntry."User ID" := UserId;
                                rEqEntry."Handover to Resource No." := '';
                                rEqEntry."Handover to Resouce Name" := '';
                                rEqEntry."Location Code" := '';
                                rEqEntry.Insert;
                                rEq.Status_old := 0;
                                rEq.Status := rEq.Status::blocked;
                                rEq."Block Reason" := rEq."Block Reason"::"back to owner";
                                rEq."Responsible from" := 0D;
                                rEq."Responsible to" := 0D;
                                rEq.Modify;
                            until rEq.Next = 0;
                        end;
                    end;
                }
            }
            group(Information)
            {
                Caption = 'Information';
                action(Card)
                {
                    Caption = 'Card';
                    Image = Card;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    PromotedOnly = true;
                    RunObject = Page "HISEquipment Card";
                    RunPageOnRec = true;
                }
                action("Excel Export/Import")
                {
                    Image = Excel;

                    trigger OnAction()
                    var
                        irExcelMapHeader: Record "HISExcel Mapping Header";
                        iExcelMapList: Page "HISExcel Mapping List";
                        TextErrExcelMap: Label 'No active Excel mapping found.';
                    begin
                        // HIS105.DAKO++
                        Rec.FilterGroup(0);
                        irExcelMapHeader.SetRange("Page ID", PAGE::"HISEquipment Card");
                        irExcelMapHeader.SetRange(Status, irExcelMapHeader.Status::Released);
                        Rec.FilterGroup(2);
                        if not irExcelMapHeader.FindFirst then
                            Error(TextErrExcelMap);
                        iExcelMapList.SetTableView(irExcelMapHeader);
                        iExcelMapList.RunModal;
                        // HIS105.DAKO--
                    end;
                }
                action("Upcoming Tests")
                {
                    Caption = 'Upcoming Tests';
                    Image = Overdue;
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        EqCheckEntry: Record "HISEquipment Check Entry";
                        EqEntryList: Page "HISEquipment Entry List";
                    begin
                        EqCheckEntry.SetCurrentKey(Date);
                        EqCheckEntry.SetRange(Open, true);
                        EqEntryList.SetTableView(EqCheckEntry);
                        EqEntryList.RunModal;
                    end;
                }
                action("Equipment Entries")
                {
                    Caption = 'Equipment Entries';
                    Image = EntriesList;
                    RunObject = Page "HISEquipment Entry List";
                    RunPageLink = "Equipment No." = FIELD("Equipment No.");
                    RunPageView = SORTING("Equipment No.", "Entry No.")
                                  ORDER(Descending);
                }
                action("Who does not own Test Type ")
                {
                    Caption = 'Who does not own Test Type..';
                    Image = WorkCenterAbsence;

                    trigger OnAction()
                    var
                        TestType: Record "HISEquipment Test Type";
                        TestTypes: Page "HISEquipment Test Types";
                        rEq: Record HISEquipment;
                        rEqEntry: Record "HISEquipment Check Entry";
                        EqList: Page "HISEquipment List";
                    begin
                        TestTypes.LookupMode(true);
                        if TestTypes.RunModal = ACTION::LookupOK then begin
                            TestTypes.GetRecord(TestType);
                            rEq.SetRange(Type, rEq.Type::Resource);
                            if rEq.FindSet then begin
                                repeat
                                    rEqEntry.SetRange("Equipment No.", rEq."Equipment No.");
                                    rEqEntry.SetRange("Entry Type", rEqEntry."Entry Type"::test);
                                    rEqEntry.SetRange("Test Type", TestType.Code);
                                    if not rEqEntry.FindFirst then
                                        rEq.Mark(true);
                                until rEq.Next = 0;

                                rEq.MarkedOnly(true);
                                if rEq.FindFirst then begin
                                    EqList.SetRecord(rEq);
                                    EqList.SetTableView(rEq);
                                    EqList.RunModal;
                                end;
                            end;
                        end;
                    end;
                }
            }
            group(Setup)
            {
                Caption = 'Setup';
                action("Test Types")
                {
                    Caption = 'Test Types';
                    Image = TaskQualityMeasure;
                    Promoted = false;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = "Report";
                    RunObject = Page "HISEquipment Test Types";
                }
                action(Categories)
                {
                    Caption = 'Categories';
                    Image = Hierarchy;
                    RunObject = Page "HISEquipment Category List";
                    RunPageView = SORTING(Code)
                                  ORDER(Ascending);
                }
                action("Spare Parts")
                {
                    Caption = 'Spare Parts';
                    Image = ExtendedDataEntry;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = "Report";
                    RunObject = Page "HISEquipment Spare Parts";
                    RunPageView = SORTING("No.", Code)
                                  WHERE("Equipment No." = CONST(0));
                }
                action("Copy Equipment")
                {
                    Caption = 'Copy Equipment';
                    Image = Copy;

                    trigger OnAction()
                    var
                        ConfCopyEq: Label 'Do you want to Copy %1 %2 to a new ID?';
                    begin
                        if Confirm(ConfCopyEq, true, Rec."Equipment No.", Rec.Description) then
                            Rec.CopyEquipment(Rec);
                    end;
                }
            }
            group("Action")
            {
                Caption = 'Action';
                action("Assign Car")
                {
                    Caption = 'Assign Car';
                    Image = Receipt;

                    trigger OnAction()
                    var
                        DimVal: Record "Dimension Value";
                        ipDimVal: Page "Dimension Values";
                        irEq: Record HISEquipment;
                    begin
                        ipDimVal.LookupMode(true);
                        DimVal.SetRange("Dimension Code", 'KFZ');
                        ipDimVal.SetTableView(DimVal);
                        if ipDimVal.RunModal = ACTION::LookupOK then
                            ipDimVal.GetRecord(DimVal)
                        else
                            exit;

                        CurrPage.SetSelectionFilter(irEq);
                        if irEq.FindSet(true) then
                            if Confirm('Möchten Sie wirklich für %1 Datensätze den Aufbewahrungsort auf KFZ %2 setzen?', true, irEq.Count, DimVal.Code) then
                                repeat
                                    irEq.Validate("Assigned to Vehicle", DimVal.Code);
                                    irEq.Modify;
                                until irEq.Next = 0;
                    end;
                }
                action("Assign Responsible")
                {
                    Caption = 'Assign Responsible';
                    Image = PersonInCharge;

                    trigger OnAction()
                    var
                        irRes: Record Resource;
                        ipResList: Page "Resource List";
                        irEq: Record HISEquipment;
                    begin
                        ipResList.LookupMode(true);
                        if ipResList.RunModal = ACTION::LookupOK then
                            ipResList.GetRecord(irRes)
                        else
                            exit;

                        CurrPage.SetSelectionFilter(irEq);
                        if irEq.FindSet(true) then
                            if Confirm('Möchten Sie wirklich für %1 Datensätze die Ressource auf %2 setzen?', true, irEq.Count, irRes."No.") then
                                repeat
                                    irEq.Validate(Responsible, irRes."No.");
                                    irEq.Modify;
                                until irEq.Next = 0;
                    end;
                }
                action("Hand-Over Protocol")
                {
                    Caption = 'Handover Protocol';
                    Image = PrintAcknowledgement;

                    trigger OnAction()
                    var
                        rpHandOver: Report "HISEquipment Handover Protocol";
                        irEq: Record HISEquipment;
                    begin
                        irEq.SetRange("Equipment No.", Rec."Equipment No.");
                        rpHandOver.SetTableView(irEq);
                        rpHandOver.RunModal;
                    end;
                }
                action(Inventory)
                {
                    Caption = 'Inventory per Resource';
                    Image = PrintChecklistReport;

                    trigger OnAction()
                    var
                        rpEqRes: Report "HISEquipment per Resource";
                        irRes: Record Resource;
                    begin
                        irRes.SetRange("No.", Rec.Responsible);
                        rpEqRes.SetTableView(irRes);
                        rpEqRes.RunModal;
                    end;
                }
                action("Update Contract Run Time")
                {
                    Caption = 'Update Contract Run Time';
                    Image = UntrackedQuantity;

                    trigger OnAction()
                    var
                        rEq: Record HISEquipment;
                        Diff: Integer;
                    begin
                        UpdateContractRunTime;
                    end;
                }
            }
        }
    }

    trigger OnInit()
    begin
        UserSetup.Get(UserId);
        if (not UserSetup."HISEquipment Admin") then begin
            Rec.FilterGroup(2);
            if (not UserSetup."HISAllow Equipment License") and (not UserSetup."HISAllow Equipment OccSafety") then
                Rec.SetFilter(Type, '<>%1&<>%2', Rec.Type::License, Rec.Type::"Occupational safety")
            else
                if (not UserSetup."HISAllow Equipment License") then
                    Rec.SetFilter(Type, '<>%1', Rec.Type::License);
            if (not UserSetup."HISAllow Equipment OccSafety") then
                Rec.SetFilter(Type, '<>%1', Rec.Type::"Occupational safety");
            Rec.FilterGroup(0);
        end;
    end;

    trigger OnOpenPage()
    begin
        Rec.SetDateFilter;
        //UpdateContractRunTime;
    end;

    var
        UserSetup: Record "User Setup";
        ErrTestTypeExists: Label 'Test %1 already exists.';
        ErrResourceIsResponsible: Label 'Resource %1 is already responsible.';
        ErrTypeResource: Label 'Type Resource is not allowed for %1.';
        ErrOrderLineExists: Label 'Order Line %1 %2 already exists.';
        ConfTextScrapped: Label 'All open Test Entries of %1 Equipments will be closed. Dou you want to continue?';
        ConfCopyEq: Label 'Do you want to Copy %1 %2 to a new ID?';

    local procedure GetNextTestType(): Code[20]
    var
        rEqEntry: Record "HISEquipment Check Entry";
    begin
        rEqEntry.SetCurrentKey(Date);
        rEqEntry.SetRange("Equipment No.", Rec."Equipment No.");
        rEqEntry.SetRange("Entry Type", rEqEntry."Entry Type"::test);
        rEqEntry.SetRange(Open, true);
        if rEqEntry.FindFirst then
            exit(rEqEntry."Test Type")
        else
            exit('');
    end;

    local procedure UpdateContractRunTime()
    var
        rEq: Record HISEquipment;
        Diff: Integer;
    begin
        rEq.SetFilter("Contract Begin Date", '<>%1', 0D);
        if rEq.FindSet(true) then
            repeat
                Diff := Today - rEq."Contract Begin Date";
                if Diff > 0 then
                    rEq."Contract running Time" := Diff / 30
                else
                    rEq."Contract running Time" := 0;
                rEq.Modify;
            until rEq.Next = 0;
    end;
}

#pragma implicitwith restore

