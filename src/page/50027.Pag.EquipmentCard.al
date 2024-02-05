#pragma implicitwith disable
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
    SourceTable = HISEquipment;
    SourceTableView = SORTING("Equipment No.")
                      ORDER(Ascending);

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Equipment No."; Rec."Equipment No.")
                {

                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(xRec) then
                            CurrPage.Update;
                    end;
                }
                field(Type; Rec.Type)
                {

                    trigger OnValidate()
                    begin
                        UserSetup.Get(UserId);
                        if (not UserSetup."HISEquipment Admin") then begin
                            if Rec.Type = Rec.Type::"Occupational safety" then
                                UserSetup.TestField("HISAllow Equipment OccSafety", true);
                            if Rec.Type = Rec.Type::License then
                                UserSetup.TestField("HISAllow Equipment License", true);
                        end;


                        if Rec.Type = Rec.Type::Dimension then
                            bShowDimCode := true
                        else
                            bShowDimCode := false;

                        if Rec.Type in [Rec.Type::Resource, Rec.Type::Document] then
                            bEditEquipment := false
                        else
                            bEditEquipment := true;

                        CurrPage.Update;
                    end;
                }
                field(Description; Rec.Description) { }
                group(Control50096)
                {
                    ShowCaption = false;
                    Visible = ShowDocFields;
                    field(Responsible_Doc; Rec.Responsible)
                    {
                        Editable = bEditEquipment;

                        trigger OnValidate()
                        begin
                            CurrPage.Update;
                        end;
                    }
                    field("Responsible Name_Doc"; Rec."Responsible Name")
                    {
                    }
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
                    Enabled = Rec.Type <> Rec.Type::Document;
                    ShowCaption = false;
                    Visible = Rec.Type <> Rec.Type::Document;
                    field("Dimension Code"; Rec."Dimension Code")
                    {
                        Editable = bShowDimCode;
                        Enabled = Rec.Type <> Rec.Type::Document;
                        Visible = Rec.Type <> Rec.Type::Document;
                    }
                    field("No."; Rec."No.")
                    {
                        Enabled = Rec.Type <> Rec.Type::Document;
                        Visible = Rec.Type <> Rec.Type::Document;
                    }
                }
                group(Control50101)
                {
                    Enabled = Rec.Type <> Rec.Type::Document;
                    ShowCaption = false;
                    Visible = Rec.Type <> Rec.Type::Document;
                    field("Vendor No."; Rec."Vendor No.")
                    {
                        Enabled = Rec.Type <> Rec.Type::Document;
                        Visible = Rec.Type <> Rec.Type::Document;

                        trigger OnValidate()
                        begin
                            CurrPage.Update;
                        end;
                    }
                    field("Vendor Name"; Rec."Vendor Name")
                    {
                        Enabled = Rec.Type <> Rec.Type::Document;
                        Visible = Rec.Type <> Rec.Type::Document;
                    }
                    field("Tool Type"; Rec."Tool Type")
                    {
                        Editable = bEditEquipment;
                        Enabled = Rec.Type <> Rec.Type::Document;
                        Visible = Rec.Type <> Rec.Type::Document;
                    }
                    field(Model; Rec.Model)
                    {
                        Editable = bEditEquipment;
                        Enabled = Rec.Type <> Rec.Type::Document;
                        Importance = Additional;
                        Visible = Rec.Type <> Rec.Type::Document;
                    }
                    field(Manufacturer; Rec.Manufacturer)
                    {
                        Editable = bEditEquipment;
                        Enabled = Rec.Type <> Rec.Type::Document;
                        Importance = Additional;
                        Visible = Rec.Type <> Rec.Type::Document;
                    }
                    field("Serial No. Manufacturer"; Rec."Serial No. Manufacturer")
                    {
                        Editable = bEditEquipment;
                        Enabled = Rec.Type <> Rec.Type::Document;
                        Importance = Additional;
                        Visible = Rec.Type <> Rec.Type::Document;
                    }
                    field("Serial No."; Rec."Serial No.")
                    {
                        Editable = bEditEquipment;
                        Enabled = Rec.Type <> Rec.Type::Document;
                        Visible = Rec.Type <> Rec.Type::Document;
                    }
                    field("Category Code"; Rec."Category Code")
                    {

                        trigger OnValidate()
                        begin
                            CurrPage.Update;
                        end;
                    }
                    field("Category Description"; Rec."Category Description")
                    {
                        Editable = false;
                    }
                }
                group(Control50087)
                {
                    Enabled = Rec.Type <> Rec.Type::Document;
                    ShowCaption = false;
                    Visible = Rec.Type <> Rec.Type::Document;
                    field("Item Category Code"; Rec."Item Category Code")
                    {
                    }
                    field("Item Category Description"; Rec."Item Category Description")
                    {
                    }
                    field("Product Group Code"; Rec."Product Group Code")
                    {
                    }
                    field("Product Group Description"; Rec."Product Group Description")
                    {
                    }
                    field(Accessories; Rec.Accessories)
                    {
                        Editable = bEditEquipment;
                        Enabled = Rec.Type <> Rec.Type::Document;
                        Importance = Additional;
                        MultiLine = true;
                        Visible = Rec.Type <> Rec.Type::Document;
                    }
                    field("Acquisition date"; Rec."Acquisition date")
                    {
                        Editable = bEditEquipment;
                        Enabled = Rec.Type <> Rec.Type::Document;
                        Visible = Rec.Type <> Rec.Type::Document;
                    }
                    field("Purchase Price"; Rec."Purchase Price")
                    {
                        Enabled = Rec.Type <> Rec.Type::Document;
                        Visible = Rec.Type <> Rec.Type::Document;
                    }
                    field("Only internal use"; Rec."Only internal use")
                    {
                        Editable = bEditEquipment;
                        Enabled = Rec.Type <> Rec.Type::Document;
                        Importance = Additional;
                        Visible = Rec.Type <> Rec.Type::Document;
                    }
                    field("Belongs to Equipment No."; Rec."Belongs to Equipment No.")
                    {
                        Enabled = Rec.Type <> Rec.Type::Document;
                        Visible = Rec.Type <> Rec.Type::Document;
                    }
                    field(Status_old; Rec.Status_old)
                    {
                        Editable = bEditEquipment;
                    }
                    field(Status; Rec.Status)
                    {
                        Editable = bEditEquipment;
                    }
                    field("Block Reason"; Rec."Block Reason")
                    {
                        Editable = bEditEquipment;
                    }
                }
                group("occupational safety")
                {
                    Caption = 'Occupational Safety';
                    Enabled = ShowASI;
                    Visible = ShowASI;
                    field("Resource Name"; Rec."Resource Name")
                    {
                    }
                    // field("Birth Date"; "Birth Date")
                    // {
                    // }
                    field("Resource blocked"; Rec."Resource blocked")
                    {
                    }
                    field("Area"; Rec.Area)
                    {
                    }
                    field(Site; Rec.Site)
                    {
                    }
                    field("Agiles Substitute No."; Rec."Agiles Substitute No.")
                    {
                    }
                    // field("Agiles Substitute Name"; "Agiles Substitute Name")
                    // {
                    // }
                }
            }
            group("Test and Responsibility")
            {
                Caption = 'Test and Responsibility';
                Visible = Rec.Type <> Rec.Type::Document;
                field("Test Mandatory"; Rec."Test Mandatory") { }
                field("Test Overdue"; Rec."Test Overdue") { }
                field("Internal Test"; Rec."Internal Test") { }
                field("Test Responsibility"; Rec."Test Responsibility") { }
                field("Latest Test Date"; Rec."Latest Test Date") { }
                field("Latest Test Result"; Rec."Latest Test Result") { }
                field("Next Test Date"; Rec."Next Test Date") { }
                field(GetNextTestType; HISGetNextTestType)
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
                    Editable = bEditEquipment;
                    Importance = Additional;
                }
                field("Assigned to Vehicle"; Rec."Assigned to Vehicle")
                {
                    AssistEdit = true;
                    Importance = Additional;

                    trigger OnAssistEdit()
                    var
                        fEquipmentList: Page "HISEquipment List";
                        rEquipment: Record HISEquipment;
                    begin
                        if Rec."Assigned to Vehicle" = '' then
                            exit;
                        rEquipment.SetRange("Assigned to Vehicle", Rec."Assigned to Vehicle");
                        //rEquipment.SETFILTER(Status_old,'<>%1',rEquipment.Status_old::scrapped);
                        rEquipment.SetFilter(Status, '<>%1', rEquipment.Status::blocked);
                        fEquipmentList.SetTableView(rEquipment);
                        fEquipmentList.RunModal;
                    end;
                }
                field("Location Code"; Rec."Location Code") { }
                field(Responsible; Rec.Responsible)
                {
                    Editable = bEditEquipment;

                    trigger OnValidate()
                    begin
                        CurrPage.Update;
                    end;
                }
                field("Responsible Name"; Rec."Responsible Name") { }
                field("Responsible from"; Rec."Responsible from")
                {
                    Editable = bEditEquipment;
                    Importance = Additional;
                }
                field("Responsible to"; Rec."Responsible to")
                {
                    Editable = bEditEquipment;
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
                Enabled = Rec.Type <> Rec.Type::Document;
                Visible = Rec.Type <> Rec.Type::Document;
                field("Order No."; Rec."Order No.")
                {
                    AssistEdit = true;

                    trigger OnAssistEdit()
                    var
                        rPurchHeader: Record "Purchase Header";
                        fArchPurchOrder: Page "Purchase Order Archive";
                        fPurchOrder: Page "Purchase Order";
                        rAchPurchHeader: Record "Purchase Header Archive";
                    begin
                        if rPurchHeader.Get(rPurchHeader."Document Type"::Order, Rec."Order No.") then begin
                            fPurchOrder.SetRecord(rPurchHeader);
                            fPurchOrder.RunModal;
                        end else begin
                            rAchPurchHeader.SetRange("Document Type", rAchPurchHeader."Document Type"::Order);
                            rAchPurchHeader.SetRange("No.", Rec."Order No.");
                            if rAchPurchHeader.FindLast then begin
                                fArchPurchOrder.SetRecord(rAchPurchHeader);
                                fArchPurchOrder.RunModal;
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
                        rPurchInvHeader: Record "Purch. Inv. Header";
                        fPurchInv: Page "Posted Purchase Invoice";
                    begin
                        if rPurchInvHeader.Get(Rec."Posted Purchase Invoice No.") then begin
                            fPurchInv.SetRecord(rPurchInvHeader);
                            fPurchInv.RunModal;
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
                field("Contract Comment"; Rec."Contract Comment")
                {
                    MultiLine = true;
                }
            }
            part("Equipment Entry SubPage"; "HISEquipment Entry SubPage")
            {
                Caption = 'Equipment Entry';
                Editable = ShowEntries;
                Enabled = ShowEntries;
                ShowFilter = false;
                SubPageLink = "Equipment No." = FIELD("Equipment No.");
                SubPageView = SORTING("Equipment No.", "Entry No.")
                              ORDER(Descending);
                UpdatePropagation = SubPart;
                Visible = ShowEntries;
            }
            part(SpareParts; "HISEquipment Spare Parts Sub")
            {
                Caption = 'SpareParts';
                Enabled = Rec.Type <> Rec.Type::Document;
                SubPageLink = "No." = FIELD("Equipment No.");
                SubPageView = SORTING("No.", Code);
                Visible = Rec.Type <> Rec.Type::Document;
            }
            group(Control50107)
            {
                ShowCaption = false;
                field(Picture; Rec.Picture)
                {
                    Caption = 'Picture';
                    Enabled = Rec.Type <> Rec.Type::Document;
                    Importance = Standard;
                    Visible = Rec.Type <> Rec.Type::Document;
                }
            }
        }
        area(factboxes)
        {
            // ToDo : ECM FilePlan for Equipment Card
            // part(FilePlan; HISFilePlan)
            // {
            //     Caption = 'File Plan';
            //     Description = 'KVS Visible TRUE';
            //     Visible = true;
            // }
            // part(RecLinkDropBox; "File Repository TKFW CardPart")
            // {
            //     ApplicationArea = KVSBasic;
            //     Description = 'KFW';
            // }
            // part(RecLinkList; "Record Links TKFW Factbox")
            // {
            //     ApplicationArea = KVSBasic;
            //     Description = 'KFW';
            // }
            systempart(Control50059; Links)
            {
                Visible = false;
            }
            // ToDo : Equipment Picture FactBox
            // systempart(Notes; Notes)
            // {
            // }
            // part(PictureFactBox; "HISEquipment  Picture FactBox")
            // {
            //     ShowFilter = false;
            //     SubPageLink = "Equipment No." = FIELD("Equipment No.");
            // }
        }
    }

    actions
    {
        area(navigation)
        {
            group("New Equipment")
            {
                Caption = 'New Equipment';
                Enabled = Rec.Type <> Rec.Type::Document;
                Image = ProductDesign;
                Visible = Rec.Type <> Rec.Type::Document;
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
                        fEquipmentList: Page "HISEquipment List";
                        rEquipment: Record HISEquipment;
                    begin
                        if Rec.Type = Rec.Type::Resource then
                            rEquipment.SetRange(Responsible, Rec."No.")
                        else
                            rEquipment.SetRange(Responsible, Rec.Responsible);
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
                action("Missing Occ. Saety")
                {
                    Caption = 'Missing Occ. Saety';
                    Image = ServiceItem;
                    RunObject = Page "HISEquipment Missing Resources";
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
                    begin
                        rTestType.SetFilter(Type, '%1|%2', Rec.Type, rTestType.Type::Empty);
                        pTestTypes.SetTableView(rTestType);
                        pTestTypes.LookupMode(true);
                        if pTestTypes.RunModal = ACTION::LookupOK then begin
                            pTestTypes.GetRecord(rTestType);
                            rEqEntry.SetRange("Equipment No.", Rec."Equipment No.");
                            rEqEntry.SetRange("Test Type", rTestType.Code);
                            if rEqEntry.FindFirst then
                                Error(ErrTestTypeExists, rTestType.Code);
                            rEqEntry.Init;
                            rEqEntry."Equipment No." := Rec."Equipment No.";
                            rEqEntry."Entry Type" := rEqEntry."Entry Type"::test;
                            rEqEntry."Entry Date" := Today;
                            rEqEntry.Date := Today;
                            rEqEntry."Test Type" := rTestType.Code;
                            rEqEntry.Open := true;
                            rEqEntry."User ID" := UserId;
                            rEqEntry."Internal Test" := rTestType."Internal Test";
                            rEqEntry."Test Responsibility" := rTestType."Test Responsibility";
                            if rEqEntry."Test Responsibility" = '' then
                                rEqEntry."Test Responsibility" := Rec."Test Responsibility";
                            rEqEntry.Insert(true);
                            if (rTestType."Test Mandatory") and (Rec."Test Mandatory" = false) then begin
                                Rec."Test Mandatory" := true;
                                Rec.Modify;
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
                    begin
                        if Rec.Type = Rec.Type::Resource then
                            Error(ErrTypeResource, rEqEntry."Entry Type"::handover);
                        pResource.LookupMode(true);
                        if pResource.RunModal = ACTION::LookupOK then begin
                            pResource.GetRecord(rResource);
                            if (rResource."No." = Rec.Responsible) and (Rec.Status_old = Rec.Status_old::"loaned out") then
                                Error(ErrResourceIsResponsible, rResource."No.");
                            Rec.Validate(Responsible, rResource."No.");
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
                    Enabled = Rec.Type <> Rec.Type::Document;
                    Image = ServiceSetup;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Visible = Rec.Type <> Rec.Type::Document;

                    trigger OnAction()
                    var
                        rEqEntry: Record "HISEquipment Check Entry";
                    begin
                        if Rec.Type = Rec.Type::Resource then
                            Error(ErrTypeResource, rEqEntry."Entry Type"::repair);
                        rEqEntry.Init;
                        rEqEntry."Equipment No." := Rec."Equipment No.";
                        rEqEntry."Entry Type" := rEqEntry."Entry Type"::repair;
                        rEqEntry."Entry Date" := Today;
                        rEqEntry.Date := Today;
                        rEqEntry."User ID" := UserId;
                        rEqEntry.Insert;
                        Rec.Status_old := Rec.Status_old::"under repair";
                        Rec.Status := Rec.Status::"under repair";
                        Rec.Modify;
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
                    begin

                        if Rec.Type = Rec.Type::Resource then
                            Error(ErrTypeResource, rEqEntry."Entry Type"::scrapped);
                        if not Confirm(ConfTextScrapped) then
                            exit;
                        rEqEntry.Init;
                        rEqEntry."Equipment No." := Rec."Equipment No.";
                        rEqEntry."Entry Type" := rEqEntry."Entry Type"::scrapped;
                        rEqEntry."Entry Date" := Today;
                        rEqEntry.Date := Today;
                        rEqEntry."User ID" := UserId;
                        rEqEntry.Insert;
                        rEqEntry.Reset;
                        rEqEntry.SetRange("Equipment No.", Rec."Equipment No.");
                        rEqEntry.SetRange(Open, true);
                        rEqEntry.ModifyAll(Open, false);
                        Rec.Responsible := '';
                        Rec."Responsible Name" := '';
                        Rec."Responsible from" := 0D;
                        Rec."Responsible to" := 0D;
                        Rec.Status_old := Rec.Status_old::scrapped;
                        Rec.Status := Rec.Status::blocked;
                        Rec."Block Reason" := Rec."Block Reason"::disposed;
                        Rec.Modify;
                    end;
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
                        begin
                            if Rec.Type = Rec.Type::Resource then
                                Error(ErrTypeResource, rEqEntry."Entry Type"::return);
                            fLoc.LookupMode(true);
                            if fLoc.RunModal = ACTION::LookupOK then begin
                                fLoc.GetRecord(rLoc);
                                rLoc.CalcFields("HISResponsible Name", "HISWhse. Clerk Name");
                                rEqEntry.Init;
                                rEqEntry."Equipment No." := Rec."Equipment No.";
                                rEqEntry."Entry Type" := rEqEntry."Entry Type"::return;
                                rEqEntry."Entry Date" := Today;
                                rEqEntry.Date := Today;
                                rEqEntry."User ID" := UserId;
                                rEqEntry."Handover to Resource No." := rLoc."HISWhse. Clerk No.";
                                rEqEntry."Handover to Resouce Name" := rLoc."HISWhse. Clerk Name";
                                rEqEntry."Location Code" := rLoc.Code;
                                rEqEntry.Insert;
                                Rec.Status_old := 0;
                                Rec.Status := Rec.Status::ready;
                                Rec."Block Reason" := Rec."Block Reason"::Empty;
                                Rec."Location Code" := rLoc.Code;
                                Rec.Responsible := rLoc."HISWhse. Clerk No.";
                                if rResource.Get(Rec.Responsible) then
                                    Rec."Responsible Name" := rResource.Name
                                else
                                    Rec."Responsible Name" := '';
                                Rec."Responsible from" := WorkDate;
                                Rec."Responsible to" := 0D;
                                Rec.Modify;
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
                        begin
                            if Rec.Type = Rec.Type::Resource then
                                Error(ErrTypeResource, rEqEntry."Entry Type"::return);
                            rEqEntry.Init;
                            rEqEntry."Equipment No." := Rec."Equipment No.";
                            rEqEntry."Entry Type" := rEqEntry."Entry Type"::return;
                            rEqEntry."Entry Date" := Today;
                            rEqEntry.Date := Today;
                            rEqEntry."User ID" := UserId;
                            rEqEntry."Handover to Resource No." := '';
                            rEqEntry."Handover to Resouce Name" := '';
                            rEqEntry."Location Code" := '';
                            rEqEntry.Insert;
                            Rec.Status_old := 0;
                            Rec.Status := Rec.Status::blocked;
                            Rec."Block Reason" := Rec."Block Reason"::"back to owner";
                            Rec."Responsible from" := 0D;
                            Rec."Responsible to" := 0D;
                            Rec.Modify;
                        end;
                    }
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
                action("Document Import")
                {
                    Caption = 'ECM Document Import';
                    Image = Attach;
                    RunObject = Report "HISAssign Equipment Documents";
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
                    Enabled = Rec.Type <> Rec.Type::Document;
                    Image = ExtendedDataEntry;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = "Report";
                    RunObject = Page "HISEquipment Spare Parts";
                    RunPageView = SORTING("No.", Code)
                                  WHERE("No." = CONST(''));
                    Visible = Rec.Type <> Rec.Type::Document;
                }
                action("Copy Equipment")
                {
                    Caption = 'Copy Equipment';
                    Image = Copy;

                    trigger OnAction()
                    begin
                        if Confirm(ConfCopyEq, true, Rec."Equipment No.", Rec.Description) then
                            Rec.CopyEquipment(Rec);
                    end;
                }
                action("Refresh Relations")
                {
                    Caption = 'Refersh Relations';
                    Enabled = Rec.Type <> Rec.Type::Document;
                    Image = UpdateUnitCost;
                    Visible = Rec.Type <> Rec.Type::Document;

                    trigger OnAction()
                    begin
                        Rec.UpdateReleations(Rec."Equipment No.");
                    end;
                }
                // action("Picture Import")
                // {
                //     Caption = 'Picture Import';
                //     Image = Picture;
                //     //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //     //PromotedCategory = "Report";
                //     RunObject = Report "HISImport EquipmentPic";
                // }
                action("Initial Doc Import")
                {
                    Enabled = false;
                    Visible = false;

                    trigger OnAction()
                    var
                        rp50030: Report "HISAssign Equipment Documents";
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
                        rAddResources: Report "HISAdd Resources To Inventory";
                        iEq: Record HISEquipment;
                    begin
                        iEq.SetRange("Equipment No.", Rec."Equipment No.");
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
                        rpEqRes: Report "HISEquipment per Resource";
                        irRes: Record Resource;
                    begin
                        irRes.SetRange("No.", Rec.Responsible);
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
                        rpHandOver: Report "HISEquipment Handover Protocol";
                        irEq: Record HISEquipment;
                    begin
                        irEq.SetRange("Equipment No.", Rec."Equipment No.");
                        rpHandOver.SetTableView(irEq);
                        rpHandOver.RunModal;
                    end;
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        if Rec.Type = Rec.Type::Dimension then
            bShowDimCode := true
        else
            bShowDimCode := false;
        if Rec.Type = Rec.Type::Resource then
            bEditEquipment := false
        else
            bEditEquipment := true;
        if Rec.Type = Rec.Type::Document then
            ShowDocFields := true
        else
            ShowDocFields := false;

        if Rec.Type = Rec.Type::"Occupational safety" then
            ShowASI := true
        else
            ShowASI := false;
        // DAKO++
        ShowEntries := true;
        UserSetup.Get(UserId);
        if Rec.Type = Rec.Type::Document then begin
            if UserSetup."HISEquipment Admin" then
                ShowEntries := true
            else
                ShowEntries := false;
        end;

        HideHidden := true;
        UserSetup.Get(UserId);
        if UserSetup."HISEquipment Admin" then
            HideHidden := false;
        if UserSetup."KVSPSAResource No." = Rec.Responsible then
            HideHidden := false;
        CurrPage.SpareParts.PAGE.HideHiddenSpareParts(HideHidden);
        CurrPage.SpareParts.PAGE.Update(false);
    end;

    trigger OnAfterGetRecord()
    begin
        if Rec.Type = Rec.Type::Dimension then
            bShowDimCode := true
        else
            bShowDimCode := false;
        if Rec.Type = Rec.Type::Resource then
            bEditEquipment := false
        else
            bEditEquipment := true;
        if Rec.Type = Rec.Type::Document then
            ShowDocFields := true
        else
            ShowDocFields := false;

        if Rec.Type = Rec.Type::"Occupational safety" then
            ShowASI := true
        else
            ShowASI := false;
        // DAKO++
        ShowEntries := true;
        if Rec.Type = Rec.Type::Document then begin
            UserSetup.Get(UserId);
            ShowEntries := UserSetup."HISEquipment Admin";
        end;
        // DAKO--

        //SetRecordIDInFactBoxes;

        // if FilePlanActive then
        //     CurrPage.FilePlan.PAGE.InitECMBridge(Rec.TableName, Rec.GetPosition(false), 0, 0, false, CurrPage.ObjectId);
    end;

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

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec.Status_old := Rec.Status_old::new;
        Rec.Status := Rec.Status::ready;
        Rec."Block Reason" := Rec."Block Reason"::Empty;
    end;

    // trigger OnNextRecord(Steps: Integer): Integer
    // begin
    //     Rec.Next(Steps);
    //     if FilePlanActive then begin
    //         CurrPage.FilePlan.PAGE.InitECMBridge(Rec.TableName, Rec.GetPosition(false), 0, 0, true, CurrPage.ObjectId);
    //         CurrPage.FilePlan.PAGE.ArchiveActionFileplan();
    //     end;
    //     exit(Steps);
    // end;

    trigger OnOpenPage()
    var
    //ECMManagementLoc: Codeunit "ECM Management";
    begin
        Rec.SetDateFilter;
        // ToDo : ECM Integration
        // FilePlanActive := ECMManagementLoc.ECMActive(DATABASE::HISEquipment, 2);
        // QueryActive := ECMManagementLoc.ECMActive(DATABASE::HISEquipment, 1);

        bShowDimCode := Rec.Type = Rec.Type::Dimension;
        bEditEquipment := Rec.Type = Rec.Type::Resource;
        ShowDocFields := Rec.Type = Rec.Type::Document;
        ShowASI := Rec.Type = Rec.Type::"Occupational safety";
        // DAKO++
        ShowEntries := true;
        UserSetup.Get(UserId);
        if Rec.Type = Rec.Type::Document then
            ShowEntries := UserSetup."HISEquipment Admin";
    end;

    var
        bShowDimCode: Boolean;
        bEditEquipment: Boolean;
        ErrTestTypeExists: Label 'Test %1 already exists.';
        ErrResourceIsResponsible: Label 'Resource %1 is already responsible.';
        ErrTypeResource: Label 'Type Resource is not allowed for %1.';
        ErrOrderLineExists: Label 'Order Line %1 %2 already exists.';
        ConfTextScrapped: Label 'All open Test Entries will be closed. Dou you want to continue?';

        FilePlanActive: Boolean;

        QueryActive: Boolean;
        GeneralLib: Codeunit KVSKBAGeneralLib;
        ConfCopyEq: Label 'Do you want to Copy %1 %2 to a new ID?';
        HideHidden: Boolean;
        UserSetup: Record "User Setup";
        SparePart: Record "HISEquipment Spare Part";
        JobSetup: Record "Jobs Setup";

        ShowEntries: Boolean;

        ShowDocFields: Boolean;

        ShowASI: Boolean;

    local procedure HISGetNextTestType(): Code[20]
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

    // local procedure SetRecordIDInFactBoxes()
    // begin
    //     CurrPage.RecLinkDropBox.PAGE.SetRecordID(Rec.RecordId);
    //     CurrPage.RecLinkList.PAGE.SetRecordID(Rec.RecordId);
    // end;
}

#pragma implicitwith restore

