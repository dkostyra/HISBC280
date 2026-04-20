report 50080 "HISAudit Status Tracking 4W"
{
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    Caption = 'Audit Status Tracking (4 Weeks)';
    ProcessingOnly = false;
    DefaultRenderingLayout = LayoutRDLC;

    dataset
    {
        dataitem(AuditHeader; "HISAudit Header")
        {
            DataItemTableView = sorting("No.") where("Audit Type" = const(Vendor), Status = const(Open));
            RequestFilterFields = "No.", "Audit Type Code", "Audit Reference", "Responsibility Center";

            column(No; "No.") { }
            column(Description; Description) { }
            column(AuditTypeCode; "Audit Type Code") { }
            column(AuditReference; "Audit Reference") { }
            column(ReferenceName; "Reference Name") { }
            column(Status; Status) { }
            column(Rating; Rating) { }
            column(CreationDate; Date) { }
            column(Amount; Amount) { }
            column(ResponsibleResourceNo; "Responsible Resource No.") { }
            column(ResponsibilityCenter; "Responsibility Center") { }
            column(JobNo; "Job No.") { }
            column(VendorNo; VendorNo) { }
            column(VendorName; VendorName) { }
            column(VendorContact; VendorContact) { }
            column(VendorPhoneNo; VendorPhoneNo) { }
            column(VendorEMail; VendorEMail) { }
            column(VendorPurchasesLCY; VendorPurchasesLCY) { }
            column(RespCenterName; RespCenterName) { }
            column(ProjectManagerLastName; ProjectManagerLastName) { }
            column(ProjectManagerFirstName; ProjectManagerFirstName) { }

            dataitem(AuditLine; "HISAudit Line")
            {
                DataItemLink = "Audit No." = field("No.");
                DataItemTableView = sorting("Audit No.", "Audit Code");

                column(AuditCode; "Audit Code") { }
                column(Question; Question) { }
                column(LineRating; Rating) { }
                column(LinePercent; Percent) { }
                column(Comment; Comment) { }
                column(Indicator; Indicator) { }
            }

            trigger OnPreDataItem()
            begin
                SetFilter(Date, '..%1', CalcDate('<-4W>', WorkDate()));
            end;

            trigger OnAfterGetRecord()
            begin
                CalcVendorFields(AuditHeader);
                CalcResponsibleFields(AuditHeader);
            end;
        }
    }

    rendering
    {
        layout(LayoutRDLC)
        {
            Type = RDLC;
            LayoutFile = 'src/layout/50080.AuditStatusTracking4W.rdlc';
        }
    }

    var
        VendorNo: Code[20];
        VendorName: Text[100];
        VendorContact: Text[100];
        VendorPhoneNo: Text[30];
        VendorEMail: Text[80];
        VendorPurchasesLCY: Decimal;
        RespCenterName: Text[100];
        ProjectManagerLastName: Text[50];
        ProjectManagerFirstName: Text[50];

    local procedure CalcVendorFields(AuditRec: Record "HISAudit Header")
    var
        Vendor: Record Vendor;
    begin
        VendorNo := '';
        VendorName := '';
        VendorContact := '';
        VendorPhoneNo := '';
        VendorEMail := '';
        VendorPurchasesLCY := 0;
        if AuditRec."Audit Reference" = '' then
            exit;
        if not Vendor.Get(AuditRec."Audit Reference") then
            exit;
        VendorNo := Vendor."No.";
        VendorName := Vendor.Name;
        VendorContact := Vendor.Contact;
        VendorPhoneNo := Vendor."Phone No.";
        VendorEMail := Vendor."E-Mail";
        Vendor.CalcFields("Purchases (LCY)");
        VendorPurchasesLCY := Vendor."Purchases (LCY)";
    end;

    local procedure CalcResponsibleFields(AuditRec: Record "HISAudit Header")
    var
        Employee: Record Employee;
        ResponsibilityCenter: Record "Responsibility Center";
    begin
        RespCenterName := '';
        ProjectManagerLastName := '';
        ProjectManagerFirstName := '';

        if AuditRec."Responsibility Center" <> '' then
            if ResponsibilityCenter.Get(AuditRec."Responsibility Center") then
                RespCenterName := ResponsibilityCenter.Name;

        if AuditRec."Responsible Resource No." <> '' then begin
            Employee.SetRange("Resource No.", AuditRec."Responsible Resource No.");
            if Employee.FindFirst() then begin
                ProjectManagerLastName := Employee."Last Name";
                ProjectManagerFirstName := Employee."First Name";
            end;
        end;
    end;
}
