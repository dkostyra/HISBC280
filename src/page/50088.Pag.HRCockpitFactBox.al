/*
page 50088 "HISHR Cockpit FactBox"
{
    Editable = false;
    PageType = CardPart;
    SourceTable = "HR Cockpit";

    layout
    {
        area(content)
        {
            field("No."; "Employee No.")
            {
                Caption = '<No.>';
                LookupPageID = "Employee List";
                TableRelation = Employee."No.";
            }
            field(Type; Type)
            {
            }
            field("First Name"; "First Name")
            {
            }
            field("Last Name"; "Last Name")
            {
            }
            field("User Setup Name"; UserSetup."User ID")
            {
                Caption = 'User Setup Name';
                TableRelation = "User Setup"."User ID";
            }
            field("User Name"; User."User Name")
            {
                Caption = 'User Name';
            }
            field("Resource No."; Resource."No.")
            {
                Caption = 'Resource No.';
            }
            field("Salesperson/Purchaser Code"; SalesPurchPers.Code)
            {
                Caption = 'Salesperson/Purchaser Code';
            }
            field("Employee No."; Employee."No.")
            {
                Caption = 'Employee No.';
                LookupPageID = "Employee List";
            }
            field("CRK Employee No."; CRKEmployee."No.")
            {
                Caption = 'CRK Employee No.';
            }
            field("Employee/T No."; EmployeeT."No.")
            {
                Caption = 'Employee/T No.';
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        Reload;
    end;

    var
        Employee: Record Employee;
        CRKEmployee: Record "CRK Employee";
        Resource: Record Resource;
        UserSetup: Record "User Setup";
        User: Record User;
        SalesPurchPers: Record "Salesperson/Purchaser";
        EmployeeT: Record "EmployeeTVX";

    local procedure Reload()
    begin
        if not Employee.Get("Employee No.") then
            Employee.Init;


        if not CRKEmployee.Get("TE Employee No.") then
            CRKEmployee.Init;
        if not Resource.Get("Resource No.") then
            Resource.Init;
        if not UserSetup.Get("User ID") then
            UserSetup.Init;
        User.SetRange("User Name", "User ID");
        if not User.FindFirst then
            User.Init;
        if not SalesPurchPers.Get(UserSetup."Salespers./Purch. Code") then
            SalesPurchPers.Init;
        if not EmployeeT.Get("Employee No.") then
            EmployeeT.Init;
        if not CRKEmployee.Get("TE Employee No.") then
            CRKEmployee.Init;
    end;
}
*/
