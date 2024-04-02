pageextension 50132 "HISCatalog Item List" extends "Catalog Item List"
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
        addafter("Bar Code")
        {
            field(HISGTIN; Rec.HISGTIN)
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
        }
    }
    actions
    {
        addfirst(Processing)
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
                    HISNonstockItemMgt: Codeunit "HIS Nonstock Item Mgt.";
                begin
                    // HIS200.DAKO++
                    HISNonstockItemMgt.OnAfterImportNSItem();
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
                    HISNonstockItemMgt: Codeunit "HIS Nonstock Item Mgt.";
                begin
                    // HIS200.DAKO++
                    HISNonstockItemMgt.DeleteObsoleteNSItems();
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
                    ExcelMappingHeader: Record "HISExcel Mapping Header";
                begin
                    ExcelMappingHeader.RunExcelDefinition(Page::"Catalog Item Card");
                end;
            }
        }
    }
}

