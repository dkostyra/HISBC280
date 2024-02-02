report 50085 "HISSet Company Contact"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/SetCompanyContact.rdlc';

    dataset
    {
        dataitem("Sales Header"; "Sales Header")
        {
            DataItemTableView = WHERE("Sell-to Contact" = FILTER(<> ''));

            trigger OnAfterGetRecord()
            begin
                "Sales Header"."HISCompany Contact No." := GetCompanyContact("Sales Header"."Sell-to Contact No.");
                "Sales Header".Modify;
            end;
        }
        dataitem("Purchase Header"; "Purchase Header")
        {
            DataItemTableView = WHERE("Buy-from Contact No." = FILTER(<> ''));

            trigger OnAfterGetRecord()
            begin
                "Purchase Header"."HISCompany Contact No." := GetCompanyContact("Purchase Header"."Buy-from Contact No.");
                "Purchase Header".Modify;
            end;
        }
        dataitem("Sales Header Archive"; "Sales Header Archive")
        {
            DataItemTableView = WHERE("Sell-to Contact No." = FILTER(<> ''));

            trigger OnAfterGetRecord()
            begin
                "Sales Header Archive"."HISCompany Contact No." := GetCompanyContact("Sales Header Archive"."Sell-to Contact No.");
                "Sales Header Archive".Modify;
            end;
        }
        dataitem("Purchase Header Archive"; "Purchase Header Archive")
        {
            DataItemTableView = WHERE("Buy-from Contact No." = FILTER(<> ''));

            trigger OnAfterGetRecord()
            begin
                "Purchase Header Archive"."HISCompany Contact No." := GetCompanyContact("Purchase Header Archive"."Buy-from Contact No.");
                "Purchase Header Archive".Modify;
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    local procedure GetCompanyContact(ContactNo: Code[20]): Code[20]
    var
        rCont: Record Contact;
    begin
        if not rCont.Get(ContactNo) then
            exit('');
        if rCont.Type = rCont.Type::Company then
            exit(rCont."No.")
        else
            exit(rCont."Company No.");
    end;
}

