page 50059 "HISHLG Sales Budget view List"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 ?       ?           DAKO    ?            ?

    PageType = List;
    SourceTable = "HLG Sales Budget view";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Job No."; "Job No.")
                {
                }
                field(Type; Type)
                {
                }
                field("No."; "No.")
                {
                }
                field("Starting Date"; "Starting Date")
                {
                }
                field(Description; Description)
                {
                }
                field("Progress Status"; CalcProgressStatus)
                {
                    Caption = 'Progress Status';
                }
                field("Direct Unit Cost (LCY)"; "Direct Unit Cost (LCY)")
                {
                }
                field("Unit Cost (LCY)"; "Unit Cost (LCY)")
                {
                }
                field("Total Cost (LCY)"; "Total Cost (LCY)")
                {
                }
                field("Unit Price (LCY)"; "Unit Price (LCY)")
                {
                }
                field("Date Filter"; "Date Filter")
                {
                }
                field("Job Budget Name"; "Job Budget Name")
                {
                }
                field("Version No."; "Version No.")
                {
                }
                field("PSP Line No."; "PSP Line No.")
                {
                }
                field("Line No."; "Line No.")
                {
                }
                field("Work Package Code"; "Work Package Code")
                {
                }
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                }
                field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                {
                }
                field("Qty. in Requ.-Lines (Base)"; "Qty. in Requ.-Lines (Base)")
                {
                }
                field("Unit of Measure Code"; "Unit of Measure Code")
                {
                }
                field("Invoicing Quantity (Base)"; "Invoicing Quantity (Base)")
                {
                }
                field("Description 2"; "Description 2")
                {
                }
                field("Purchase By Vendor"; "Purchase By Vendor")
                {
                }
                field("To-Do No."; "To-Do No.")
                {

                    trigger OnAssistEdit()
                    begin
                        // START PSA050.stw
                        //StartToDoNoSearch;
                        // STOP PSA050.stw
                    end;
                }
                field("Estimated Amt to Compl. (LCY)"; "Estimated Amt to Compl. (LCY)")
                {
                }
                field("Unit Price (ICY)"; "Unit Price (ICY)")
                {
                }
                field("Vendor Item No."; "Vendor Item No.")
                {
                }
                field("Purch. Quote No."; "Purch. Quote No.")
                {
                }
                field("Requested Receipt Date"; "Requested Receipt Date")
                {
                }
                field("Ship-to Vendor Addr. Code"; "Ship-to Vendor Addr. Code")
                {
                }
                field("Ship-to Customer Addr. Code"; "Ship-to Customer Addr. Code")
                {
                }
                field("Ship-to Job Address"; "Ship-to Job Address")
                {
                }
                field("Lead Time"; "Lead Time")
                {
                }
                field("Delivery offer valid until"; "Delivery offer valid until")
                {
                }
                field("Purch. Order No."; "Purch. Order No.")
                {
                }
                field("Remain. Order Quantity (Base)"; "Remain. Order Quantity (Base)")
                {
                }
                field("Vendor Order No."; "Vendor Order No.")
                {
                }
                field("Promised Receipt Date"; "Promised Receipt Date")
                {
                }
                field("Purch. Invoice No."; "Purch. Invoice No.")
                {
                }
                field("Invoiced Quantity (Base)"; "Invoiced Quantity (Base)")
                {
                }
                field("Purchase Amount (LCY)"; "Purchase Amount (LCY)")
                {
                }
                field("Sales Amount (LCY)"; "Sales Amount (LCY)")
                {
                }
                field("Receipt No."; "Receipt No.")
                {
                }
                field("Qty. Received"; "Qty. Received")
                {
                }
                field("Serial No."; "Serial No.")
                {
                }
                field("Receipt Date"; "Receipt Date")
                {
                }
                field("Sales Quote No."; "Sales Quote No.")
                {
                }
                field("Shipment Offer valid until"; "Shipment Offer valid until")
                {
                }
                field("Lead Time Sales"; "Lead Time Sales")
                {
                }
                field("Quote Printed after Mod."; "Quote Printed after Mod.")
                {
                }
                field("Sales Order No."; "Sales Order No.")
                {
                }
                field("Customer Reference"; "Customer Reference")
                {
                }
                field("Promised Shipment Date"; "Promised Shipment Date")
                {
                }
                field("Order Printed after Mod."; "Order Printed after Mod.")
                {
                }
                field("Sales Invoice No."; "Sales Invoice No.")
                {
                }
                field("Open Balance"; "Open Balance")
                {
                }
                field("Shipment Date"; "Shipment Date")
                {
                }
                field("Sales Shipment No."; "Sales Shipment No.")
                {
                }
                field("No. Printed Sales Shpt."; "No. Printed Sales Shpt.")
                {
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetCurrRecord()
    begin
        SetEditable;
    end;

    trigger OnAfterGetRecord()
    var
        rVendor: Record Vendor;
    begin
        // HIS111.DAKO++
        if rVendor.Get("Purchase By Vendor") then
            tVendorName := rVendor.Name
        else
            tVendorName := '';
        // HIS111.DAKO--
    end;

    trigger OnInit()
    begin
        // START PSA044.stw
        // all Editable := TRUE lines replaced by
        IsWorkPackageLine := true;
        // STOP PSA044.stw
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        // Start psa048.mr
        if (ActPSPLine.Type <> ActPSPLine.Type::"Work Package") or ActPSPLine.Milestone then begin
            Error(C_PSA002);
        end;
        // Stop psa048.mr
    end;

    var
        ActPSPLine: Record "PSA Job PSP Line";
        [InDataSet]
        IsWorkPackageLine: Boolean;
        tVendorName: Text[50];
        C_PSA001: Label 'You have to choose a valid resource or resource group.';
        C_PSA002: Label 'Budget Lines only for Work Packages which are not a milesone.';
        C_PSA003: Label 'Do you really want to change the current ressource ?';
        C_PSA004: Label 'Transaction break';
        C_PSA005: Label 'PSP-Line Status is quote.';

    local procedure ShowResListWithSkill()
    var
        FormResListbySkill: Page "Res.-List by Skill";
    begin
        FormResListbySkill.SetPSAJobPSPLineData(
          GetRangeMin("Job No."),
          GetRangeMin("Job Budget Name"),
          GetRangeMin("Version No."),
          GetRangeMin("PSP Line No."));
        FormResListbySkill.RunModal;
        Clear(FormResListbySkill);
    end;

    local procedure ShowQtyAllocated()
    var
        JobBudgetLine: Record "PSA Job Budget Line";
        JobQtyAllocatedForm: Page "PSA Job Quantity Allocated";
    begin
        JobBudgetLine.SetRange("Job No.", "Job No.");
        JobBudgetLine.SetRange("Job Budget Name", "Job Budget Name");
        JobBudgetLine.SetRange("Version No.", "Version No.");
        JobBudgetLine.SetRange("PSP Line No.", "PSP Line No.");

        JobQtyAllocatedForm.SetTableView(JobBudgetLine);
        JobQtyAllocatedForm.RunModal;
        Clear(JobQtyAllocatedForm);
    end;

    local procedure SetEditable()
    begin
        ActPSPLine.Reset;
        if not ActPSPLine.Get("Job No.", "Job Budget Name", "Version No.", "PSP Line No.") then
            ActPSPLine.Init;

        // START PSA044.stw
        IsWorkPackageLine := ActPSPLine.Type = ActPSPLine.Type::"Work Package";
        // Start psa048.mr
        if ActPSPLine.Milestone then
            IsWorkPackageLine := false;
        // Stop psa048.mr
        if not IsWorkPackageLine then begin
            "Starting Date" := 0D;
            //"Ending Date" := 0D;
        end;
        // STOP PSA044.stw
    end;

    local procedure ShowResCapPlan()
    var
        ResLoc: Record Resource;
        ResGroupLoc: Record "Resource Group";
        CapPlanLoc: Page "Res. Capacity Plan";
        ResNoLoc: Code[20];
        ValidResLoc: Boolean;
        PeriodTypeLoc: Option Day,Week,Month,Quarter,Year,"Accounting Period";
    begin
        ValidResLoc := false;

        PeriodTypeLoc := PeriodTypeLoc::Week;

        repeat
            Clear(CapPlanLoc);
            if "Starting Date" <> 0D then
                CapPlanLoc.SetDateFilter("Starting Date", PeriodTypeLoc);
            CapPlanLoc.LookupMode(true);
            if not (CapPlanLoc.RunModal = ACTION::LookupOK) then
                exit;
            CapPlanLoc.TransferValue(ResNoLoc);
            if ResLoc.Get(ResNoLoc) then begin
                ValidResLoc := true;
                Validate(Type, Type::Resource);
                Validate("No.", ResLoc."No.");
            end else
                if ResGroupLoc.Get(ResNoLoc) then begin
                    ValidResLoc := true;
                    Validate(Type, Type::"Group (Resource)");
                    Validate("No.", ResGroupLoc."No.");
                end;
            if not ValidResLoc then
                Message(C_PSA001);
        until ValidResLoc;

        if "Line No." <> 0 then
            if (xRec."No." <> '') and (xRec."No." <> Rec."No.") then
                if not Confirm(C_PSA003) then
                    Error(C_PSA004);

        CurrPage.Update;
    end;

    local procedure ShowResJob()
    var
        JobLoc: Record Job;
        ResAllPerJobLoc: Page "Resource Allocated per Job";
    begin
        TestField(Type, Type::Resource);
        JobLoc.SetFilter("Resource Filter", "No.");
        ResAllPerJobLoc.SetTableView(JobLoc);
        ResAllPerJobLoc.RunModal;
    end;

    local procedure ShowResGrpJob()
    var
        JobLoc: Record Job;
        ResGrAllPerJobLoc: Page "Res. Gr. Allocated per Job";
    begin
        TestField(Type, Type::"Group (Resource)");
        JobLoc.SetFilter("Resource Gr. Filter", "No.");
        ResGrAllPerJobLoc.SetTableView(JobLoc);
        ResGrAllPerJobLoc.RunModal;
    end;
}

