page 50030 "HISEquipment List"
{
    ApplicationArea = All;
    Caption = 'Equipment List';
    CardPageId = "HISEquipment Card";
    DeleteAllowed = false;
    Editable = true;
    InsertAllowed = false;
    ModifyAllowed = true;
    PageType = List;
    SourceTable = HISEquipment;
    SourceTableView = sorting("Equipment No.");
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(RepeaterCtrl)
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
                field(HISGetNextTestType; GetNextTestType())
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
        area(Navigation)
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

                        trigger OnAction()
                        var
                            FixedAsset: Record "Fixed Asset";
                            FixedAssetList: Page "Fixed Asset List";
                        begin
                            FixedAssetList.LookupMode(true);
                            if FixedAssetList.RunModal() = Action::LookupOK then begin
                                FixedAssetList.GetRecord(FixedAsset);
                                Rec.InsertFromFixedAsset(FixedAsset);
                            end;
                        end;
                    }
                    action("Choose Resource")
                    {
                        Caption = 'New Resource';
                        Image = Resource;
                        Promoted = false;

                        trigger OnAction()
                        var
                            Resource: Record Resource;
                            ResourceList: Page "Resource List";
                        begin
                            ResourceList.LookupMode(true);
                            if ResourceList.RunModal() = Action::LookupOK then begin
                                ResourceList.GetRecord(Resource);
                                Rec.InsertFromResource(Resource);
                            end;
                        end;
                    }
                    action("Choose Dimension")
                    {
                        Caption = 'New Dimension';
                        Image = Dimensions;
                        Promoted = false;

                        trigger OnAction()
                        var
                            DimensionValue: Record "Dimension Value";
                            DimensionValueList: Page "Dimension Value List";
                        begin
                            DimensionValueList.LookupMode(true);
                            if DimensionValueList.RunModal() = Action::LookupOK then begin
                                DimensionValueList.GetRecord(DimensionValue);
                                Rec.InsertFromDimension(DimensionValue);
                            end;
                        end;
                    }
                    action("Choose Post. Purch.-Invoice")
                    {
                        Caption = 'New from Post. Purch.-Invoice';
                        Image = NewInvoice;
                        Promoted = false;

                        trigger OnAction()
                        var
                            PurchInvLine: Record "Purch. Inv. Line";
                            PurchInvLinesList: Page "Posted Purchase Invoice Lines";
                        begin
                            PurchInvLinesList.LookupMode(true);
                            if PurchInvLinesList.RunModal() = Action::LookupOK then begin
                                PurchInvLinesList.GetRecord(PurchInvLine);
                                Rec.InsertFromPurchInv(PurchInvLine);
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
                            PurchaseLine: Record "Purchase Line";
                            PurchaseListines: Page "Purchase Lines";
                        begin
                            PurchaseLine.SetRange("Document Type", PurchaseLine."Document Type"::Order);
                            PurchaseListines.SetTableView(PurchaseLine);
                            PurchaseListines.LookupMode(true);
                            if PurchaseListines.RunModal() = Action::LookupOK then begin
                                PurchaseListines.GetRecord(PurchaseLine);
                                Rec.InsertFromPurchOrder(PurchaseLine);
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
                            PurchaseLineArchive: Record "Purchase Line Archive";
                            ArchivedPurchaseOrderLinesList: Page "HISArch. Purch. Order Lines";
                        begin
                            PurchaseLineArchive.SetRange("Document Type", PurchaseLineArchive."Document Type"::Order);
                            ArchivedPurchaseOrderLinesList.SetTableView(PurchaseLineArchive);
                            ArchivedPurchaseOrderLinesList.LookupMode(true);
                            if ArchivedPurchaseOrderLinesList.RunModal() = Action::LookupOK then begin
                                ArchivedPurchaseOrderLinesList.GetRecord(PurchaseLineArchive);
                                Rec.InsertFromArchPurchOrder(PurchaseLineArchive);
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
                        Equipment: Record HISEquipment;
                        EquipmentCheckEntry: Record "HISEquipment Check Entry";
                        EquipmentTestType: Record "HISEquipment Test Type";
                        EquipmentTestTypeList: Page "HISEquipment Test Types";
                    begin
                        CurrPage.SetSelectionFilter(Equipment);
                        if Equipment.FindSet() then begin
                            EquipmentTestType.SetFilter(Type, '%1|%2', Rec.Type, EquipmentTestType.Type::Empty);
                            EquipmentTestTypeList.SetTableView(EquipmentTestType);
                            EquipmentTestTypeList.LookupMode(true);
                            if EquipmentTestTypeList.RunModal() = Action::LookupOK then begin
                                EquipmentTestTypeList.GetRecord(EquipmentTestType);
                                repeat
                                    EquipmentCheckEntry.SetRange("Equipment No.", Equipment."Equipment No.");
                                    EquipmentCheckEntry.SetRange("Test Type", EquipmentTestType.Code);
                                    if not EquipmentCheckEntry.FindFirst() then begin
                                        EquipmentCheckEntry.Reset();
                                        EquipmentCheckEntry.Init();
                                        EquipmentCheckEntry."Equipment No." := Equipment."Equipment No.";
                                        EquipmentCheckEntry."Entry Type" := EquipmentCheckEntry."Entry Type"::Test;
                                        EquipmentCheckEntry."Entry Date" := Today;
                                        EquipmentCheckEntry.Date := Today;
                                        EquipmentCheckEntry."Test Type" := EquipmentTestType.Code;
                                        EquipmentCheckEntry.Open := true;
#pragma warning disable AA0139        
                                        EquipmentCheckEntry."User ID" := UserId;
#pragma warning restore AA0139                                        
                                        EquipmentCheckEntry."Internal Test" := EquipmentTestType."Internal Test";
                                        EquipmentCheckEntry."Test Responsibility" := EquipmentTestType."Test Responsibility";
                                        if EquipmentCheckEntry."Test Responsibility" = '' then
                                            EquipmentCheckEntry."Test Responsibility" := Equipment."Test Responsibility";
                                        EquipmentCheckEntry.Insert(true);
                                        if (EquipmentTestType."Test Mandatory") and (Equipment."Test Mandatory" = false) then begin
                                            Equipment."Test Mandatory" := true;
                                            Equipment.Modify();
                                        end;
                                    end;
                                until Equipment.Next() = 0;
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
                        Equipment: Record HISEquipment;
                        EquipmentCheckEntry: Record "HISEquipment Check Entry";
                        Resource: Record Resource;
                        ResourceList: Page "Resource List";
                    begin
                        CurrPage.SetSelectionFilter(Equipment);
                        if Equipment.FindSet() then begin
                            ResourceList.LookupMode(true);
                            if ResourceList.RunModal() = Action::LookupOK then begin
                                ResourceList.GetRecord(Resource);

                                repeat
                                    if (Resource."No." = Equipment.Responsible) and (Equipment.Status = Equipment.Status::LoandedOut) then
                                        Error(ErrResourceIsResponsible, Resource."No.");
                                    if Equipment.Type = Equipment.Type::Resource then
                                        Error(ErrTypeResource, EquipmentCheckEntry."Entry Type"::Handover);

                                    Equipment.Validate(Responsible, Resource."No.");
                                until Equipment.Next() = 0;
                            end;
                        end;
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
                        Equipment: Record HISEquipment;
                        EquipmentCheckEntry: Record "HISEquipment Check Entry";
                    begin
                        CurrPage.SetSelectionFilter(Equipment);
                        if Equipment.FindSet() then
                            repeat
                                if Equipment.Type = Equipment.Type::Resource then
                                    Error(ErrTypeResource, EquipmentCheckEntry."Entry Type"::Repair);
                                EquipmentCheckEntry.Init();
                                EquipmentCheckEntry."Equipment No." := Equipment."Equipment No.";
                                EquipmentCheckEntry."Entry Type" := EquipmentCheckEntry."Entry Type"::Repair;
                                EquipmentCheckEntry."Entry Date" := Today;
                                EquipmentCheckEntry.Date := Today;
#pragma warning disable AA0139        
                                EquipmentCheckEntry."User ID" := UserId;
#pragma warning restore AA0139                                
                                EquipmentCheckEntry.Insert();
                                Equipment.Status_old := Equipment.Status_old::"under repair";
                                Equipment.Status := Equipment.Status::UnderRepair;
                                Equipment.Modify();
                            until Equipment.Next() = 0;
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
                        Equipment: Record HISEquipment;
                        EquipmentCheckEntry: Record "HISEquipment Check Entry";
                    begin
                        CurrPage.SetSelectionFilter(Equipment);
                        if not Confirm(ConfTextScrapped, false, Equipment.Count) then
                            exit;
                        if Equipment.FindSet() then
                            repeat
                                if Rec.Type = Rec.Type::Resource then
                                    Error(ErrTypeResource, EquipmentCheckEntry."Entry Type"::Scrapped);
                                EquipmentCheckEntry.Init();
                                EquipmentCheckEntry."Equipment No." := Equipment."Equipment No.";
                                EquipmentCheckEntry."Entry Type" := EquipmentCheckEntry."Entry Type"::Scrapped;
                                EquipmentCheckEntry."Entry Date" := Today;
                                EquipmentCheckEntry.Date := Today;
#pragma warning disable AA0139        
                                EquipmentCheckEntry."User ID" := UserId;
#pragma warning restore AA0139                                
                                EquipmentCheckEntry.Insert();
                                EquipmentCheckEntry.Reset();
                                EquipmentCheckEntry.SetRange("Equipment No.", Equipment."Equipment No.");
                                EquipmentCheckEntry.SetRange(Open, true);
                                EquipmentCheckEntry.ModifyAll(Open, false);
                                Equipment.Responsible := '';
                                Equipment."Responsible Name" := '';
                                Equipment."Responsible from" := 0D;
                                Equipment."Responsible to" := 0D;
                                Equipment.Status_old := Equipment.Status_old::scrapped;
                                Equipment.Status := Equipment.Status::Blocked;
                                Equipment."Block Reason" := Equipment."Block Reason"::disposed;
                                Equipment.Modify();
                            until Equipment.Next() = 0;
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
                        Equipment: Record HISEquipment;
                        EquipmentCheckEntry: Record "HISEquipment Check Entry";
                        Location: Record Location;
                        Resource: Record Resource;
                        LocationList: Page "Location List";
                    begin
                        CurrPage.SetSelectionFilter(Equipment);
                        if Equipment.FindSet() then begin
                            LocationList.LookupMode(true);
                            if LocationList.RunModal() = Action::LookupOK then begin
                                LocationList.GetRecord(Location);
                                Location.CalcFields("HISResponsible Name", "HISWhse. Clerk Name");
                                repeat
                                    if Equipment.Type = Equipment.Type::Resource then
                                        Error(ErrTypeResource, EquipmentCheckEntry."Entry Type"::Return);

                                    EquipmentCheckEntry.Init();
                                    EquipmentCheckEntry."Equipment No." := Equipment."Equipment No.";
                                    EquipmentCheckEntry."Entry Type" := EquipmentCheckEntry."Entry Type"::Return;
                                    EquipmentCheckEntry."Entry Date" := Today;
                                    EquipmentCheckEntry.Date := Today;
#pragma warning disable AA0139        
                                    EquipmentCheckEntry."User ID" := UserId;
#pragma warning restore AA0139                                    
                                    EquipmentCheckEntry."Handover to Resource No." := Location."HISWhse. Clerk No.";
                                    EquipmentCheckEntry."Handover to Resouce Name" := Location."HISWhse. Clerk Name";
                                    EquipmentCheckEntry."Location Code" := Location.Code;
                                    EquipmentCheckEntry.Insert();
                                    Equipment.Status_old := 0;
                                    Equipment.Status := Equipment.Status::Ready;
                                    Equipment."Block Reason" := Equipment."Block Reason"::Empty;
                                    Equipment."Location Code" := Location.Code;
                                    Equipment.Responsible := Location."HISWhse. Clerk No.";
                                    if Resource.Get(Rec.Responsible) then
                                        Equipment."Responsible Name" := Resource.Name
                                    else
                                        Equipment."Responsible Name" := '';
                                    Equipment."Responsible from" := WorkDate();
                                    Equipment."Responsible to" := 0D;
                                    Equipment.Modify();
                                until Equipment.Next() = 0;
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
                        Equipment: Record HISEquipment;
                        EquipmentCheckEntry: Record "HISEquipment Check Entry";
                    begin
                        CurrPage.SetSelectionFilter(Equipment);
                        if Equipment.FindSet() then
                            repeat
                                if Equipment.Type = Equipment.Type::Resource then
                                    Error(ErrTypeResource, EquipmentCheckEntry."Entry Type"::Return);
                                EquipmentCheckEntry.Init();
                                EquipmentCheckEntry."Equipment No." := Equipment."Equipment No.";
                                EquipmentCheckEntry."Entry Type" := EquipmentCheckEntry."Entry Type"::Return;
                                EquipmentCheckEntry."Entry Date" := Today;
                                EquipmentCheckEntry.Date := Today;
#pragma warning disable AA0139        
                                EquipmentCheckEntry."User ID" := UserId;
#pragma warning restore AA0139                                
                                EquipmentCheckEntry."Handover to Resource No." := '';
                                EquipmentCheckEntry."Handover to Resouce Name" := '';
                                EquipmentCheckEntry."Location Code" := '';
                                EquipmentCheckEntry.Insert();
                                Equipment.Status_old := 0;
                                Equipment.Status := Equipment.Status::Blocked;
                                Equipment."Block Reason" := Equipment."Block Reason"::"back to owner";
                                Equipment."Responsible from" := 0D;
                                Equipment."Responsible to" := 0D;
                                Equipment.Modify();
                            until Equipment.Next() = 0;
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
                    RunObject = page "HISEquipment Card";
                    RunPageOnRec = true;
                }
                action("Excel Export/Import")
                {
                    Caption = 'Excel Export/Import';
                    Image = Excel;
                    trigger OnAction()
                    var
                        ExcelMappingHeader: Record "HISExcel Mapping Header";
                    begin
                        ExcelMappingHeader.RunExcelDefinition(Page::"HISEquipment Card");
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
                        EquipmentCheckEntry: Record "HISEquipment Check Entry";
                        EquipmentEntryList: Page "HISEquipment Entry List";
                    begin
                        EquipmentCheckEntry.SetCurrentKey(Date);
                        EquipmentCheckEntry.SetRange(Open, true);
                        EquipmentEntryList.SetTableView(EquipmentCheckEntry);
                        EquipmentEntryList.RunModal();
                    end;
                }
                action("Equipment Entries")
                {
                    Caption = 'Equipment Entries';
                    Image = EntriesList;
                    RunObject = page "HISEquipment Entry List";
                    RunPageLink = "Equipment No." = field("Equipment No.");
                    RunPageView = sorting("Equipment No.", "Entry No.")
                                  order(descending);
                }
                action("Who does not own Test Type ")
                {
                    Caption = 'Who does not own Test Type..';
                    Image = WorkCenterAbsence;

                    trigger OnAction()
                    var
                        Equipment: Record HISEquipment;
                        EquipmentCheckEntry: Record "HISEquipment Check Entry";
                        EquipmentTestType: Record "HISEquipment Test Type";
                        EquipmentList: Page "HISEquipment List";
                        EquipmentTestTypeList: Page "HISEquipment Test Types";
                    begin
                        EquipmentTestTypeList.LookupMode(true);
                        if EquipmentTestTypeList.RunModal() = Action::LookupOK then begin
                            EquipmentTestTypeList.GetRecord(EquipmentTestType);
                            Equipment.SetRange(Type, Equipment.Type::Resource);
                            if Equipment.FindSet() then begin
                                repeat
                                    EquipmentCheckEntry.SetRange("Equipment No.", Equipment."Equipment No.");
                                    EquipmentCheckEntry.SetRange("Entry Type", EquipmentCheckEntry."Entry Type"::Test);
                                    EquipmentCheckEntry.SetRange("Test Type", EquipmentTestType.Code);
                                    if not EquipmentCheckEntry.FindFirst() then
                                        Equipment.Mark(true);
                                until Equipment.Next() = 0;

                                Equipment.MarkedOnly(true);
                                if Equipment.FindFirst() then begin
                                    EquipmentList.SetRecord(Equipment);
                                    EquipmentList.SetTableView(Equipment);
                                    EquipmentList.RunModal();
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
                    RunObject = page "HISEquipment Test Types";
                }
                action(Categories)
                {
                    Caption = 'Categories';
                    Image = Hierarchy;
                    RunObject = page "HISEquipment Category List";
                    RunPageView = sorting(Code)
                                  order(ascending);
                }
                action("Spare Parts")
                {
                    Caption = 'Spare Parts';
                    Image = ExtendedDataEntry;
                    RunObject = page "HISEquipment Spare Parts";
                    RunPageView = sorting("No.", Code)
                                  where("Equipment No." = const(0));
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
                        DimensionValue: Record "Dimension Value";
                        Equipment: Record HISEquipment;
                        DimensionValueList: Page "Dimension Values";
                    begin
                        DimensionValueList.LookupMode(true);
                        DimensionValue.SetRange("Dimension Code", 'KFZ');
                        DimensionValueList.SetTableView(DimensionValue);
                        if DimensionValueList.RunModal() = Action::LookupOK then
                            DimensionValueList.GetRecord(DimensionValue)
                        else
                            exit;

                        CurrPage.SetSelectionFilter(Equipment);
                        if Equipment.FindSet(true) then
                            if Confirm('Möchten Sie wirklich für %1 Datensätze den Aufbewahrungsort auf KFZ %2 setzen?', true, Equipment.Count, DimensionValue.Code) then
                                repeat
                                    Equipment.Validate("Assigned to Vehicle", DimensionValue.Code);
                                    Equipment.Modify();
                                until Equipment.Next() = 0;
                    end;
                }
                action("Assign Responsible")
                {
                    Caption = 'Assign Responsible';
                    Image = PersonInCharge;

                    trigger OnAction()
                    var
                        Equipment: Record HISEquipment;
                        Resource: Record Resource;
                        ResourceList: Page "Resource List";
                    begin
                        ResourceList.LookupMode(true);
                        if ResourceList.RunModal() = Action::LookupOK then
                            ResourceList.GetRecord(Resource)
                        else
                            exit;

                        CurrPage.SetSelectionFilter(Equipment);
                        if Equipment.FindSet(true) then
                            if Confirm('Möchten Sie wirklich für %1 Datensätze die Ressource auf %2 setzen?', true, Equipment.Count, Resource."No.") then
                                repeat
                                    Equipment.Validate(Responsible, Resource."No.");
                                    Equipment.Modify();
                                until Equipment.Next() = 0;
                    end;
                }
                action("Hand-Over Protocol")
                {
                    Caption = 'Handover Protocol';
                    Image = PrintAcknowledgement;

                    trigger OnAction()
                    var
                        Equipment: Record HISEquipment;
                        EquipmentHadoverProtocol: Report "HISEquipment Handover Protocol";
                    begin
                        Equipment.SetRange("Equipment No.", Rec."Equipment No.");
                        EquipmentHadoverProtocol.SetTableView(Equipment);
                        EquipmentHadoverProtocol.RunModal();
                    end;
                }
                action(Inventory)
                {
                    Caption = 'Inventory per Resource';
                    Image = PrintChecklistReport;

                    trigger OnAction()
                    var
                        Resource: Record Resource;
                        EquipmentPerResource: Report "HISEquipment per Resource";
                    begin
                        Resource.SetRange("No.", Rec.Responsible);
                        EquipmentPerResource.SetTableView(Resource);
                        EquipmentPerResource.RunModal();
                    end;
                }
                action("Update Contract Run Time")
                {
                    Caption = 'Update Contract Run Time';
                    Image = UntrackedQuantity;

                    trigger OnAction()
                    begin
                        UpdateContractRunTime();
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
                Rec.SetFilter(Type, '<>%1&<>%2', Rec.Type::License, Rec.Type::"Occupational Safety")
            else
                if (not UserSetup."HISAllow Equipment License") then
                    Rec.SetFilter(Type, '<>%1', Rec.Type::License);
            if (not UserSetup."HISAllow Equipment OccSafety") then
                Rec.SetFilter(Type, '<>%1', Rec.Type::"Occupational Safety");
            Rec.FilterGroup(0);
        end;
    end;

    trigger OnOpenPage()
    begin
        Rec.SetDateFilter();
        //UpdateContractRunTime;
    end;

    var
        UserSetup: Record "User Setup";
        ConfTextScrapped: Label 'All open Test Entries of %1 Equipments will be closed. Dou you want to continue?';
        ErrResourceIsResponsible: Label 'Resource %1 is already responsible.';
        ErrTypeResource: Label 'Type Resource is not allowed for %1.';

    local procedure GetNextTestType(): Code[20]
    var
        EquipmentCheckEntry: Record "HISEquipment Check Entry";
    begin
        EquipmentCheckEntry.SetCurrentKey(Date);
        EquipmentCheckEntry.SetRange("Equipment No.", Rec."Equipment No.");
        EquipmentCheckEntry.SetRange("Entry Type", EquipmentCheckEntry."Entry Type"::Test);
        EquipmentCheckEntry.SetRange(Open, true);
        if EquipmentCheckEntry.FindFirst() then
            exit(EquipmentCheckEntry."Test Type")
        else
            exit('');
    end;

    local procedure UpdateContractRunTime()
    var
        Equipment: Record HISEquipment;
        Diff: Integer;
    begin
        Equipment.SetFilter("Contract Begin Date", '<>%1', 0D);
        if Equipment.FindSet(true) then
            repeat
                Diff := Today - Equipment."Contract Begin Date";
                if Diff > 0 then
                    Equipment."Contract running Time" := Diff / 30
                else
                    Equipment."Contract running Time" := 0;
                Equipment.Modify();
            until Equipment.Next() = 0;
    end;
}
