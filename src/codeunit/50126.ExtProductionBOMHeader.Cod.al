codeunit 50126 "HISExt. Production BOM Header"
{
    internal procedure UpdateUnitPriceAndWeightInBOMLine(var ProductionBOMHeaderVar: Record "Production BOM Header")
    var
        ItemLoc: Record Item;
        ProdBOMHeaderLoc: Record "Production BOM Header";
        ProdBOMLineLoc: Record "Production BOM Line";
        VersionMgt: Codeunit VersionManagement;
        ActiveVersionCodeLoc: Code[20];
    begin
        if ProductionBOMHeaderVar.Status in [ProductionBOMHeaderVar.Status::Certified, ProductionBOMHeaderVar.Status::Closed] then
            ProductionBOMHeaderVar.TestField(Status, ProductionBOMHeaderVar.Status::"Under Development");
        ProdBOMHeaderLoc := ProductionBOMHeaderVar;
        ProdBOMHeaderLoc.SetRecFilter();
        ActiveVersionCodeLoc := VersionMgt.GetBOMVersion(ProductionBOMHeaderVar."No.", WorkDate(), true);

        ProdBOMLineLoc.SetRange("Production BOM No.", ProdBOMHeaderLoc."No.");
        ProdBOMLineLoc.SetRange("Version Code", ActiveVersionCodeLoc);
        if ProdBOMLineLoc.FindSet() then
            repeat
                if ProdBOMLineLoc.Type = ProdBOMLineLoc.Type::Item then
                    if ItemLoc.Get(ProdBOMLineLoc."No.") then begin
                        ProdBOMLineLoc.Validate("HISNet Weight", ItemLoc."Net Weight");
                        ProdBOMLineLoc.Validate("HISUnit Cost", ItemLoc."Unit Cost");
                        ProdBOMLineLoc.Validate("HISGross Weight", ItemLoc."Gross Weight");
                        ProdBOMLineLoc.Modify();
                    end;
            until ProdBOMLineLoc.Next() = 0;
    end;

    internal procedure UpdateDescriptionInBOMLine(var ProductionBOMHeaderVar: Record "Production BOM Header")
    var
        ItemLoc: Record Item;
        ProdBOMHeaderLoc: Record "Production BOM Header";
        ProdBOMLineLoc: Record "Production BOM Line";
        VersionMgt: Codeunit VersionManagement;
        ActiveVersionCodeLoc: Code[20];
    begin
        if ProductionBOMHeaderVar.Status in [ProductionBOMHeaderVar.Status::Certified, ProductionBOMHeaderVar.Status::Closed] then
            ProductionBOMHeaderVar.TestField(Status, ProductionBOMHeaderVar.Status::"Under Development");
        ProdBOMHeaderLoc := ProductionBOMHeaderVar;
        ProdBOMHeaderLoc.SetRecFilter();
        ActiveVersionCodeLoc := VersionMgt.GetBOMVersion(ProductionBOMHeaderVar."No.", WorkDate(), true);

        ProdBOMLineLoc.SetRange("Production BOM No.", ProdBOMHeaderLoc."No.");
        ProdBOMLineLoc.SetRange("Version Code", ActiveVersionCodeLoc);
        if ProdBOMLineLoc.FindSet() then
            repeat
                if ProdBOMLineLoc.Type = ProdBOMLineLoc.Type::Item then
                    if ItemLoc.Get(ProdBOMLineLoc."No.") then begin
                        ProdBOMLineLoc.Description := ItemLoc.Description;
                        ProdBOMLineLoc.Modify();
                    end;
            until ProdBOMLineLoc.Next() = 0;
    end;
}
