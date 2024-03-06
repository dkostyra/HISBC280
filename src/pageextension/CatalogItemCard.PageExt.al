#pragma implicitwith disable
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
                Description = 'HIS New';
            }
        }
        addafter(Description)
        {
            field("HISDescription 2"; Rec."HISDescription 2")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
        }
        addafter("Last Date Modified")
        {
            field("HISCreation DateTime"; Rec."HISCreation DateTime")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
            field(HISObsolete; Rec.HISObsolete)
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
            field(HISTreated; Rec.HISTreated)
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
            field(HISGTIN; Rec.HISGTIN)
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
        }
        addafter("Unit Price")
        {
            field("HISQty. per Unit of Measure"; Rec."HISQty. per Unit of Measure")
            {
                ApplicationArea = All;
                Description = 'HIS New';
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
                Description = 'HIS NEw';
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
                Description = 'HIS New';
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
                Description = 'HIS New';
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

#pragma implicitwith restore
