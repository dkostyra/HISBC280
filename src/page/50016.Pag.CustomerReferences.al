page 50016 "HISCustomer References"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 ?       ?           DAKO    ?            ?

    Caption = 'Customer Reference Numbers';
    PageType = List;
    SourceTable = "Customer Reference";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Customer Reference No."; "Customer Reference No.")
                {
                }
                field("Customer No."; "Customer No.")
                {
                }
                field("Customer Name"; "Customer Name")
                {
                }
                field(Treated; Treated)
                {
                }
                field("Job No."; "Job No.")
                {
                }
                field("User ID last modified"; "User ID last modified")
                {
                    Visible = false;
                }
                field("Date last modified"; "Date last modified")
                {
                    Visible = false;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    var
        rJob: Record Job;
    begin
        "Job No." := GetFilter("Job No.");
        if "Job No." <> '' then begin
            rJob.Get("Job No.");
            "Customer No." := rJob."Sell-to Customer No.";
        end;
    end;
}

