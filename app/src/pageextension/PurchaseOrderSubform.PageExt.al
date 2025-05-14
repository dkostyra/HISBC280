pageextension 50031 "HISPurchase Order Subform" extends "Purchase Order Subform"
{
    // #1..125
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS012  2019-10-04  DAKO                 Field "Order Line Relationship" added.
    // 002 HIS031  2019-11-14  DAKO    950          Field "Job Purchase w. Inventory" added.
    // 003 HIS173  2021-01-14  DAKO    200042558    Field "Vendor Item No." added.
    // 006 HIS203  2021-02-08  DAKO    200045378    New Field "Gen. Prod. Posting Group"
    // 007 HIS215  2021-02-25  DAKO    200045601    New Page Action "Equipment Card"
    // 008 HIS226  2021-03-09  DAKO    HIS226       New Field "Purch. Account"
    // 009 HIS259  2021-05-17  DAKO    200044608    New Field "Causer of Demand Name"
    // 010 HIS317  2021-09-02  DAKO    200053195    New Fields "Guarantee Statement No.", "Guarantee Statement Status"
    // 011 HIS343  2021-10-07  DAKO    200058033    Enter Quantity for Equipment
    // 012 HIS     2022-05-17  DAKO    Merge        New Field "Eeceipt not later than"
    //                                              New Page Action "Equipment Group"
    // 013 HIS     2022-09-20  DAKO                 New Field "Description 2"
    layout
    {
        modify("Unit Price (LCY)")
        {
            Editable = false;
        }
        modify("Indirect Cost %")
        {
            Editable = false;
        }
        addafter("No.")
        {
            field("HISNo. 2"; Rec."HISNo. 2")
            {
                ApplicationArea = All;
            }
        }
        addafter("No.")
        {
            field("HISVendor Item No."; Rec."Vendor Item No.")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
        addafter(Description)
        {
            field("HISDescription 2"; Rec."Description 2")
            {
                ApplicationArea = All;
            }
        }
        addafter("Qty. Assigned")
        {
            field("HISOrder Line Relationship"; Rec."HISOrder Line Relationship")
            {
                ApplicationArea = All;
                AssistEdit = false;
                BlankZero = true;
                DrillDown = false;
                Editable = false;
                Lookup = true;
                LookupPageId = "HISPurchase Line Relationships";
            }
        }
        addafter("Job Line Disc. Amount (LCY)")
        {
            field("HISJob Purchase w. Inventory"; Rec.KVSPSAJobPurchWInventory)
            {
                ApplicationArea = All;
                Description = 'HIS Visible TRUE';
                Visible = true;
            }
        }
        addafter("Item Reference No.")
        {
            field("HISCustomer Reference"; Rec."HISCustomer Reference")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
        addafter("Lead Time Calculation")
        {
            field("HISReceipt not later than"; Rec."HISReceipt not later than")
            {
                ApplicationArea = All;
            }
        }
        addafter(ShortcutDimCode8)
        {
            field("HISGen. Prod. Posting Group"; Rec."Gen. Prod. Posting Group")
            {
                ApplicationArea = All;
                Editable = false;
                Visible = false;
            }
            field("HISPurch. Account"; Rec."HISPurch. Account")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISCauser of Demand Name"; Rec."HISCauser of Demand Name")
            {
                ApplicationArea = All;
            }
            field("HISGuarantee Statement No."; Rec."HISGuarantee Statement No.")
            {
                ApplicationArea = All;
            }
            field("HISGuarantee Statement Status"; Rec."HISGuarantee Statement Status")
            {
                ApplicationArea = All;
            }
        }
    }
    actions
    {
        //Unsupported feature: Code Insertion (VariableCollection) on "BlanketOrder(Action 29).OnAction".

        //trigger (Variable: lPurchaseHeader)()
        //Parameters and return type have not been exported.
        //begin
        /*
        */
        //end;

        //Unsupported feature: Code Modification on "BlanketOrder(Action 29).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        TestField("Blanket Order No.");
        PurchaseHeader.SetRange("No.","Blanket Order No.");
        if not PurchaseHeader.IsEmpty then begin
          BlanketPurchaseOrder.SetTableView(PurchaseHeader);
          BlanketPurchaseOrder.Editable := false;
          BlanketPurchaseOrder.Run;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        TestField("Blanket Order No.");
        lPurchaseHeader.SetRange("No.","Blanket Order No.");
        if not PurchaseHeader.IsEmpty then begin
          BlanketPurchaseOrder.SetTableView(lPurchaseHeader);
        #5..7
        */
        //end;
        addafter("Item Tracking Lines")
        {
            action("HISEquipment Card")
            {
                ApplicationArea = All;
                Caption = 'Equipment Card';
                Image = MaintenanceRegistrations;

                trigger OnAction()
                var
                    EquipmentLoc: Record HISEquipment;
                begin
                    EquipmentLoc.InsertFromPurchOrder(Rec);
                end;
            }
            action("HISEquipment Group")
            {
                ApplicationArea = All;
                Caption = 'Equipment Group';
                Image = MaintenanceRegistrations;

                trigger OnAction()
                var
                    pEqAss: Page "HISEquipment Assign";
                begin
                    pEqAss.LookupMode(true);
                    pEqAss.SetSourceDocument(0, Rec."Document No.");
                    pEqAss.RunModal();
                end;
            }
        }
        addfirst("F&unctions")
        {
            group(HISDescription)
            {
                Caption = 'Description ...';

                action(HISKeepDescription)
                {
                    ApplicationArea = All;
                    Caption = 'Keep Description';
                    ToolTip = 'Saves the value, so that the user is not asked if the purchase lines have to be recreated.';
                    Image = Description;
                    trigger OnAction()
                    var
                        SingleInstanceManagement: Codeunit HISSingleInstanceManagement;
                    begin
                        SingleInstanceManagement.SetDecision(Enum::HISDescriptionChoice::KeepDescription);
                    end;
                }
                action(HISOverwriteDescription)
                {
                    ApplicationArea = All;
                    Caption = 'Overwrite Description';
                    ToolTip = 'Saves the value, so that the user is not asked if the purchase lines have to be recreated.';
                    Image = UpdateDescription;

                    trigger OnAction()
                    var
                        SingleInstanceManagement: Codeunit HISSingleInstanceManagement;
                    begin
                        SingleInstanceManagement.SetDecision(Enum::HISDescriptionChoice::OverwriteDescription);
                    end;
                }
            }
        }
        addlast("F&unctions")
        {
            // This function substitutes the modification on Field "KVSPSAPurch. Inv. Led. Entries" OnDrillDown (function KVSPSAShowPurchInvLederEntries)
            // where the update of Work Package and Qty. (Base) is done before
            // The function returns an error if update is not possible
            action(HISUpdateWorkPackageAndQtyFromPurchInvLedgerEntry)
            {
                ApplicationArea = All;
                Caption = 'Update Work Package and Qty. from Purch. Inv. Ledger Entry';
                Image = RefreshLines;

                trigger OnAction()
                begin
                    Rec.UpdateQtyBaseAndWorkPackageCodeFromPurchInvLedgerEntry();
                end;
            }
        }
    }

    //Unsupported feature: Code Insertion (VariableCollection) on "OnNewRecord".

    //trigger (Variable: ApplicationAreaMgmtFacade)()
    //Parameters and return type have not been exported.
    //begin
    /*
    */
    //end;

    //Unsupported feature: Property Modification (Name) on "OnAfterValidateShortcutDimCode(PROCEDURE 27).PurchaseLine(Parameter 1000)".

    //Unsupported feature: Property Modification (Name) on "OnAfterValidateShortcutDimCode(PROCEDURE 27).ShortcutDimCode(Parameter 1001)".
}
