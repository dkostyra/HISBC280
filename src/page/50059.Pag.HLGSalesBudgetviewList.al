#pragma implicitwith disable
page 50059 "HISHLG Sales Budget view List"
{
    PageType = List;
    SourceTable = "HISHLG Sales Budget view";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Job No."; Rec."Job No.") { }
                field(Type; Rec.Type) { }
                field("No."; Rec."No.") { }
                field("Starting Date"; Rec."Starting Date") { }
                field(Description; Rec.Description) { }
                field("Progress Status"; Rec.CalcProgressStatus)
                {
                    Caption = 'Progress Status';
                }
                field("Direct Unit Cost (LCY)"; Rec."Direct Unit Cost (LCY)") { }
                field("Unit Cost (LCY)"; Rec."Unit Cost (LCY)") { }
                field("Total Cost (LCY)"; Rec."Total Cost (LCY)") { }
                field("Unit Price (LCY)"; Rec."Unit Price (LCY)") { }
                field("Date Filter"; Rec."Date Filter") { }
                field("Job Budget Name"; Rec."Job Budget Name") { }
                field("Version No."; Rec."Version No.") { }
                field("PSP Line No."; Rec."PSP Line No.") { }
                field("Line No."; Rec."Line No.") { }
                field("Work Package Code"; Rec."Work Package Code") { }
                field("Shortcut Dimension 1 Code"; Rec."Shortcut Dimension 1 Code") { }
                field("Shortcut Dimension 2 Code"; Rec."Shortcut Dimension 2 Code") { }
                field("Qty. in Requ.-Lines (Base)"; Rec."Qty. in Requ.-Lines (Base)") { }
                field("Unit of Measure Code"; Rec."Unit of Measure Code") { }
                field("Invoicing Quantity (Base)"; Rec."Invoicing Quantity (Base)") { }
                field("Description 2"; Rec."Description 2") { }
                field("Purchase By Vendor"; Rec."Purchase By Vendor") { }
                field("To-Do No."; Rec."To-Do No.")
                {

                    trigger OnAssistEdit()
                    begin
                        // START PSA050.stw
                        //StartToDoNoSearch;
                        // STOP PSA050.stw
                    end;
                }
                field("Estimated Amt to Compl. (LCY)"; Rec."Estimated Amt to Compl. (LCY)") { }
                field("Unit Price (ICY)"; Rec."Unit Price (ICY)") { }
                field("Vendor Item No."; Rec."Vendor Item No.") { }
                field("Purch. Quote No."; Rec."Purch. Quote No.") { }
                field("Requested Receipt Date"; Rec."Requested Receipt Date") { }
                field("Ship-to Vendor Addr. Code"; Rec."Ship-to Vendor Addr. Code") { }
                field("Ship-to Customer Addr. Code"; Rec."Ship-to Customer Addr. Code") { }
                field("Ship-to Job Address"; Rec."Ship-to Job Address") { }
                field("Lead Time"; Rec."Lead Time") { }
                field("Delivery offer valid until"; Rec."Delivery offer valid until") { }
                field("Purch. Order No."; Rec."Purch. Order No.") { }
                field("Remain. Order Quantity (Base)"; Rec."Remain. Order Quantity (Base)") { }
                field("Vendor Order No."; Rec."Vendor Order No.") { }
                field("Promised Receipt Date"; Rec."Promised Receipt Date") { }
                field("Purch. Invoice No."; Rec."Purch. Invoice No.") { }
                field("Invoiced Quantity (Base)"; Rec."Invoiced Quantity (Base)") { }
                field("Purchase Amount (LCY)"; Rec."Purchase Amount (LCY)") { }
                field("Sales Amount (LCY)"; Rec."Sales Amount (LCY)") { }
                field("Receipt No."; Rec."Receipt No.") { }
                field("Qty. Received"; Rec."Qty. Received") { }
                field("Serial No."; Rec."Serial No.") { }
                field("Receipt Date"; Rec."Receipt Date") { }
                field("Sales Quote No."; Rec."Sales Quote No.") { }
                field("Shipment Offer valid until"; Rec."Shipment Offer valid until") { }
                field("Lead Time Sales"; Rec."Lead Time Sales") { }
                field("Quote Printed after Mod."; Rec."Quote Printed after Mod.") { }
                field("Sales Order No."; Rec."Sales Order No.") { }
                field("HISCustomer Reference"; Rec."HISCustomer Reference") { }
                field("Promised Shipment Date"; Rec."Promised Shipment Date") { }
                field("Order Printed after Mod."; Rec."Order Printed after Mod.") { }
                field("Sales Invoice No."; Rec."Sales Invoice No.") { }
                field("Open Balance"; Rec."Open Balance") { }
                field("Shipment Date"; Rec."Shipment Date") { }
                field("Sales Shipment No."; Rec."Sales Shipment No.") { }
                field("No. Printed Sales Shpt."; Rec."No. Printed Sales Shpt.") { }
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
        if rVendor.Get(Rec."Purchase By Vendor") then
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
        ActPSPLine: Record KVSPSAJobPSPLine;
        IsWorkPackageLine: Boolean;
        tVendorName: Text[50];
        C_PSA001: Label 'You have to choose a valid resource or resource group.';
        C_PSA002: Label 'Budget Lines only for Work Packages which are not a milesone.';
        C_PSA003: Label 'Do you really want to change the current ressource ?';
        C_PSA004: Label 'Transaction break';
        C_PSA005: Label 'PSP-Line Status is quote.';

    // local procedure ShowResListWithSkill()
    // var
    //     FormResListbySkill: Page "KVSPSARes.-List by Skill";
    // begin
    //     FormResListbySkill.SetPSAJobPSPLineData(
    //       Rec.GetRangeMin("Job No."),
    //       Rec.GetRangeMin("Job Budget Name"),
    //       Rec.GetRangeMin("Version No."),
    //       Rec.GetRangeMin("PSP Line No."));
    //     FormResListbySkill.RunModal;
    //     Clear(FormResListbySkill);
    // end;

    local procedure ShowQtyAllocated()
    var
        JobBudgetLine: Record "KVSPSA Job Budget Line";
        JobQtyAllocatedForm: Page "KVSPSAJobQuantityAllocated";
    begin
        JobBudgetLine.SetRange("Job No.", Rec."Job No.");
        JobBudgetLine.SetRange("Job Budget Name", Rec."Job Budget Name");
        JobBudgetLine.SetRange("Version No.", Rec."Version No.");
        JobBudgetLine.SetRange("PSP Line No.", Rec."PSP Line No.");

        JobQtyAllocatedForm.SetTableView(JobBudgetLine);
        JobQtyAllocatedForm.RunModal;
        Clear(JobQtyAllocatedForm);
    end;

    local procedure SetEditable()
    begin
        ActPSPLine.Reset;
        if not ActPSPLine.Get(Rec."Job No.", Rec."Job Budget Name", Rec."Version No.", Rec."PSP Line No.") then
            ActPSPLine.Init;

        // START PSA044.stw
        IsWorkPackageLine := ActPSPLine.Type = ActPSPLine.Type::"Work Package";
        // Start psa048.mr
        if ActPSPLine.Milestone then
            IsWorkPackageLine := false;
        // Stop psa048.mr
        if not IsWorkPackageLine then begin
            Rec."Starting Date" := 0D;
            //"Ending Date" := 0D;
        end;
        // STOP PSA044.stw
    end;

    local procedure ShowResCapPlan()
    // var
    //     ResLoc: Record Resource;
    //     ResGroupLoc: Record "Resource Group";
    //     CapPlanLoc: Page "KVSPSARes. Capacity Plan";
    //     ResNoLoc: Code[20];
    //     ValidResLoc: Boolean;
    //     PeriodTypeLoc: Option Day,Week,Month,Quarter,Year,"Accounting Period";
    begin
        //     ValidResLoc := false;

        //     PeriodTypeLoc := PeriodTypeLoc::Week;

        //     repeat
        //         Clear(CapPlanLoc);
        //         if Rec."Starting Date" <> 0D then
        //             CapPlanLoc.SetDateFilter(Rec."Starting Date", PeriodTypeLoc);
        //         CapPlanLoc.LookupMode(true);
        //         if not (CapPlanLoc.RunModal = ACTION::LookupOK) then
        //             exit;
        //         CapPlanLoc.TransferValue(ResNoLoc);
        //         if ResLoc.Get(ResNoLoc) then begin
        //             ValidResLoc := true;
        //             Rec.Validate(Type, Rec.Type::Resource);
        //             Rec.Validate("No.", ResLoc."No.");
        //         end else
        //             if ResGroupLoc.Get(ResNoLoc) then begin
        //                 ValidResLoc := true;
        //                 Rec.Validate(Type, Rec.Type::"Group (Resource)");
        //                 Rec.Validate("No.", ResGroupLoc."No.");
        //             end;
        //         if not ValidResLoc then
        //             Message(C_PSA001);
        //     until ValidResLoc;

        //     if Rec."Line No." <> 0 then
        //         if (xRec."No." <> '') and (xRec."No." <> Rec."No.") then
        //             if not Confirm(C_PSA003) then
        //                 Error(C_PSA004);

        //     CurrPage.Update;
    end;

    local procedure ShowResJob()
    var
        JobLoc: Record Job;
        ResAllPerJobLoc: Page "Resource Allocated per Job";
    begin
        Rec.TestField(Type, Rec.Type::Resource);
        JobLoc.SetFilter("Resource Filter", Rec."No.");
        ResAllPerJobLoc.SetTableView(JobLoc);
        ResAllPerJobLoc.RunModal;
    end;

    local procedure ShowResGrpJob()
    var
        JobLoc: Record Job;
        ResGrAllPerJobLoc: Page "Res. Gr. Allocated per Job";
    begin
        Rec.TestField(Type, Rec.Type::"Group (Resource)");
        JobLoc.SetFilter("Resource Gr. Filter", Rec."No.");
        ResGrAllPerJobLoc.SetTableView(JobLoc);
        ResGrAllPerJobLoc.RunModal;
    end;
}

#pragma implicitwith restore

