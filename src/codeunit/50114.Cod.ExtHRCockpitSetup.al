codeunit 50114 "HISExt. HR Cockpit Setup"
{
    // ToDo : Missing Events

    [EventSubscriber(ObjectType::Table, Database::"KVSPSAHR Cockpit Setup", 'OnBeforeValidateEvent', 'KVSPSATC No. Series Vendor', false, false)]
    local procedure CheckUseNoFromEmployeeVendorBeforeValidateNoSeries(var Rec: Record "KVSPSAHR Cockpit Setup"; var xRec: Record "KVSPSAHR Cockpit Setup"; CurrFieldNo: Integer)
    begin
        if Rec."KVSPSATC No. Series Vendor" <> '' then
            Rec.TestField(HISUseNofromEmployeeVendor, false);
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSAHR Cockpit Setup", 'OnBeforeValidateEvent', 'HISUseNofromEmployeeVendor', false, false)]
    local procedure TestEmptyNoSeriesVendorBeforeValidateUseNoFromEmployeeVendor(var Rec: Record "KVSPSAHR Cockpit Setup"; var xRec: Record "KVSPSAHR Cockpit Setup"; CurrFieldNo: Integer)
    begin
        if Rec.HISUseNofromEmployeeVendor then
            Rec.TestField("KVSPSATC No. Series Vendor", '');
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSAHR Cockpit Setup", 'OnBeforeValidateEvent', 'HISUse No. from Employee/Res.', false, false)]
    local procedure TestEmptyNoSeriesVendorBeforeValidateUseNoFromEmployeeRes(var Rec: Record "KVSPSAHR Cockpit Setup"; var xRec: Record "KVSPSAHR Cockpit Setup"; CurrFieldNo: Integer)
    begin
        if Rec."HISUse No. from Employee/Res." then
            Rec.TestField("KVSPSATC No. Series Vendor", '');
    end;
}
