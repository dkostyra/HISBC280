page 50027 "HISEquipment Card"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 HIS       ?         DAKO                         Created
    // 001 HIS     22-05-18    DAKO    Merge        Merged

    Caption = 'Equipment Card';
    PageType = Card;
    SourceTable = Equipment;
    SourceTableView = SORTING ("Equipment No.")
                      ORDER(Ascending);

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Equipment No."; "Equipment No.")
                {

                    trigger OnAssistEdit()
                    begin
                        if AssistEdit(xRec) then
                            CurrPage.Update;
                    end;
                }
                field(Type; Type)
                {

                    trigger OnValidate()
                    begin
                        UserSetup.Get(UserId);
                        if (not UserSetup."Equipment Admin") then begin
                            if Type = Type::"Occupational safety" then
                                UserSetup.TestField("Allow Equipment OccSafety", true);
                            if Type = Type::License then
                                UserSetup.TestField("Allow Equipment License", true);
                        end;


                        if Type = Type::Dimension then
                            bShowDimCode := true
                        else
                            bShowDimCode := false;

                        if Type in [Type::Resource, Type::Document] then
                            bEditEquipment := false
                        else
                            bEditEquipment := true;

                        CurrPage.Update;
                    end;
                }
                field(Description; Description)
                {
                }
                group(Control50096)
                {
                    ShowCaption = false;
                    Visible = ShowDocFields;
                    field(Responsible_Doc; Responsible)
                    {
                        Editable = bEditEquipment;

                        trigger OnValidate()
                        begin
                            CurrPage.Update;
                        end;
                    }
                    field("Responsible Name_Doc"; "Responsible Name")
                    {
                    }
                }
                group(Control50095)
                {
                    ShowCaption = false;
                    Visible = ShowDocFields;
                    field("Auto Resource Insert"; "Auto Resource Insert")
                    {
                        Importance = Additional;
                    }
                }
                group(Control50093)
                {
                    Enabled = Type <> Type::Document;
                    ShowCaption = false;
                    Visible = Type <> Type::Document;
                    field("Dimension Code"; "Dimension Code")
                    {
                        Editable = bShowDimCode;
                        Enabled = Type <> Type::Document;
                        Visible = Type <> Type::Document;
                    }
                    field("No."; "No.")
                    {
                        Enabled = Type <> Type::Document;
                        Visible = Type <> Type::Document;
                    }
                }
                group(Control50101)
                {
                    Enabled = Type <> Type::Document;
                    ShowCaption = false;
                    Visible = Type <> Type::Document;
                    field("Vendor No."; "Vendor No.")
                    {
                        Enabled = Type <> Type::Document;
                        Visible = Type <> Type::Document;

                        trigger OnValidate()
                        begin
                            CurrPage.Update;
                        end;
                    }
                    field("Vendor Name"; "Vendor Name")
                    {
                        Enabled = Type <> Type::Document;
                        Visible = Type <> Type::Document;
                    }
                    field("Tool Type"; "Tool Type")
                    {
                        Editable = bEditEquipment;
                        Enabled = Type <> Type::Document;
                        Visible = Type <> Type::Document;
                    }
                    field(Model; Model)
                    {
                        Editable = bEditEquipment;
                        Enabled = Type <> Type::Document;
                        Importance = Additional;
                        Visible = Type <> Type::Document;
                    }
                    field(Manufacturer; Manufacturer)
                    {
                        Editable = bEditEquipment;
                        Enabled = Type <> Type::Document;
                        Importance = Additional;
                        Visible = Type <> Type::Document;
                    }
                    field("Serial No. Manufacturer"; "Serial No. Manufacturer")
                    {
                        Editable = bEditEquipment;
                        Enabled = Type <> Type::Document;
                        Importance = Additional;
                        Visible = Type <> Type::Document;
                    }
                    field("Serial No."; "Serial No.")
                    {
                        Editable = bEditEquipment;
                        Enabled = Type <> Type::Document;
                        Visible = Type <> Type::Document;
                    }
                    field("Category Code"; "Category Code")
                    {

                        trigger OnValidate()
                        begin
                            CurrPage.Update;
                        end;
                    }
                    field("Category Description"; "Category Description")
                    {
                        Editable = false;
                    }
                }
                group(Control50087)
                {
                    Enabled = Type <> Type::Document;
                    ShowCaption = false;
                    Visible = Type <> Type::Document;
                    field("Item Category Code"; "Item Category Code")
                    {
                    }
                    field("Item Category Description"; "Item Category Description")
                    {
                    }
                    field("Product Group Code"; "Product Group Code")
                    {
                    }
                    field("Product Group Description"; "Product Group Description")
                    {
                    }
                    field(Accessories; Accessories)
                    {
                        Editable = bEditEquipment;
                        Enabled = Type <> Type::Document;
                        Importance = Additional;
                        MultiLine = true;
                        Visible = Type <> Type::Document;
                    }
                    field("Acquisition date"; "Acquisition date")
                    {
                        Editable = bEditEquipment;
                        Enabled = Type <> Type::Document;
                        Visible = Type <> Type::Document;
                    }
                    field("Purchase Price"; "Purchase Price")
                    {
                        Enabled = Type <> Type::Document;
                        Visible = Type <> Type::Document;
                    }
                    field("Only internal use"; "Only internal use")
                    {
                        Editable = bEditEquipment;
                        Enabled = Type <> Type::Document;
                        Importance = Additional;
                        Visible = Type <> Type::Document;
                    }
                    field("Belongs to Equipment No."; "Belongs to Equipment No.")
                    {
                        Enabled = Type <> Type::Document;
                        Visible = Type <> Type::Document;
                    }
                    field(Status_old; Status_old)
                    {
                        Editable = bEditEquipment;
                    }
                    field(Status; Status)
                    {
                        Editable = bEditEquipment;
                    }
                    field("Block Reason"; "Block Reason")
                    {
                        Editable = bEditEquipment;
                    }
                }
                group("occupational safety")
                {
                    Caption = 'Occupational Safety';
                    Enabled = ShowASI;
                    Visible = ShowASI;
                    field("Resource Name"; "Resource Name")
                    {
                    }
                    field("Birth Date"; "Birth Date")
                    {
                    }
                    field("Resource blocked"; "Resource blocked")
                    {
                    }
                    field("Area"; Area)
                    {
                    }
                    field(Site; Site)
                    {
                    }
                    field("Agiles Substitute No."; "Agiles Substitute No.")
                    {
                    }
                    field("Agiles Substitute Name"; "Agiles Substitute Name")
                    {
                    }
                }
            }
            group("Test and Responsibility")
            {
                Caption = 'Test and Responsibility';
                Visible = Type <> Type::Document;
                field("Test Mandatory"; "Test Mandatory")
                {
                }
                field("Test Overdue"; "Test Overdue")
                {
                }
                field("Internal Test"; "Internal Test")
                {
                }
                field("Test Responsibility"; "Test Responsibility")
                {
                }
                field("Latest Test Date"; "Latest Test Date")
                {
                }
                field("Latest Test Result"; "Latest Test Result")
                {
                }
                field("Next Test Date"; "Next Test Date")
                {
                }
                field(GetNextTestType; GetNextTestType)
                {
                    Caption = 'Next Test Type';
                    Editable = false;
                }
                field(Region; Region)
                {
                    Importance = Additional;
                }
                field(Repository; Repository)
                {
                    Editable = bEditEquipment;
                    Importance = Additional;
                }
                field("Assigned to Vehicle"; "Assigned to Vehicle")
                {
                    AssistEdit = true;
                    Importance = Additional;

                    trigger OnAssistEdit()
                    var
                        fEquipmentList: Page "Equipment List";
                        rEquipment: Record Equipment;
                    begin
                        if "Assigned to Vehicle" = '' then
                            exit;
                        rEquipment.SetRange("Assigned to Vehicle", "Assigned to Vehicle");
                        //rEquipment.SETFILTER(Status_old,'<>%1',rEquipment.Status_old::scrapped);
                        rEquipment.SetFilter(Status, '<>%1', rEquipment.Status::blocked);
                        fEquipmentList.SetTableView(rEquipment);
                        fEquipmentList.RunModal;
                    end;
                }
                field("Location Code"; "Location Code")
                {
                }
                field(Responsible; Responsible)
                {
                    Editable = bEditEquipment;

                    trigger OnValidate()
                    begin
                        CurrPage.Update;
                    end;
                }
                field("Responsible Name"; "Responsible Name")
                {
                }
                field("Responsible from"; "Responsible from")
                {
                    Editable = bEditEquipment;
                    Importance = Additional;
                }
                field("Responsible to"; "Responsible to")
                {
                    Editable = bEditEquipment;
                    Importance = Additional;
                }
                field("Cost Center Code"; "Cost Center Code")
                {
                    Editable = false;
                }
                field("Guarantee Range"; "Guarantee Range")
                {
                }
                field("Guarantee Ending Date"; "Guarantee Ending Date")
                {
                }
            }
            group(Relations)
            {
                Caption = 'Relations';
                Enabled = Type <> Type::Document;
                Visible = Type <> Type::Document;
                field("Order No."; "Order No.")
                {
                    AssistEdit = true;

                    trigger OnAssistEdit()
                    var
                        rPurchHeader: Record "Purchase Header";
                        fArchPurchOrder: Page "Purchase Order Archive";
                        fPurchOrder: Page "Purchase Order";
                        rAchPurchHeader: Record "Purchase Header Archive";
                    begin
                        if rPurchHeader.Get(rPurchHeader."Document Type"::Order, "Order No.") then begin
                            fPurchOrder.SetRecord(rPurchHeader);
                            fPurchOrder.RunModal;
                        end else begin
                            rAchPurchHeader.SetRange("Document Type", rAchPurchHeader."Document Type"::Order);
                            rAchPurchHeader.SetRange("No.", "Order No.");
                            if rAchPurchHeader.FindLast then begin
                                fArchPurchOrder.SetRecord(rAchPurchHeader);
                                fArchPurchOrder.RunModal;
                            end;
                        end;
                    end;
                }
                field("Order Line No."; "Order Line No.")
                {
                }
                field("Posted Purchase Invoice No."; "Posted Purchase Invoice No.")
                {
                    AssistEdit = true;

                    trigger OnAssistEdit()
                    var
                        rPurchInvHeader: Record "Purch. Inv. Header";
                        fPurchInv: Page "Posted Purchase Invoice";
                    begin
                        if rPurchInvHeader.Get("Posted Purchase Invoice No.") then begin
                            fPurchInv.SetRecord(rPurchInvHeader);
                            fPurchInv.RunModal;
                        end;
                    end;
                }
                field("Posted Purch. Invoice Line No."; "Posted Purch. Invoice Line No.")
                {
                }
                field("Insert Date"; "Insert Date")
                {
                    Editable = false;
                    Importance = Additional;
                }
                field("Insert UserID"; "Insert UserID")
                {
                    Editable = false;
                    Importance = Additional;
                }
                field("Last Modified"; "Last Modified")
                {
                    Editable = false;
                    Importance = Additional;
                }
                field("Last Modified UserID"; "Last Modified UserID")
                {
                    Editable = false;
                    Importance = Additional;
                }
            }
            group(Contract)
            {
                Caption = 'Contract';
                field("Contract No."; "Contract No.")
                {
                }
                field("Contract monthly rate"; "Contract monthly rate")
                {
                }
                field("Contract Begin Date"; "Contract Begin Date")
                {
                }
                field("Contract Ending Date"; "Contract Ending Date")
                {
                }
                field("Contract Latest Termination"; "Contract Latest Termination")
                {
                }
                field("Contract Latest Term. Date"; "Contract Latest Term. Date")
                {
                }
                field("Contract running Time"; "Contract running Time")
                {
                }
                field("Contractual Performance"; "Contractual Performance")
                {
                }
                field("Contractual Performance UoM"; "Contractual Performance UoM")
                {
                }
                field("Contract total running Time"; "Contract total running Time")
                {
                }
                field("Contract Gross List Price"; "Contract Gross List Price")
                {
                }
                field("Contract First Registr. Date"; "Contract First Registr. Date")
                {
                }
                field("Contract Successor necessary"; "Contract Successor necessary")
                {
                }
                field("Order Successor to"; "Order Successor to")
                {
                }
                field("Succsessor ordered"; "Succsessor ordered")
                {
                }
                field("Successor Equipment No."; "Successor Equipment No.")
                {
                }
                field("Contract Comment"; "Contract Comment")
                {
                    MultiLine = true;
                }
            }
            part("Equipment Entry SubPage"; "Equipment Entry SubPage")
            {
                Caption = 'Equipment Entry';
                Editable = ShowEntries;
                Enabled = ShowEntries;
                ShowFilter = false;
                SubPageLink = "Equipment No." = FIELD ("Equipment No.");
                SubPageView = SORTING ("Equipment No.", "Entry No.")
                              ORDER(Descending);
                UpdatePropagation = SubPart;
                Visible = ShowEntries;
            }
            part(SpareParts; "Equipment Spare Parts Sub")
            {
                Caption = 'SpareParts';
                Enabled = Type <> Type::Document;
                SubPageLink = "No." = FIELD ("Equipment No.");
                SubPageView = SORTING ("No.", Code);
                Visible = Type <> Type::Document;
            }
            group(Control50107)
            {
                ShowCaption = false;
                field(Picture; Picture)
                {
                    Caption = 'Picture';
                    Enabled = Type <> Type::Document;
                    Importance = Standard;
                    Visible = Type <> Type::Document;
                }
            }
        }
        area(factboxes)
        {
            part(FilePlan; FilePlan)
            {
                Caption = 'File Plan';
                Description = 'KVS Visible TRUE';
                Visible = true;
            }
            part(RecLinkDropBox; "File Repository TKFW CardPart")
            {
                ApplicationArea = KVSBasic;
                Description = 'KFW';
            }
            part(RecLinkList; "Record Links TKFW Factbox")
            {
                ApplicationArea = KVSBasic;
                Description = 'KFW';
            }
            systempart(Control50059; Links)
            {
                Visible = false;
            }
            systempart(Notes; Notes)
            {
            }
            part(PictureFactBox; "Equipment  Picture FactBox")
            {
                ShowFilter = false;
                SubPageLink = "Equipment No." = FIELD ("Equipment No.");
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
                Enabled = Type <> Type::Document;
                Image = ProductDesign;
                Visible = Type <> Type::Document;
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
                                InsertFromFixedAsset(rFixAsset);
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
                                InsertFromResource(rResource);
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
                            rDimMap: Record "Dimension Mapping";
                        begin
                            fDimVal.LookupMode(true);
                            if fDimVal.RunModal = ACTION::LookupOK then begin
                                fDimVal.GetRecord(rDimVal);
                                InsertFromDimension(rDimVal);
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
                                InsertFromPurchInv(irPurchInvLine);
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
                                InsertFromPurchOrder(irPurchOrderLine);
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
                            fArchPurchOrderLines: Page "Arch. Purch. Order Lines";
                        begin
                            irArchPurchOrderLine.SetRange("Document Type", irArchPurchOrderLine."Document Type"::Order);
                            fArchPurchOrderLines.SetTableView(irArchPurchOrderLine);
                            fArchPurchOrderLines.LookupMode(true);
                            if fArchPurchOrderLines.RunModal = ACTION::LookupOK then begin
                                fArchPurchOrderLines.GetRecord(irArchPurchOrderLine);
                                InsertFromArchPurchOrder(irArchPurchOrderLine);
                            end;
                        end;
                    }
                }
            }
            group(Information)
            {
                Caption = 'Information';
                action("Equipment List")
                {
                    Caption = 'Equipment List';
                    Image = EmployeeAgreement;
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        fEquipmentList: Page "Equipment List";
                        rEquipment: Record Equipment;
                    begin
                        if Type = Type::Resource then
                            rEquipment.SetRange(Responsible, "No.")
                        else
                            rEquipment.SetRange(Responsible, Responsible);
                        rEquipment.SetFilter(Status_old, '<>%1', rEquipment.Status_old::scrapped);
                        fEquipmentList.SetTableView(rEquipment);
                        fEquipmentList.RunModal;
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
                        EqCheckEntry: Record "Equipment Check Entry";
                        EqEntryList: Page "Equipment Entry List";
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
                    RunObject = Page "Equipment Entry List";
                    RunPageLink = "Equipment No." = FIELD ("Equipment No.");
                    RunPageView = SORTING ("Equipment No.", "Entry No.")
                                  ORDER(Descending);
                }
                action("Missing Occ. Saety")
                {
                    Caption = 'Missing Occ. Saety';
                    Image = ServiceItem;
                    RunObject = Page "Equipment Missing Resources";
                }
            }
            group(Process)
            {
                Caption = 'Process';
                action("Insert new Test")
                {
                    Caption = 'Insert new test';
                    Enabled = Type <> Type::Document;
                    Image = NewToDo;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Visible = Type <> Type::Document;

                    trigger OnAction()
                    var
                        pTestTypes: Page "Equipment Test Types";
                        rEqEntry: Record "Equipment Check Entry";
                        rTestType: Record "Equipment Test Type";
                    begin
                        rTestType.SetFilter(Type, '%1|%2', Type, rTestType.Type::" ");
                        pTestTypes.SetTableView(rTestType);
                        pTestTypes.LookupMode(true);
                        if pTestTypes.RunModal = ACTION::LookupOK then begin
                            pTestTypes.GetRecord(rTestType);
                            rEqEntry.SetRange("Equipment No.", "Equipment No.");
                            rEqEntry.SetRange("Test Type", rTestType.Code);
                            if rEqEntry.FindFirst then
                                Error(ErrTestTypeExists, rTestType.Code);
                            rEqEntry.Init;
                            rEqEntry."Equipment No." := "Equipment No.";
                            rEqEntry."Entry Type" := rEqEntry."Entry Type"::test;
                            rEqEntry."Entry Date" := Today;
                            rEqEntry.Date := Today;
                            rEqEntry."Test Type" := rTestType.Code;
                            rEqEntry.Open := true;
                            rEqEntry."User ID" := UserId;
                            rEqEntry."Internal Test" := rTestType."Internal Test";
                            rEqEntry."Test Responsibility" := rTestType."Test Responsibility";
                            if rEqEntry."Test Responsibility" = '' then
                                rEqEntry."Test Responsibility" := "Test Responsibility";
                            rEqEntry.Insert(true);
                            if (rTestType."Test Mandatory") and ("Test Mandatory" = false) then begin
                                "Test Mandatory" := true;
                                Modify;
                            end;
                        end;
                    end;
                }
                action("Handing Over")
                {
                    Caption = 'Handing Over';
                    Enabled = Type <> Type::Document;
                    Image = PersonInCharge;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Visible = Type <> Type::Document;

                    trigger OnAction()
                    var
                        pResource: Page "Resource List";
                        rResource: Record Resource;
                        rEqEntry: Record "Equipment Check Entry";
                    begin
                        if Type = Type::Resource then
                            Error(ErrTypeResource, rEqEntry."Entry Type"::handover);
                        pResource.LookupMode(true);
                        if pResource.RunModal = ACTION::LookupOK then begin
                            pResource.GetRecord(rResource);
                            if (rResource."No." = Responsible) and (Status_old = Status_old::"loaned out") then
                                Error(ErrResourceIsResponsible, rResource."No.");
                            Validate(Responsible, rResource."No.");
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

                    end;
                }
                action(Repair)
                {
                    Caption = 'Repair';
                    Enabled = Type <> Type::Document;
                    Image = ServiceSetup;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Visible = Type <> Type::Document;

                    trigger OnAction()
                    var
                        rEqEntry: Record "Equipment Check Entry";
                    begin
                        if Type = Type::Resource then
                            Error(ErrTypeResource, rEqEntry."Entry Type"::repair);
                        rEqEntry.Init;
                        rEqEntry."Equipment No." := "Equipment No.";
                        rEqEntry."Entry Type" := rEqEntry."Entry Type"::repair;
                        rEqEntry."Entry Date" := Today;
                        rEqEntry.Date := Today;
                        rEqEntry."User ID" := UserId;
                        rEqEntry.Insert;
                        Status_old := Status_old::"under repair";
                        Status := Status::"under repair";
                        Modify;
                    end;
                }
                action(Disposal)
                {
                    Caption = 'Disposal';
                    Enabled = Type <> Type::Document;
                    Image = DeleteExpiredComponents;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Visible = Type <> Type::Document;

                    trigger OnAction()
                    var
                        rEqEntry: Record "Equipment Check Entry";
                    begin

                        if Type = Type::Resource then
                            Error(ErrTypeResource, rEqEntry."Entry Type"::scrapped);
                        if not Confirm(ConfTextScrapped) then
                            exit;
                        rEqEntry.Init;
                        rEqEntry."Equipment No." := "Equipment No.";
                        rEqEntry."Entry Type" := rEqEntry."Entry Type"::scrapped;
                        rEqEntry."Entry Date" := Today;
                        rEqEntry.Date := Today;
                        rEqEntry."User ID" := UserId;
                        rEqEntry.Insert;
                        rEqEntry.Reset;
                        rEqEntry.SetRange("Equipment No.", "Equipment No.");
                        rEqEntry.SetRange(Open, true);
                        rEqEntry.ModifyAll(Open, false);
                        Responsible := '';
                        "Responsible Name" := '';
                        "Responsible from" := 0D;
                        "Responsible to" := 0D;
                        Status_old := Status_old::scrapped;
                        Status := Status::blocked;
                        "Block Reason" := "Block Reason"::disposed;
                        Modify;
                    end;
                }
                group(Return)
                {
                    Caption = 'Return';
                    Enabled = Type <> Type::Document;
                    Image = Return;
                    Visible = Type <> Type::Document;
                    action("Return to Location")
                    {
                        Caption = 'Return to Location';
                        Enabled = Type <> Type::Document;
                        Image = ReturnShipment;
                        Promoted = true;
                        PromotedCategory = Process;
                        PromotedIsBig = true;
                        Visible = Type <> Type::Document;

                        trigger OnAction()
                        var
                            rEqEntry: Record "Equipment Check Entry";
                            rLoc: Record Location;
                            fLoc: Page "Location List";
                            rResource: Record Resource;
                        begin
                            if Type = Type::Resource then
                                Error(ErrTypeResource, rEqEntry."Entry Type"::return);
                            fLoc.LookupMode(true);
                            if fLoc.RunModal = ACTION::LookupOK then begin
                                fLoc.GetRecord(rLoc);
                                rLoc.CalcFields("Responsible Name", "Whse. Clerk Name");
                                rEqEntry.Init;
                                rEqEntry."Equipment No." := "Equipment No.";
                                rEqEntry."Entry Type" := rEqEntry."Entry Type"::return;
                                rEqEntry."Entry Date" := Today;
                                rEqEntry.Date := Today;
                                rEqEntry."User ID" := UserId;
                                rEqEntry."Handover to Resource No." := rLoc."Whse. Clerk No.";
                                rEqEntry."Handover to Resouce Name" := rLoc."Whse. Clerk Name";
                                rEqEntry."Location Code" := rLoc.Code;
                                rEqEntry.Insert;
                                Status_old := 0;
                                Status := Status::ready;
                                "Block Reason" := "Block Reason"::" ";
                                "Location Code" := rLoc.Code;
                                Responsible := rLoc."Whse. Clerk No.";
                                if rResource.Get(Responsible) then
                                    "Responsible Name" := rResource.Name
                                else
                                    "Responsible Name" := '';
                                "Responsible from" := WorkDate;
                                "Responsible to" := 0D;
                                Modify;
                            end;
                        end;
                    }
                    action("Return to Owner")
                    {
                        Caption = 'Return to Owner';
                        Enabled = Type <> Type::Document;
                        Image = ReturnCustomerBill;
                        Promoted = true;
                        PromotedCategory = Process;
                        PromotedIsBig = true;
                        Visible = Type <> Type::Document;

                        trigger OnAction()
                        var
                            rEqEntry: Record "Equipment Check Entry";
                        begin
                            if Type = Type::Resource then
                                Error(ErrTypeResource, rEqEntry."Entry Type"::return);
                            rEqEntry.Init;
                            rEqEntry."Equipment No." := "Equipment No.";
                            rEqEntry."Entry Type" := rEqEntry."Entry Type"::return;
                            rEqEntry."Entry Date" := Today;
                            rEqEntry.Date := Today;
                            rEqEntry."User ID" := UserId;
                            rEqEntry."Handover to Resource No." := '';
                            rEqEntry."Handover to Resouce Name" := '';
                            rEqEntry."Location Code" := '';
                            rEqEntry.Insert;
                            Status_old := 0;
                            Status := Status::blocked;
                            "Block Reason" := "Block Reason"::"back to owner";
                            "Responsible from" := 0D;
                            "Responsible to" := 0D;
                            Modify;
                        end;
                    }
                }
                action("Excel Export/Import")
                {
                    Image = Excel;

                    trigger OnAction()
                    var
                        irExcelMapHeader: Record "Excel Mapping Header";
                        iExcelMapList: Page "Excel Mapping List";
                        TextErrExcelMap: Label 'No active Excel mapping found.';
                    begin
                        // HIS105.DAKO++
                        FilterGroup(0);
                        irExcelMapHeader.SetRange("Page ID", PAGE::"Equipment Card");
                        irExcelMapHeader.SetRange(Status, irExcelMapHeader.Status::Released);
                        FilterGroup(2);
                        if not irExcelMapHeader.FindFirst then
                            Error(TextErrExcelMap);
                        iExcelMapList.SetTableView(irExcelMapHeader);
                        iExcelMapList.RunModal;
                        // HIS105.DAKO--
                    end;
                }
                action("Document Import")
                {
                    Caption = 'ECM Document Import';
                    Image = Attach;
                    RunObject = Report "Assign Equipment Documents";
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
                    RunObject = Page "Equipment Test Types";
                }
                action(Categories)
                {
                    Caption = 'Categories';
                    Image = Hierarchy;
                    RunObject = Page "Equipment Category List";
                    RunPageView = SORTING (Code)
                                  ORDER(Ascending);
                }
                action("Spare Parts")
                {
                    Caption = 'Spare Parts';
                    Enabled = Type <> Type::Document;
                    Image = ExtendedDataEntry;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = "Report";
                    RunObject = Page "Equipment Spare Parts";
                    RunPageView = SORTING ("No.", Code)
                                  WHERE ("No." = CONST (''));
                    Visible = Type <> Type::Document;
                }
                action("Copy Equipment")
                {
                    Caption = 'Copy Equipment';
                    Image = Copy;

                    trigger OnAction()
                    begin
                        if Confirm(ConfCopyEq, true, "Equipment No.", Description) then
                            CopyEquipment(Rec);
                    end;
                }
                action("Refresh Relations")
                {
                    Caption = 'Refersh Relations';
                    Enabled = Type <> Type::Document;
                    Image = UpdateUnitCost;
                    Visible = Type <> Type::Document;

                    trigger OnAction()
                    begin
                        UpdateReleations(Rec."Equipment No.");
                    end;
                }
                action("Picture Import")
                {
                    Caption = 'Picture Import';
                    Image = Picture;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = "Report";
                    RunObject = Report "Import EquipmentPic";
                }
                action("Initial Doc Import")
                {
                    Enabled = false;
                    Visible = false;

                    trigger OnAction()
                    var
                        rp50030: Report "Assign Equipment Documents";
                    begin
                        rp50030.SetInitModus;
                        rp50030.RunModal;
                    end;
                }
                action("Add Resources for Document Check")
                {
                    Caption = 'Add Resources for Document Check';
                    Image = AddContacts;
                    Visible = ShowDocFields;

                    trigger OnAction()
                    var
                        rAddResources: Report "Add Resources To Inventory";
                        iEq: Record Equipment;
                    begin
                        iEq.SetRange("Equipment No.", "Equipment No.");
                        rAddResources.SetManualMode;
                        rAddResources.SetTableView(iEq);
                        rAddResources.RunModal;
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
                        rpEqRes: Report "Equipment per Resource";
                        irRes: Record Resource;
                    begin
                        irRes.SetRange("No.", Responsible);
                        rpEqRes.SetTableView(irRes);
                        rpEqRes.RunModal;
                    end;
                }
                action("Hand-Over Protocol")
                {
                    Caption = 'Handover Protocol';
                    Image = PrintAcknowledgement;

                    trigger OnAction()
                    var
                        rpHandOver: Report "Equipment Handover Protocol";
                        irEq: Record Equipment;
                    begin
                        irEq.SetRange("Equipment No.", "Equipment No.");
                        rpHandOver.SetTableView(irEq);
                        rpHandOver.RunModal;
                    end;
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        if Type = Type::Dimension then
            bShowDimCode := true
        else
            bShowDimCode := false;
        if Type = Type::Resource then
            bEditEquipment := false
        else
            bEditEquipment := true;
        if Type = Type::Document then
            ShowDocFields := true
        else
            ShowDocFields := false;

        if Type = Type::"Occupational safety" then
            ShowASI := true
        else
            ShowASI := false;
        // DAKO++
        ShowEntries := true;
        UserSetup.Get(UserId);
        if Type = Type::Document then begin
            if UserSetup."Equipment Admin" then
                ShowEntries := true
            else
                ShowEntries := false;
        end;

        HideHidden := true;
        UserSetup.Get(UserId);
        if UserSetup."Equipment Admin" then
            HideHidden := false;
        if UserSetup."Resource No." = Responsible then
            HideHidden := false;
        CurrPage.SpareParts.PAGE.HideHiddenSpareParts(HideHidden);
        CurrPage.SpareParts.PAGE.Update(false);
    end;

    trigger OnAfterGetRecord()
    begin
        if Type = Type::Dimension then
            bShowDimCode := true
        else
            bShowDimCode := false;
        if Type = Type::Resource then
            bEditEquipment := false
        else
            bEditEquipment := true;
        if Type = Type::Document then
            ShowDocFields := true
        else
            ShowDocFields := false;

        if Type = Type::"Occupational safety" then
            ShowASI := true
        else
            ShowASI := false;
        // DAKO++
        ShowEntries := true;
        if Type = Type::Document then begin
            UserSetup.Get(UserId);
            ShowEntries := UserSetup."Equipment Admin";
        end;
        // DAKO--

        SetRecordIDInFactBoxes;

        if FilePlanActive then
            CurrPage.FilePlan.PAGE.InitECMBridge(TableName, GetPosition(false), 0, 0, false, CurrPage.ObjectId);
    end;

    trigger OnInit()
    begin
        UserSetup.Get(UserId);
        if (not UserSetup."Equipment Admin") then begin
            FilterGroup(2);
            if (not UserSetup."Allow Equipment License") and (not UserSetup."Allow Equipment OccSafety") then
                SetFilter(Type, '<>%1&<>%2', Type::License, Type::"Occupational safety")
            else
                if (not UserSetup."Allow Equipment License") then
                    SetFilter(Type, '<>%1', Type::License);
            if (not UserSetup."Allow Equipment OccSafety") then
                SetFilter(Type, '<>%1', Type::"Occupational safety");
            FilterGroup(0);
        end;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Status_old := Status_old::new;
        Status := Status::ready;
        "Block Reason" := "Block Reason"::" ";
    end;

    trigger OnNextRecord(Steps: Integer): Integer
    begin
        Next(Steps);
        if FilePlanActive then begin
            CurrPage.FilePlan.PAGE.InitECMBridge(TableName, GetPosition(false), 0, 0, true, CurrPage.ObjectId);
            CurrPage.FilePlan.PAGE.ArchiveActionFileplan();
        end;
        exit(Steps);
    end;

    trigger OnOpenPage()
    var
        ECMManagementLoc: Codeunit "ECM Management";
    begin
        Rec.SetDateFilter;
        FilePlanActive := ECMManagementLoc.ECMActive(DATABASE::Equipment, 2);
        QueryActive := ECMManagementLoc.ECMActive(DATABASE::Equipment, 1);

        bShowDimCode := Type = Type::Dimension;
        bEditEquipment := Type = Type::Resource;
        ShowDocFields := Type = Type::Document;
        ShowASI := Type = Type::"Occupational safety";
        // DAKO++
        ShowEntries := true;
        UserSetup.Get(UserId);
        if Type = Type::Document then
            ShowEntries := UserSetup."Equipment Admin";
    end;

    var
        bShowDimCode: Boolean;
        bEditEquipment: Boolean;
        ErrTestTypeExists: Label 'Test %1 already exists.';
        ErrResourceIsResponsible: Label 'Resource %1 is already responsible.';
        ErrTypeResource: Label 'Type Resource is not allowed for %1.';
        ErrOrderLineExists: Label 'Order Line %1 %2 already exists.';
        ConfTextScrapped: Label 'All open Test Entries will be closed. Dou you want to continue?';
        [InDataSet]
        FilePlanActive: Boolean;
        [InDataSet]
        QueryActive: Boolean;
        GeneralLib: Codeunit "General Lib";
        SetUserRec: Codeunit "File Printer";
        ConfCopyEq: Label 'Do you want to Copy %1 %2 to a new ID?';
        HideHidden: Boolean;
        UserSetup: Record "User Setup";
        SparePart: Record "Equipment Spare Part";
        JobSetup: Record "Jobs Setup";
        [InDataSet]
        ShowEntries: Boolean;
        [InDataSet]
        ShowDocFields: Boolean;
        [InDataSet]
        ShowASI: Boolean;

    local procedure GetNextTestType(): Code[20]
    var
        rEqEntry: Record "Equipment Check Entry";
    begin
        rEqEntry.SetCurrentKey(Date);
        rEqEntry.SetRange("Equipment No.", "Equipment No.");
        rEqEntry.SetRange("Entry Type", rEqEntry."Entry Type"::test);
        rEqEntry.SetRange(Open, true);
        if rEqEntry.FindFirst then
            exit(rEqEntry."Test Type")
        else
            exit('');
    end;

    local procedure SetRecordIDInFactBoxes()
    begin
        CurrPage.RecLinkDropBox.PAGE.SetRecordID(RecordId);
        CurrPage.RecLinkList.PAGE.SetRecordID(RecordId);
    end;
}

