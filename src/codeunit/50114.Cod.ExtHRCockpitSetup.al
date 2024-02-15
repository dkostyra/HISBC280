codeunit 50114 "HISExt. HR Cockpit Setup"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-11  stw     208          Add "Use No. from Employee" - For Res/ for Vendor


    trigger OnRun()
    begin
    end;
    // ToDo : Missing Events

    [EventSubscriber(ObjectType::Table, 5025890, 'OnBeforeValidateEvent', 'KVSPSATC No. Series Vendor', false, false)]
    local procedure CheckUseNoFromEmployeeVendorBeforeValidateNoSeries(var Rec: Record "KVSPSAHR Cockpit Setup"; var xRec: Record "KVSPSAHR Cockpit Setup"; CurrFieldNo: Integer)
    begin
        if Rec."KVSPSATC No. Series Vendor" <> '' then begin
            Rec.TestField("HISUseNofromEmployeeVendor", false);
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5025890, 'OnBeforeValidateEvent', 'HISUseNofromEmployeeVendor', false, false)]
    local procedure TestEmptyNoSeriesVendorBeforeValidateUseNoFromEmployeeVendor(var Rec: Record "KVSPSAHR Cockpit Setup"; var xRec: Record "KVSPSAHR Cockpit Setup"; CurrFieldNo: Integer)
    begin
        if Rec."HISUseNofromEmployeeVendor" then begin
            Rec.TestField("KVSPSATC No. Series Vendor", '');
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5025890, 'OnBeforeValidateEvent', 'HISUse No. from Employee/Res.', false, false)]
    local procedure TestEmptyNoSeriesVendorBeforeValidateUseNoFromEmployeeRes(var Rec: Record "KVSPSAHR Cockpit Setup"; var xRec: Record "KVSPSAHR Cockpit Setup"; CurrFieldNo: Integer)
    begin
        if Rec."HISUse No. from Employee/Res." then begin
            Rec.TestField("KVSPSATC No. Series Vendor", '');
        end;
    end;
}

