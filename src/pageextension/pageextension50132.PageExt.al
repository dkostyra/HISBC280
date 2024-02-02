#pragma implicitwith disable
pageextension 50132 HISpageextension50132 extends "Catalog Item List"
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
    //                                             - "Treated"
    //                                             And several Actions...
    layout
    {
        addafter("Vendor No.")
        {
            field("HISVendor Name"; Rec."HISVendor Name")
            {
                Description = 'HIS New';
            }
        }
        addafter(Description)
        {
            field("HISDescription 2"; Rec."HISDescription 2")
            {
                Description = 'HIS New';
            }
        }
        addafter("Bar Code")
        {
            field(HISGTIN; Rec.HISGTIN)
            {
                Description = 'HIS New';
            }
            field(HISObsolete; Rec.hisObsolete)
            {
                Description = 'HIS New';
            }
            field(HISTreated; Rec.hisTreated)
            {
                Description = 'HIS New';
            }
        }
    }
    actions
    {
        addfirst(processing)
        {
            action("HISUpdate Item")
            {
                Caption = 'Update Items';
                Description = 'HIS New';
                Image = UpdateDescription;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    HISNonstockItemMgt: Codeunit "HIS Nonstock Item Mgt.";
                begin
                    // HIS200.DAKO++
                    HISNonstockItemMgt.OnAfterImportNSItem;
                    // HIS200.DAKO--
                end;
            }
            action("HISDelete Obsolete Nonstock Items")
            {
                Caption = 'Delete Obsolete Nonstock Items';
                Description = 'HIS New';
                Image = DeleteExpiredComponents;

                trigger OnAction()
                var
                    HISNonstockItemMgt: Codeunit "HIS Nonstock Item Mgt.";
                begin
                    // HIS200.DAKO++
                    HISNonstockItemMgt.DeleteObsoleteNSItems;
                    // HIS200.DAKO--
                end;
            }
            action("HISExcel Export/Import")
            {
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
                    irExcelMapHeader.FilterGroup(0);
                    irExcelMapHeader.SetRange("Page ID", PAGE::"Catalog Item Card");
                    irExcelMapHeader.SetRange(Status, irExcelMapHeader.Status::Released);
                    irExcelMapHeader.FilterGroup(2);
                    if not irExcelMapHeader.FindFirst then
                        Error(TextErrExcelMap);
                    iExcelMapList.SetTableView(irExcelMapHeader);
                    iExcelMapList.RunModal;
                    // HIS200.DAKO--
                end;
            }
        }
    }
}

#pragma implicitwith restore

