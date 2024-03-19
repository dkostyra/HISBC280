pageextension 50131 "HISCatalog Item Card" extends "Catalog Item Card"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSTECHNIK GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS263  2021-05-18  DAKO    200050702    New Fields
    //                                             - "Description 2"
    //                                             - "Vendor Name"
    //                                             - "GTIN"
    //                                             - "Obsolete"
    //                                             - "Import Date"
    //                                             - "Created Date/Time"
    //                                             - "Treated"
    //                                             - Qty. per Unit of Measure
    //                                             New Actions
    layout
    {
        addafter("Vendor No.")
        {
            field("HISVendor Name"; Rec."HISVendor Name")
            {
                ApplicationArea = All;

            }
        }
        addafter(Description)
        {
            field("HISDescription 2"; Rec."HISDescription 2")
            {
                ApplicationArea = All;

            }
        }
        addafter("Last Date Modified")
        {
            field("HISCreation DateTime"; Rec."HISCreation DateTime")
            {
                ApplicationArea = All;

            }
            field(HISObsolete; Rec.HISObsolete)
            {
                ApplicationArea = All;

            }
            field(HISTreated; Rec.HISTreated)
            {
                ApplicationArea = All;

            }
            field(HISGTIN; Rec.HISGTIN)
            {
                ApplicationArea = All;

            }
        }
        addafter("Unit Price")
        {
            field("HISQty. per Unit of Measure"; Rec."HISQty. per Unit of Measure")
            {
                ApplicationArea = All;

            }
        }
    }
    actions
    {
        addafter("&Create Item")
        {
            action("HISUpdate Item")
            {
                ApplicationArea = All;
                Caption = 'Update Items';

                Image = UpdateDescription;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    HISNonstockItemMgtLoc: Codeunit "HIS Nonstock Item Mgt.";
                begin
                    // HIS200.DAKO++
                    HISNonstockItemMgtLoc.OnAfterImportNSItem();
                    // HIS200.DAKO--
                end;
            }
            action("HISDelete Obsolete Nonstock Items")
            {
                ApplicationArea = All;
                Caption = 'Delete Obsolete Nonstock Items';

                Image = DeleteExpiredComponents;

                trigger OnAction()
                var
                    HISNonstockItemMgtLoc: Codeunit "HIS Nonstock Item Mgt.";
                begin
                    // HIS200.DAKO++
                    HISNonstockItemMgtLoc.DeleteObsoleteNSItems();
                    // HIS200.DAKO--
                end;
            }
            action("HISExcel Export/Import")
            {
                ApplicationArea = All;
                Caption = 'Excel Import/Export';

                Image = Excel;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    irExcelMapHeader: Record "HISExcel Mapping Header";
                    iExcelMapList: Page "HISExcel Mapping List";
                    TextErrExcelMap: Label 'No Excel Import/Export Definition found';
                begin
                    // HIS200.DAKO++
                    Rec.FilterGroup(0);
                    irExcelMapHeader.SetRange("Page ID", Page::"Catalog Item Card");
                    irExcelMapHeader.SetRange(Status, irExcelMapHeader.Status::Released);
                    Rec.FilterGroup(2);
                    if not irExcelMapHeader.FindFirst() then
                        Error(TextErrExcelMap);
                    iExcelMapList.SetTableView(irExcelMapHeader);
                    iExcelMapList.RunModal();
                    // HIS200.DAKO--
                end;
            }
        }
    }
}

