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

    [EventSubscriber(ObjectType::Table, 5025890, 'OnBeforeValidateEvent', 'No. Series Vendor', false, false)]
    local procedure CheckUseNoFromEmployeeVendorBeforeValidateNoSeries(var Rec: Record "HR Cockpit Setup"; var xRec: Record "HR Cockpit Setup"; CurrFieldNo: Integer)
    begin
        if Rec."No. Series Vendor" <> '' then begin
            Rec.TestField("Use No. from Employee/Vendor", false);
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5025890, 'OnBeforeValidateEvent', 'Use No. from Employee/Vendor', false, false)]
    local procedure TestEmptyNoSeriesVendorBeforeValidateUseNoFromEmployeeVendor(var Rec: Record "HR Cockpit Setup"; var xRec: Record "HR Cockpit Setup"; CurrFieldNo: Integer)
    begin
        if Rec."Use No. from Employee/Vendor" then begin
            Rec.TestField("No. Series Vendor", '');
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5025890, 'OnBeforeValidateEvent', 'Use No. from Employee/Res.', false, false)]
    local procedure TestEmptyNoSeriesVendorBeforeValidateUseNoFromEmployeeRes(var Rec: Record "HR Cockpit Setup"; var xRec: Record "HR Cockpit Setup"; CurrFieldNo: Integer)
    begin
        if Rec."Use No. from Employee/Res." then begin
            Rec.TestField("No. Series Vendor", '');
        end;
    end;
}

