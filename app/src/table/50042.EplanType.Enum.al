enum 50041 HISEPlanLogType
{
    Extensible = true;

    value(0; " ") { Caption = ' ', Locked = true; }
    value(1; ItemImport) { Caption = 'Item Import'; }
    value(2; ItemExport) { Caption = 'Item Export'; }
    value(3; BOMImport) { Caption = 'BOM Import'; }
    value(4; BOMExport) { Caption = 'BOM Export'; }
    value(5; ItemCreated) { Caption = 'Item Created'; }
    value(6; BOMCreated) { Caption = 'BOM Created'; }
    value(7; ItemModified) { Caption = 'Item modified'; }
    value(8; BOMModified) { Caption = 'BOM modified'; }
    value(9; Error) { Caption = 'Error;'; }
}
