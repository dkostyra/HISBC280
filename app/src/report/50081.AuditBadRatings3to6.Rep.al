report 50081 "HISAudit Bad Ratings 3to6"
{
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    Caption = 'Audit Ratings 3-6';
    ProcessingOnly = false;
    DefaultRenderingLayout = LayoutRDLC;

    dataset
    {
        dataitem(AuditHeader; "HISAudit Header")
        {
            DataItemTableView = sorting("No.") where("Audit Type" = const(Vendor), Status = const(Released));
            RequestFilterFields = "No.", "Audit Type Code", "Audit Reference", "Responsibility Center", Date;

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

                trigger OnPreDataItem()
                begin
                    SetFilter(Rating, '%1..%2', 3, 6);
                end;
            }

            trigger OnAfterGetRecord()
            var
                AuditLineCheck: Record "HISAudit Line";
            begin
                AuditLineCheck.SetRange("Audit No.", "No.");
                AuditLineCheck.SetFilter(Rating, '%1..%2', 3, 6);
                if AuditLineCheck.IsEmpty then
                    CurrReport.Skip();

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
            LayoutFile = 'src/layout/50081.AuditBadRatings3to6.rdlc';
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
