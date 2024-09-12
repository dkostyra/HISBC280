pageextension 50132 "HISCatalog Item List" extends "Catalog Item List"
{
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

                trigger OnAction()
                var
                    HISNonstockItemMgt: Codeunit "HIS Nonstock Item Mgt.";
                begin
                    HISNonstockItemMgt.OnAfterImportNSItem();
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
                    HISNonstockItemMgt.DeleteObsoleteNSItems();
                end;
            }
            action("HISExcel Export/Import")
            {
                ApplicationArea = All;
                Caption = 'Excel Import/Export';
                Image = Excel;

                trigger OnAction()
                var
                    ExcelMappingHeader: Record "HISExcel Mapping Header";
                begin
                    ExcelMappingHeader.RunExcelDefinition(Page::"Catalog Item Card");
                end;
            }
        }
        addfirst(Category_Process)
        {
            actionref("HISExcel Export/Import_Promoted"; "HISExcel Export/Import")
            {
            }
        }
        addlast(Category_Process)
        {
            actionref("HISUpdate Item_Promoted"; "HISUpdate Item")
            {
            }
        }
    }
}
