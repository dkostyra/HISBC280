codeunit 50126 "HISExt. Production BOM Header"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-16  stw     709          917          Insert new function UpdateUnitPriceAndWeightInBOMLine
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS083  2020-05-14  DAKO    KVS917       UpdateUnitPriceAndWeightInBOMLine Gross Weight
    //                                               CalcFormula for Total Weight per Total Gross Weight of BOM Lines
    // 002 HIS330  2021-09-09  DAKO    200056301    New Function "UpdateDescriptionInBOMLine"


    trigger OnRun()
    begin
    end;

    [Scope('Internal')]
    procedure UpdateUnitPriceAndWeightInBOMLine(var ProductionBOMHeaderVar: Record "Production BOM Header")
    var
        ProdBOMHeaderLoc: Record "Production BOM Header";
        ProdBOMLineLoc: Record "Production BOM Line";
        ItemLoc: Record Item;
        VersionMgt: Codeunit VersionManagement;
        ActiveVersionCodeLoc: Code[20];
    begin
        if ProductionBOMHeaderVar.Status in [ProductionBOMHeaderVar.Status::Certified, ProductionBOMHeaderVar.Status::Closed] then begin
            ProductionBOMHeaderVar.TestField(Status, ProductionBOMHeaderVar.Status::"Under Development");
        end;
        ProdBOMHeaderLoc := ProductionBOMHeaderVar;
        ProdBOMHeaderLoc.SetRecFilter;
        ActiveVersionCodeLoc := VersionMgt.GetBOMVersion(ProductionBOMHeaderVar."No.", WorkDate, true);

        ProdBOMLineLoc.SetRange("Production BOM No.", ProdBOMHeaderLoc."No.");
        ProdBOMLineLoc.SetRange("Version Code", ActiveVersionCodeLoc);
        if ProdBOMLineLoc.FindSet then begin
            repeat
                if ProdBOMLineLoc.Type = ProdBOMLineLoc.Type::Item then begin
                    if ItemLoc.Get(ProdBOMLineLoc."No.") then begin
                        ProdBOMLineLoc.Validate("Net Weight", ItemLoc."Net Weight");
                        ProdBOMLineLoc.Validate("Unit Cost", ItemLoc."Unit Cost");
                        ProdBOMLineLoc.Validate("Gross Weight", ItemLoc."Gross Weight");
                        ProdBOMLineLoc.Modify;
                    end;
                end;
            until ProdBOMLineLoc.Next = 0;
        end;
    end;

    [Scope('Internal')]
    procedure UpdateDescriptionInBOMLine(var ProductionBOMHeaderVar: Record "Production BOM Header")
    var
        ProdBOMHeaderLoc: Record "Production BOM Header";
        ProdBOMLineLoc: Record "Production BOM Line";
        ItemLoc: Record Item;
        VersionMgt: Codeunit VersionManagement;
        ActiveVersionCodeLoc: Code[20];
    begin
        if ProductionBOMHeaderVar.Status in [ProductionBOMHeaderVar.Status::Certified, ProductionBOMHeaderVar.Status::Closed] then begin
            ProductionBOMHeaderVar.TestField(Status, ProductionBOMHeaderVar.Status::"Under Development");
        end;
        ProdBOMHeaderLoc := ProductionBOMHeaderVar;
        ProdBOMHeaderLoc.SetRecFilter;
        ActiveVersionCodeLoc := VersionMgt.GetBOMVersion(ProductionBOMHeaderVar."No.", WorkDate, true);

        ProdBOMLineLoc.SetRange("Production BOM No.", ProdBOMHeaderLoc."No.");
        ProdBOMLineLoc.SetRange("Version Code", ActiveVersionCodeLoc);
        if ProdBOMLineLoc.FindSet then begin
            repeat
                if ProdBOMLineLoc.Type = ProdBOMLineLoc.Type::Item then begin
                    if ItemLoc.Get(ProdBOMLineLoc."No.") then begin
                        ProdBOMLineLoc.Description := ItemLoc.Description;
                        ProdBOMLineLoc.Modify;
                    end;
                end;
            until ProdBOMLineLoc.Next = 0;
        end;
    end;
}

