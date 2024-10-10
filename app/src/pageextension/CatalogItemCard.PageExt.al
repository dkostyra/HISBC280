pageextension 50131 "HISCatalog Item Card" extends "Catalog Item Card"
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
                ShowMandatory = true;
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

                trigger OnAction()
                var
                    HISNonstockItemMgtLoc: Codeunit "HISNonstockItemMgt";
                begin
                    HISNonstockItemMgtLoc.OnAfterImportNSItem();
                end;
            }
            action("HISDelete Obsolete Nonstock Items")
            {
                ApplicationArea = All;
                Caption = 'Delete Obsolete Nonstock Items';
                Image = DeleteExpiredComponents;

                trigger OnAction()
                var
                    HISNonstockItemMgtLoc: Codeunit "HISNonstockItemMgt";
                begin
                    HISNonstockItemMgtLoc.DeleteObsoleteNSItems();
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
