// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-06-23  AnMa    200189127   Zuweisung des Inventars auf Räume
page 50027 "HISEquipment Card"
{
    ApplicationArea = All;
    Caption = 'Equipment Card';
    PageType = Card;
    SourceTable = HISEquipment;
    SourceTableView = sorting("Equipment No.")
                      order(ascending);
    UsageCategory = None;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("Equipment No."; Rec."Equipment No.")
                {
                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field(Type; Rec.Type)
                {
                    trigger OnValidate()
                    begin
                        UserSetup.Get(UserId);
                        if (not UserSetup."HISEquipment Admin") then begin
                            if Rec.Type = Enum::HISEquipmentType::"Occupational Safety" then
                                UserSetup.TestField("HISAllow Equipment OccSafety", true);
                            if Rec.Type = Enum::HISEquipmentType::License then
                                UserSetup.TestField("HISAllow Equipment License", true);
                        end;

                        ShowDimCode := Rec.Type = Enum::HISEquipmentType::Dimension;

                        EditEquipment := not (Rec.Type in [Enum::HISEquipmentType::Resource, Enum::HISEquipmentType::Document]);

                        CurrPage.Update();
                    end;
                }
                field(Description; Rec.Description) { }
                group(Control50096)
                {
                    ShowCaption = false;
                    Visible = ShowDocFields;
                    field(Responsible_Doc; Rec.Responsible)
                    {
                        Editable = EditEquipment;

                        trigger OnValidate()
                        begin
                            CurrPage.Update();
                        end;
                    }
                    field("Responsible Name_Doc"; Rec."Responsible Name") { }
                }
                group(Control50095)
                {
                    ShowCaption = false;
                    Visible = ShowDocFields;
                    field("Auto Resource Insert"; Rec."Auto Resource Insert")
                    {
                        Importance = Additional;
                    }
                }
                group(Control50093)
                {
                    Enabled = Rec.Type <> Enum::HISEquipmentType::Document;
                    ShowCaption = false;
                    Visible = Rec.Type <> Enum::HISEquipmentType::Document;
                    field("Dimension Code"; Rec."Dimension Code")
                    {
                        Editable = ShowDimCode;
                        Enabled = Rec.Type <> Enum::HISEquipmentType::Document;
                        Visible = Rec.Type <> Enum::HISEquipmentType::Document;
                    }
                    field("No."; Rec."No.")
                    {
                        Enabled = Rec.Type <> Enum::HISEquipmentType::Document;
                        Visible = Rec.Type <> Enum::HISEquipmentType::Document;
                    }
                }
                group(Control50101)
                {
                    Enabled = Rec.Type <> Enum::HISEquipmentType::Document;
                    ShowCaption = false;
                    Visible = Rec.Type <> Enum::HISEquipmentType::Document;
                    field("Vendor No."; Rec."Vendor No.")
                    {
                        Enabled = Rec.Type <> Enum::HISEquipmentType::Document;
                        Visible = Rec.Type <> Enum::HISEquipmentType::Document;

                        trigger OnValidate()
                        begin
                            CurrPage.Update();
                        end;
                    }
                    field("Vendor Name"; Rec."Vendor Name")
                    {
                        Enabled = Rec.Type <> Enum::HISEquipmentType::Document;
                        Visible = Rec.Type <> Enum::HISEquipmentType::Document;
                    }
                    field("Tool Type"; Rec."Tool Type")
                    {
                        Editable = EditEquipment;
                        Enabled = Rec.Type <> Enum::HISEquipmentType::Document;
                        Visible = Rec.Type <> Enum::HISEquipmentType::Document;
                    }
                    field(Model; Rec.Model)
                    {
                        Editable = EditEquipment;
                        Enabled = Rec.Type <> Enum::HISEquipmentType::Document;
                        Importance = Additional;
                        Visible = Rec.Type <> Enum::HISEquipmentType::Document;
                    }
                    field(Manufacturer; Rec.Manufacturer)
                    {
                        Editable = EditEquipment;
                        Enabled = Rec.Type <> Enum::HISEquipmentType::Document;
                        Importance = Additional;
                        Visible = Rec.Type <> Enum::HISEquipmentType::Document;
                    }
                    field("Serial No. Manufacturer"; Rec."Serial No. Manufacturer")
                    {
                        Editable = EditEquipment;
                        Enabled = Rec.Type <> Enum::HISEquipmentType::Document;
                        Importance = Additional;
                        Visible = Rec.Type <> Enum::HISEquipmentType::Document;
                    }
                    field("Serial No."; Rec."Serial No.")
                    {
                        Editable = EditEquipment;
                        Enabled = Rec.Type <> Enum::HISEquipmentType::Document;
                        Visible = Rec.Type <> Enum::HISEquipmentType::Document;
                    }
                    field("Category Code"; Rec."Category Code")
                    {
                        trigger OnValidate()
                        begin
                            CurrPage.Update();
                        end;
                    }
                    field("Category Description"; Rec."Category Description")
                    {
                        Editable = false;
                    }
                }
                group(Control50087)
                {
                    Enabled = Rec.Type <> Enum::HISEquipmentType::Document;
                    ShowCaption = false;
                    Visible = Rec.Type <> Enum::HISEquipmentType::Document;
                    field("Item Category Code"; Rec."Item Category Code") { }
                    field("Item Category Description"; Rec."Item Category Description") { }
                    field("Product Group Code"; Rec."Product Group Code") { }
                    field("Product Group Description"; Rec."Product Group Description") { }
                    field(Accessories; Rec.Accessories)
                    {
                        Editable = EditEquipment;
                        Enabled = Rec.Type <> Enum::HISEquipmentType::Document;
                        Importance = Additional;
                        MultiLine = true;
                        Visible = Rec.Type <> Enum::HISEquipmentType::Document;
                    }
                    field("Acquisition date"; Rec."Acquisition date")
                    {
                        Editable = EditEquipment;
                        Enabled = Rec.Type <> Enum::HISEquipmentType::Document;
                        Visible = Rec.Type <> Enum::HISEquipmentType::Document;
                    }
                    field("Purchase Price"; Rec."Purchase Price")
                    {
                        Enabled = Rec.Type <> Enum::HISEquipmentType::Document;
                        Visible = Rec.Type <> Enum::HISEquipmentType::Document;
                    }
                    field("Only internal use"; Rec."Only internal use")
                    {
                        Editable = EditEquipment;
                        Enabled = Rec.Type <> Enum::HISEquipmentType::Document;
                        Importance = Additional;
                        Visible = Rec.Type <> Enum::HISEquipmentType::Document;
                    }
                    field("Belongs to Equipment No."; Rec."Belongs to Equipment No.")
                    {
                        Enabled = Rec.Type <> Enum::HISEquipmentType::Document;
                        Visible = Rec.Type <> Enum::HISEquipmentType::Document;
                    }
                    field(Status_old; Rec.Status_old)
                    {
                        Editable = EditEquipment;
                    }
                    field(Status; Rec.Status)
                    {
                        Editable = EditEquipment;
                    }
                    field("Block Reason"; Rec."Block Reason")
                    {
                        Editable = EditEquipment;
                    }
                }
                group("occupational safety")
                {
                    Caption = 'Occupational Safety';
                    Enabled = ShowASI;
                    Visible = ShowASI;
                    field("Resource Name"; Rec."Resource Name") { }
                    field("Birth Date"; Rec."Birth Date") { }
                    field("Resource blocked"; Rec."Resource blocked") { }
                    field("Area"; Rec.Area) { }
                    field(Site; Rec.Site) { }
                    field("Agiles Substitute No."; Rec."Agiles Substitute No.") { }
                    // field("Agiles Substitute Name"; "Agiles Substitute Name")
                    // {
                    // }
                }
            }
            group("Test and Responsibility")
            {
                Caption = 'Test and Responsibility';
                Visible = Rec.Type <> Enum::HISEquipmentType::Document;
                field("Test Mandatory"; Rec."Test Mandatory") { }
                field("Test Overdue"; Rec."Test Overdue") { }
                field("Internal Test"; Rec."Internal Test") { }
                field("Test Responsibility"; Rec."Test Responsibility") { }
                field("Latest Test Date"; Rec."Latest Test Date") { }
                field("Latest Test Result"; Rec."Latest Test Result") { }
                field("Next Test Date"; Rec."Next Test Date") { }
                field(GetNextTestType; HISGetNextTestType())
                {
                    Caption = 'Next Test Type';
                    Editable = false;
                }
                field(Region; Rec.Region)
                {
                    Importance = Additional;
                }
                field(Repository; Rec.Repository)
                {
                    Editable = EditEquipment;
                    Importance = Additional;
                }
                field("Assigned to Vehicle"; Rec."Assigned to Vehicle")
                {
                    AssistEdit = true;
                    Importance = Additional;

                    trigger OnAssistEdit()
                    var
                        rEquipment: Record HISEquipment;
                        fEquipmentList: Page "HISEquipment List";
                    begin
                        if Rec."Assigned to Vehicle" = '' then
                            exit;
                        rEquipment.SetRange("Assigned to Vehicle", Rec."Assigned to Vehicle");
                        rEquipment.SetFilter(Status, '<>%1', rEquipment.Status::Blocked);
                        fEquipmentList.SetTableView(rEquipment);
                        fEquipmentList.RunModal();
                    end;
                }
                field(PrivateUse; rec."Private Use")
                {
                    ApplicationArea = All;
                    Importance = Additional;
                }
                field("Location Code"; Rec."Location Code") { }
                field(Responsible; Rec.Responsible)
                {
                    Editable = EditEquipment;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Responsible Name"; Rec."Responsible Name") { }
                field("Responsible from"; Rec."Responsible from")
                {
                    Editable = EditEquipment;
                    Importance = Additional;
                }
                field("Responsible to"; Rec."Responsible to")
                {
                    Editable = EditEquipment;
                    Importance = Additional;
                }
                field("Cost Center Code"; Rec."Cost Center Code")
                {
                    Editable = false;
                }
                field("Guarantee Range"; Rec."Guarantee Range") { }
                field("Guarantee Ending Date"; Rec."Guarantee Ending Date") { }
            }
            group(Relations)
            {
                Caption = 'Relations';
                Enabled = Rec.Type <> Enum::HISEquipmentType::Document;
                Visible = Rec.Type <> Enum::HISEquipmentType::Document;
                field("Order No."; Rec."Order No.")
                {
                    AssistEdit = true;

                    trigger OnAssistEdit()
                    var
                        PurchaseHeader: Record "Purchase Header";
                        PurchaseHeaderArchive: Record "Purchase Header Archive";
                        PurchaseOrder: Page "Purchase Order";
                        PurchaseOrderArchive: Page "Purchase Order Archive";
                    begin
                        if PurchaseHeader.Get(PurchaseHeader."Document Type"::Order, Rec."Order No.") then begin
                            PurchaseOrder.SetRecord(PurchaseHeader);
                            PurchaseOrder.RunModal();
                        end else begin
                            PurchaseHeaderArchive.SetRange("Document Type", PurchaseHeaderArchive."Document Type"::Order);
                            PurchaseHeaderArchive.SetRange("No.", Rec."Order No.");
                            if PurchaseHeaderArchive.FindLast() then begin
                                PurchaseOrderArchive.SetRecord(PurchaseHeaderArchive);
                                PurchaseOrderArchive.RunModal();
                            end;
                        end;
                    end;
                }
                field("Order Line No."; Rec."Order Line No.") { }
                field("Posted Purchase Invoice No."; Rec."Posted Purchase Invoice No.")
                {
                    AssistEdit = true;

                    trigger OnAssistEdit()
                    var
                        PurchInvHeader: Record "Purch. Inv. Header";
                        PostedPurchaseInvoice: Page "Posted Purchase Invoice";
                    begin
                        if PurchInvHeader.Get(Rec."Posted Purchase Invoice No.") then begin
                            PostedPurchaseInvoice.SetRecord(PurchInvHeader);
                            PostedPurchaseInvoice.RunModal();
                        end;
                    end;
                }
                field("Posted Purch. Invoice Line No."; Rec."Posted Purch. Invoice Line No.") { }
                field("Insert Date"; Rec."Insert Date")
                {
                    Editable = false;
                    Importance = Additional;
                }
                field("Insert UserID"; Rec."Insert UserID")
                {
                    Editable = false;
                    Importance = Additional;
                }
                field("Last Modified"; Rec."Last Modified")
                {
                    Editable = false;
                    Importance = Additional;
                }
                field("Last Modified UserID"; Rec."Last Modified UserID")
                {
                    Editable = false;
                    Importance = Additional;
                }
            }
            group(Contract)
            {
                Caption = 'Contract';
                field("Contract No."; Rec."Contract No.") { }
                field("Contract monthly rate"; Rec."Contract monthly rate") { }
                field("Contract Begin Date"; Rec."Contract Begin Date") { }
                field("Contract Ending Date"; Rec."Contract Ending Date") { }
                field("Contract actual Ending Date"; Rec."Contract actual Ending Date") { }
                field("Contract Latest Termination"; Rec."Contract Latest Termination") { }
                field("Contract Latest Term. Date"; Rec."Contract Latest Term. Date") { }
                field("Contract running Time"; Rec."Contract running Time") { }
                field("Contractual Performance"; Rec."Contractual Performance") { }
                field("Contractual Performance UoM"; Rec."Contractual Performance UoM") { }
                field("Contract total running Time"; Rec."Contract total running Time") { }
                field("Contract Gross List Price"; Rec."Contract Gross List Price") { }
                field("Contract First Registr. Date"; Rec."Contract First Registr. Date") { }
                field("Contract Successor necessary"; Rec."Contract Successor necessary") { }
                field("Order Successor to"; Rec."Order Successor to") { }
                field("Succsessor ordered"; Rec."Succsessor ordered") { }
                field("Successor Equipment No."; Rec."Successor Equipment No.") { }
                field("Job No."; Rec."Job No.") { }
                field("User Group"; Rec."User Group") { }
                field("Reduced Values"; Rec."Reduced Values") { }
                field("Contract Comment"; Rec."Contract Comment")
                {
                    MultiLine = true;
                }
                field("Contract km at Handover"; Rec."Contract km at Handover") { }
                field("Contract km upon Return"; Rec."Contract km upon Return") { }
            }
            part("Equipment Entry SubPage"; "HISEquipment Entry SubPage")
            {
                Caption = 'Equipment Entry';
                Editable = ShowEntries;
                Enabled = ShowEntries;
                ShowFilter = false;
                SubPageLink = "Equipment No." = field("Equipment No.");
                SubPageView = sorting("Equipment No.", "Entry No.")
                              order(descending);
                UpdatePropagation = SubPart;
                Visible = ShowEntries;
            }
            part(EquipmentSparePartsSub; "HISEquipment Spare Parts Sub")
            {
                Caption = 'SpareParts';
                Enabled = Rec.Type <> Enum::HISEquipmentType::Document;
                SubPageLink = "No." = field("Equipment No.");
                SubPageView = sorting("No.", Code);
                Visible = Rec.Type <> Enum::HISEquipmentType::Document;
            }
            group(Control50107)
            {
                ShowCaption = false;
#pragma warning disable AW0009
                field(Picture; Rec.Picture)
#pragma warning restore AW0009
                {
                    Caption = 'Picture';
                    Enabled = Rec.Type <> Enum::HISEquipmentType::Document;
                    Importance = Standard;
                    Visible = Rec.Type <> Enum::HISEquipmentType::Document;
                }
            }
        }
        area(FactBoxes)
        {
            part(DocumentFilesFactbox; "CDC Document Files Factbox") { }
            part(KVSDMSDocuments; KVSDMSDocumentsFactbox) { }
            systempart(Links; Links)
            {
                Visible = false;
            }
            systempart(Notes; Notes) { }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(NewEquipment)
            {
                Caption = 'New Equipment';
                Enabled = Rec.Type <> Enum::HISEquipmentType::Document;
                Image = ProductDesign;
                Visible = Rec.Type <> Enum::HISEquipmentType::Document;
                group(CreateFrom)
                {
                    Caption = 'Create from';
                    Image = Setup;
                    action(ChooseFixedAsset)
                    {
                        Caption = 'New Fixed Asset';
                        Image = FixedAssets;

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
                    action(ChooseResource)
                    {
                        Caption = 'New Resource';
                        Image = Resource;

                        trigger OnAction()
                        var
                            rResource: Record Resource;
                            fResource: Page "Resource List";
                        begin
                            fResource.LookupMode(true);
                            if fResource.RunModal() = Action::LookupOK then begin
                                fResource.GetRecord(rResource);
                                Rec.InsertFromResource(rResource);
                            end;
                        end;
                    }
                    action(ChooseDimension)
                    {
                        Caption = 'New Dimension';
                        Image = Dimensions;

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
                    action(ChoosePostPurchInvoice)
                    {
                        Caption = 'New from Post. Purch.-Invoice';
                        Image = NewInvoice;

                        trigger OnAction()
                        var
                            PurchInvLine: Record "Purch. Inv. Line";
                            PostedPurchaseInvoiceLines: Page "Posted Purchase Invoice Lines";
                        begin
                            PostedPurchaseInvoiceLines.LookupMode(true);
                            if PostedPurchaseInvoiceLines.RunModal() = Action::LookupOK then begin
                                PostedPurchaseInvoiceLines.GetRecord(PurchInvLine);
                                Rec.InsertFromPurchInv(PurchInvLine);
                            end;
                        end;
                    }
                    action(ChooseFromPurchaseOrder)
                    {
                        Caption = 'New from Purchase Order';
                        Image = "Order";

                        trigger OnAction()
                        var
                            PurchaseLine: Record "Purchase Line";
                            PurchaseLinesList: Page "Purchase Lines";
                        begin
                            PurchaseLine.SetRange("Document Type", PurchaseLine."Document Type"::Order);
                            PurchaseLinesList.SetTableView(PurchaseLine);
                            PurchaseLinesList.LookupMode(true);
                            if PurchaseLinesList.RunModal() = Action::LookupOK then begin
                                PurchaseLinesList.GetRecord(PurchaseLine);
                                Rec.InsertFromPurchOrder(PurchaseLine);
                            end;
                        end;
                    }
                    action(ChooseFromArchPurchOrder)
                    {
                        Caption = 'New from Arch. Purch. Order';
                        Image = Archive;

                        trigger OnAction()
                        var
                            PurchaseLineArchive: Record "Purchase Line Archive";
                            ArchievedPurchaseOrdwerLinesList: Page "HISArch. Purch. Order Lines";
                        begin
                            PurchaseLineArchive.SetRange("Document Type", PurchaseLineArchive."Document Type"::Order);
                            ArchievedPurchaseOrdwerLinesList.SetTableView(PurchaseLineArchive);
                            ArchievedPurchaseOrdwerLinesList.LookupMode(true);
                            if ArchievedPurchaseOrdwerLinesList.RunModal() = Action::LookupOK then begin
                                ArchievedPurchaseOrdwerLinesList.GetRecord(PurchaseLineArchive);
                                Rec.InsertFromArchPurchOrder(PurchaseLineArchive);
                            end;
                        end;
                    }
                }
            }
            group(Information)
            {
                Caption = 'Information';
                action(EquipmentList)
                {
                    Caption = 'Equipment List';
                    Image = EmployeeAgreement;

                    trigger OnAction()
                    var
                        Equipment: Record HISEquipment;
                        EquipmentList: Page "HISEquipment List";
                    begin
                        if Rec.Type = Enum::HISEquipmentType::Resource then
                            Equipment.SetRange(Responsible, Rec."No.")
                        else
                            Equipment.SetRange(Responsible, Rec.Responsible);
                        Equipment.SetFilter(Status_old, '<>%1', Equipment.Status_old::scrapped);
                        EquipmentList.SetTableView(Equipment);
                        EquipmentList.RunModal();
                    end;
                }
                action(UpcomingTests)
                {
                    Caption = 'Upcoming Tests';
                    Image = Overdue;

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
                action(EquipmentEntries)
                {
                    Caption = 'Equipment Entries';
                    Image = EntriesList;
                    RunObject = page "HISEquipment Entry List";
                    RunPageLink = "Equipment No." = field("Equipment No.");
                    RunPageView = sorting("Equipment No.", "Entry No.")
                                  order(descending);
                }
                action(MissingOccSafety)
                {
                    Caption = 'Missing Occ. Safety';
                    Image = ServiceItem;
                    RunObject = page "HISEquipment Missing Resources";
                }
                action(Locations)
                {
                    Caption = 'Locations';
                    Image = Bin;
                    RunObject = page HISEquipmentLocationList;
                }
            }
            group(Process)
            {
                Caption = 'Process';
                action(InsertNewTest)
                {
                    Caption = 'Insert new test';
                    Enabled = Rec.Type <> Enum::HISEquipmentType::Document;
                    Image = NewToDo;
                    Visible = Rec.Type <> Enum::HISEquipmentType::Document;

                    trigger OnAction()
                    var
                        EquipmentCheckEntry: Record "HISEquipment Check Entry";
                        EquipmentTestType: Record "HISEquipment Test Type";
                        EquipmentTestTypeList: Page "HISEquipment Test Types";
                    begin
                        EquipmentTestType.SetFilter(Type, '%1|%2', Rec.Type, EquipmentTestType.Type::Empty);
                        EquipmentTestTypeList.SetTableView(EquipmentTestType);
                        EquipmentTestTypeList.LookupMode(true);
                        if EquipmentTestTypeList.RunModal() = Action::LookupOK then begin
                            EquipmentTestTypeList.GetRecord(EquipmentTestType);
                            EquipmentCheckEntry.SetRange("Equipment No.", Rec."Equipment No.");
                            EquipmentCheckEntry.SetRange("Test Type", EquipmentTestType.Code);
                            if EquipmentCheckEntry.FindFirst() then
                                Error(ErrTestTypeExists, EquipmentTestType.Code);
                            EquipmentCheckEntry.Init();
                            EquipmentCheckEntry."Equipment No." := Rec."Equipment No.";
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
                                EquipmentCheckEntry."Test Responsibility" := Rec."Test Responsibility";
                            EquipmentCheckEntry.Insert(true);
                            if (EquipmentTestType."Test Mandatory") and (Rec."Test Mandatory" = false) then begin
                                Rec."Test Mandatory" := true;
                                Rec.Modify();
                            end;
                        end;
                    end;
                }
                action(HandingOver)
                {
                    Caption = 'Handing Over';
                    Enabled = Rec.Type <> Enum::HISEquipmentType::Document;
                    Image = PersonInCharge;
                    Visible = Rec.Type <> Enum::HISEquipmentType::Document;

                    trigger OnAction()
                    var
                        EquipmentCheckEntry: Record "HISEquipment Check Entry";
                        Resource: Record Resource;
                        ResourceList: Page "Resource List";
                    begin
                        if Rec.Type in [Enum::HISEquipmentType::Resource, Enum::HISEquipmentType::"Occupational Safety"] then
                            Error(ErrTypeResource, Rec.Type, EquipmentCheckEntry."Entry Type"::Handover);
                        ResourceList.LookupMode(true);
                        if ResourceList.RunModal() = Action::LookupOK then begin
                            ResourceList.GetRecord(Resource);
                            if (Resource."No." = Rec.Responsible) and (Rec.Status_old = Rec.Status_old::"loaned out") then
                                Error(ErrResourceIsResponsible, Resource."No.");
                            Rec.Validate(Responsible, Resource."No.");
                        end;
                    end;
                }
                action(Repair)
                {
                    Caption = 'Repair';
                    Enabled = Rec.Type <> Enum::HISEquipmentType::Document;
                    Image = ServiceSetup;
                    Visible = Rec.Type <> Enum::HISEquipmentType::Document;

                    trigger OnAction()
                    var
                        EquipmentCheckEntry: Record "HISEquipment Check Entry";
                    begin
                        if Rec.Type in [Enum::HISEquipmentType::Resource, Enum::HISEquipmentType::"Occupational Safety"] then
                            Error(ErrTypeResource, Rec.Type, EquipmentCheckEntry."Entry Type"::Repair);
                        EquipmentCheckEntry.Init();
                        EquipmentCheckEntry."Equipment No." := Rec."Equipment No.";
                        EquipmentCheckEntry."Entry Type" := EquipmentCheckEntry."Entry Type"::Repair;
                        EquipmentCheckEntry."Entry Date" := Today;
                        EquipmentCheckEntry.Date := Today;
#pragma warning disable AA0139
                        EquipmentCheckEntry."User ID" := UserId;
#pragma warning restore AA0139
                        EquipmentCheckEntry.Insert();
                        Rec.Status_old := Rec.Status_old::"under repair";
                        Rec.Status := Rec.Status::UnderRepair;
                        Rec.Modify();
                    end;
                }
                action(Disposal)
                {
                    Caption = 'Disposal';
                    Enabled = Rec.Type <> Enum::HISEquipmentType::Document;
                    Image = DeleteExpiredComponents;
                    Visible = Rec.Type <> Enum::HISEquipmentType::Document;

                    trigger OnAction()
                    var
                        EquipmentCheckEntry: Record "HISEquipment Check Entry";
                    begin

                        if Rec.Type in [Enum::HISEquipmentType::Resource, Enum::HISEquipmentType::"Occupational Safety"] then
                            Error(ErrTypeResource, Rec.Type, EquipmentCheckEntry."Entry Type"::Scrapped);
                        if not Confirm(ConfTextScrapped) then
                            exit;
                        EquipmentCheckEntry.Init();
                        EquipmentCheckEntry."Equipment No." := Rec."Equipment No.";
                        EquipmentCheckEntry."Entry Type" := EquipmentCheckEntry."Entry Type"::Scrapped;
                        EquipmentCheckEntry."Entry Date" := Today;
                        EquipmentCheckEntry.Date := Today;
#pragma warning disable AA0139
                        EquipmentCheckEntry."User ID" := UserId;
#pragma warning restore AA0139
                        EquipmentCheckEntry.Insert();
                        EquipmentCheckEntry.Reset();
                        EquipmentCheckEntry.SetRange("Equipment No.", Rec."Equipment No.");
                        EquipmentCheckEntry.SetRange(Open, true);
                        EquipmentCheckEntry.ModifyAll(Open, false);
                        Rec.Responsible := '';
                        Rec."Responsible Name" := '';
                        Rec."Responsible from" := 0D;
                        Rec."Responsible to" := 0D;
                        Rec.Status_old := Rec.Status_old::scrapped;
                        Rec.Status := Rec.Status::Blocked;
                        Rec."Block Reason" := Rec."Block Reason"::disposed;
                        Rec.Modify();
                    end;
                }
                group(Return)
                {
                    Caption = 'Return';
                    Enabled = Rec.Type <> Enum::HISEquipmentType::Document;
                    Image = Return;
                    Visible = Rec.Type <> Enum::HISEquipmentType::Document;
                    action(ReturnToLocation)
                    {
                        Caption = 'Return to Location';
                        Enabled = Rec.Type <> Enum::HISEquipmentType::Document;
                        Image = ReturnShipment;
                        Visible = Rec.Type <> Enum::HISEquipmentType::Document;

                        trigger OnAction()
                        var
                            EquipmentCheckEntry: Record "HISEquipment Check Entry";
                            Location: Record HISEquipmentLocation;
                            Resource: Record Resource;
                            LocationList: Page HISEquipmentLocationList;
                        begin
                            if Rec.Type in [Enum::HISEquipmentType::Resource, Enum::HISEquipmentType::"Occupational Safety"] then
                                Error(ErrTypeResource, Rec.Type, EquipmentCheckEntry."Entry Type"::Return);
                            LocationList.LookupMode(true);
                            if LocationList.RunModal() = Action::LookupOK then begin
                                LocationList.GetRecord(Location);
                                Location.CalcFields("Responsible Name", "Whse. Clerk Name");
                                EquipmentCheckEntry.Init();
                                EquipmentCheckEntry."Equipment No." := Rec."Equipment No.";
                                EquipmentCheckEntry."Entry Type" := EquipmentCheckEntry."Entry Type"::Return;
                                EquipmentCheckEntry."Entry Date" := Today;
                                EquipmentCheckEntry.Date := Today;
#pragma warning disable AA0139
                                EquipmentCheckEntry."User ID" := UserId;
#pragma warning restore AA0139
                                EquipmentCheckEntry."Handover to Resource No." := Location."Whse. Clerk No.";
                                EquipmentCheckEntry."Handover to Resouce Name" := Location."Whse. Clerk Name";
                                EquipmentCheckEntry."Location Code" := Location.Code;
                                EquipmentCheckEntry.Insert();
                                Rec.Status_old := 0;
                                Rec.Status := Rec.Status::Ready;
                                Rec."Block Reason" := Rec."Block Reason"::" ";
                                Rec."Location Code" := Location.Code;
                                Rec.Responsible := Location."Whse. Clerk No.";
                                if Resource.Get(Rec.Responsible) then
                                    Rec."Responsible Name" := Resource.Name
                                else
                                    Rec."Responsible Name" := '';
                                Rec."Responsible from" := WorkDate();
                                Rec."Responsible to" := 0D;
                                Rec.Modify();
                            end;
                        end;
                    }
                    action(ReturnToOwner)
                    {
                        Caption = 'Return to Owner';
                        Enabled = Rec.Type <> Enum::HISEquipmentType::Document;
                        Image = ReturnCustomerBill;
                        Visible = Rec.Type <> Enum::HISEquipmentType::Document;

                        trigger OnAction()
                        var
                            EquipmentCheckEntry: Record "HISEquipment Check Entry";
                            ConfLabel: Label 'Do you want to close all open Equipent Check Entries?';
                        begin
                            if Rec.Type in [Enum::HISEquipmentType::Resource, Enum::HISEquipmentType::"Occupational Safety"] then
                                Error(ErrTypeResource, Rec.Type, EquipmentCheckEntry."Entry Type"::Return);
                            EquipmentCheckEntry.Init();
                            EquipmentCheckEntry."Equipment No." := Rec."Equipment No.";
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
                            Rec.Status_old := 0;
                            Rec.Status := Rec.Status::Blocked;
                            Rec."Block Reason" := Rec."Block Reason"::"back to owner";
                            Rec."Responsible from" := 0D;
                            Rec."Responsible to" := 0D;
                            Rec.Modify();
                            EquipmentCheckEntry.Reset();
                            EquipmentCheckEntry.SetRange("Equipment No.", Rec."Equipment No.");
                            EquipmentCheckEntry.SetRange(Type, EquipmentCheckEntry.Type::Equipment);
                            EquipmentCheckEntry.SetRange("Entry Type", EquipmentCheckEntry."Entry Type"::Test);
                            EquipmentCheckEntry.SetRange(Open, true);
                            if not EquipmentCheckEntry.IsEmpty then
                                if Confirm(ConfLabel, true) then
                                    EquipmentCheckEntry.ModifyAll(Open, false);
                        end;
                    }

                    //START HIS Ticket#200189127
                    action(HandoverToRoom)
                    {
                        Caption = 'Handover to room', comment = 'Übergabe an Raum';
                        Enabled = Rec.Type <> Enum::HISEquipmentType::Document;
                        Image = ReturnShipment;
                        Visible = Rec.Type <> Enum::HISEquipmentType::Document;

                        trigger OnAction()
                        var
                            EquipmentCheckEntry: Record "HISEquipment Check Entry";
                            Location: Record HISEquipmentLocation;
                            Resource: Record Resource;
                            LocationList: Page HISEquipmentLocationList;
                        begin
                            if Rec.Type in [Enum::HISEquipmentType::Resource, Enum::HISEquipmentType::"Occupational Safety"] then
                                Error(ErrTypeResource, Rec.Type, EquipmentCheckEntry."Entry Type"::Return);
                            LocationList.LookupMode(true);
                            if LocationList.RunModal() = Action::LookupOK then begin
                                LocationList.GetRecord(Location);
                                Location.CalcFields("Responsible Name", "Whse. Clerk Name");
                                EquipmentCheckEntry.Init();
                                EquipmentCheckEntry."Equipment No." := Rec."Equipment No.";
                                EquipmentCheckEntry."Entry Type" := EquipmentCheckEntry."Entry Type"::Handover;
                                EquipmentCheckEntry."Entry Date" := Today;
                                EquipmentCheckEntry.Date := Today;
                                EquipmentCheckEntry."User ID" := UserId;
                                EquipmentCheckEntry."Handover to Resource No." := Location."Whse. Clerk No.";
                                EquipmentCheckEntry."Handover to Resouce Name" := Location."Whse. Clerk Name";
                                EquipmentCheckEntry."Location Code" := Location.Code;
                                EquipmentCheckEntry.Insert();
                                Rec.Status_old := 0;
                                Rec.Status := Rec.Status::Ready;
                                Rec."Block Reason" := Rec."Block Reason"::" ";
                                Rec."Location Code" := Location.Code;
                                Rec.Responsible := Location."Whse. Clerk No.";
                                if Resource.Get(Rec.Responsible) then
                                    Rec."Responsible Name" := Resource.Name
                                else
                                    Rec."Responsible Name" := '';
                                Rec."Responsible from" := WorkDate();
                                Rec."Responsible to" := 0D;
                                Rec.Modify();
                            end;
                        end;
                    }
                    //STOP HIS Ticket#200189127
                }
                action(ExcelExportImport)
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
            }
            group(Setup)
            {
                Caption = 'Setup';
                action(TestTypes)
                {
                    Caption = 'Test Types';
                    Image = TaskQualityMeasure;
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
                action(SpareParts)
                {
                    Caption = 'Spare Parts';
                    Enabled = Rec.Type <> Enum::HISEquipmentType::Document;
                    Image = ExtendedDataEntry;
                    RunObject = page "HISEquipment Spare Parts";
                    RunPageView = sorting("No.", Code)
                                  where("No." = const(''));
                    Visible = Rec.Type <> Enum::HISEquipmentType::Document;
                }
                action(CopyEquipment)
                {
                    Caption = 'Copy Equipment';
                    Image = Copy;

                    trigger OnAction()
                    begin
                        if Confirm(ConfCopyEq, true, Rec."Equipment No.", Rec.Description) then
                            Rec.CopyEquipment(Rec);
                    end;
                }
                action(RefreshRelations)
                {
                    Caption = 'Refersh Relations';
                    Enabled = Rec.Type <> Enum::HISEquipmentType::Document;
                    Image = UpdateUnitCost;
                    Visible = Rec.Type <> Enum::HISEquipmentType::Document;

                    trigger OnAction()
                    begin
                        Rec.UpdateReleations(Rec."Equipment No.");
                    end;
                }
                action(AddResourcesForDocumentCheck)
                {
                    Caption = 'Add Resources for Document Check';
                    Image = AddContacts;
                    Visible = ShowDocFields;

                    trigger OnAction()
                    var
                        Equipment: Record HISEquipment;
                        AddResourcesToInventory: Report "HISAdd Resources To Inventory";
                    begin
                        Equipment.SetRange("Equipment No.", Rec."Equipment No.");
                        AddResourcesToInventory.SetManualMode();
                        AddResourcesToInventory.SetTableView(Equipment);
                        AddResourcesToInventory.RunModal();
                    end;
                }
            }
            group(Print)
            {
                Caption = 'Print';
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
                action(HandOverProtocol)
                {
                    Caption = 'Handover Protocol';
                    Image = PrintAcknowledgement;

                    trigger OnAction()
                    var
                        Equipment: Record HISEquipment;
                        EquipmentHandoverProtocol: Report "HISEquipment Handover Protocol";
                    begin
                        Equipment.SetRange("Equipment No.", Rec."Equipment No.");
                        EquipmentHandoverProtocol.SetTableView(Equipment);
                        EquipmentHandoverProtocol.RunModal();
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Category_Process';
                actionref(InsertNewTest_Promoted; InsertNewTest) { }
                actionref(HandingOver_Promoted; HandingOver) { }
                actionref(Repair_Promoted; Repair) { }
                actionref(Disposal_Promoted; Disposal) { }
                actionref(ReturnToLocation_Promoted; ReturnToLocation) { }
                actionref(ReturnToOwner_Promoted; ReturnToOwner) { }
                //START HIS Ticket#200189127
                actionref(HandoverToRoom_Promoted; HandoverToRoom) { }
                //STOP HIS Ticket#200189127
            }
            group(Category_Report)
            {
                Caption = 'Category_Report';
                actionref(EquipmentList_Promoted; EquipmentList) { }
                actionref(UpcomingTests_Promoted; UpcomingTests) { }
            }
        }
    }

    trigger OnInit()
    begin
        UserSetup.Get(UserId);
        if (not UserSetup."HISEquipment Admin") then begin
            Rec.FilterGroup(2);
            if (not UserSetup."HISAllow Equipment License") and (not UserSetup."HISAllow Equipment OccSafety") then
                Rec.SetFilter(Type, '<>%1&<>%2', Enum::HISEquipmentType::License, Enum::HISEquipmentType::"Occupational Safety")
            else
                if (not UserSetup."HISAllow Equipment License") then
                    Rec.SetFilter(Type, '<>%1', Enum::HISEquipmentType::License);
            if (not UserSetup."HISAllow Equipment OccSafety") then
                Rec.SetFilter(Type, '<>%1', Enum::HISEquipmentType::"Occupational Safety");
            Rec.FilterGroup(0);
        end;
    end;

    trigger OnOpenPage()
    var
        CDCContiniaLicenseMgt: Codeunit "CDC Continia License Mgt.";
    begin
        Rec.SetDateFilter();
        CurrPage.KVSDMSDocuments.Page.SetSourceRecord(Rec);
        if CDCContiniaLicenseMgt.HasLicenseAccessToDC() then
            CurrPage.DocumentFilesFactbox.Page.SetDocument(Database::HISEquipment, 0, Rec."Equipment No.", 0, false);

        ShowDimCode := Rec.Type = Enum::HISEquipmentType::Dimension;
        EditEquipment := Rec.Type <> Enum::HISEquipmentType::Resource;
        ShowDocFields := Rec.Type = Enum::HISEquipmentType::Document;
        ShowASI := Rec.Type = Enum::HISEquipmentType::"Occupational Safety";
        ShowEntries := true;
        UserSetup.Get(UserId);
        if Rec.Type = Enum::HISEquipmentType::Document then
            ShowEntries := UserSetup."HISEquipment Admin";
    end;

    trigger OnAfterGetRecord()
    begin
        CurrPage.KVSDMSDocuments.Page.SetSourceRecord(Rec);

        ShowDimCode := Rec.Type = Enum::HISEquipmentType::Dimension;

        EditEquipment := Rec.Type <> Enum::HISEquipmentType::Resource;

        if Rec.Type = Enum::HISEquipmentType::Document then
            ShowDocFields := true
        else
            ShowDocFields := false;

        if Rec.Type = Enum::HISEquipmentType::"Occupational Safety" then
            ShowASI := true
        else
            ShowASI := false;
        ShowEntries := true;
        if Rec.Type = Enum::HISEquipmentType::Document then begin
            UserSetup.Get(UserId);
            ShowEntries := UserSetup."HISEquipment Admin";
        end;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec.Status_old := Rec.Status_old::new;
        Rec.Status := Rec.Status::Ready;
        Rec."Block Reason" := Rec."Block Reason"::" ";
    end;

    trigger OnAfterGetCurrRecord()
    begin
        ShowDimCode := Rec.Type = Enum::HISEquipmentType::Dimension;

        EditEquipment := Rec.Type <> Enum::HISEquipmentType::Resource;

        if Rec.Type = Enum::HISEquipmentType::Document then
            ShowDocFields := true
        else
            ShowDocFields := false;

        if Rec.Type = Enum::HISEquipmentType::"Occupational Safety" then
            ShowASI := true
        else
            ShowASI := false;
        ShowEntries := true;
        UserSetup.Get(UserId);
        if Rec.Type = Enum::HISEquipmentType::Document then
            if UserSetup."HISEquipment Admin" then
                ShowEntries := true
            else
                ShowEntries := false;

        HideHidden := true;
        UserSetup.Get(UserId);
        if UserSetup."HISEquipment Admin" then
            HideHidden := false;
        if UserSetup."KVSPSAResource No." = Rec.Responsible then
            HideHidden := false;
        CurrPage.EquipmentSparePartsSub.Page.HideHiddenSpareParts(HideHidden);
        CurrPage.EquipmentSparePartsSub.Page.Update(false);
        CurrPage.KVSDMSDocuments.Page.SetSourceRecord(Rec);
    end;

    var
        UserSetup: Record "User Setup";
        EditEquipment: Boolean;
        HideHidden: Boolean;

        ShowASI: Boolean;
        ShowDimCode: Boolean;

        ShowDocFields: Boolean;

        ShowEntries: Boolean;
        ConfCopyEq: Label 'Do you want to Copy %1 %2 to a new ID?';
        ConfTextScrapped: Label 'All open Test Entries will be closed. Dou you want to continue?';
        ErrResourceIsResponsible: Label 'Resource %1 is already responsible.';
        ErrTestTypeExists: Label 'Test %1 already exists.';
        ErrTypeResource: Label 'Type %1 is not allowed for %2.';

    local procedure HISGetNextTestType(): Code[20]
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
}
