#pragma implicitwith disable
page 50040 "HISCustomer References PSP"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 ?       ?           DAKO    ?            ?

    Caption = 'Customer Reference Numbers';
    PageType = List;
    SourceTable = "HISCustomer Reference";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Customer Reference No."; Rec."Customer Reference No.") { }
                field("Customer No."; Rec."Customer No.") { }
                field("Customer Name"; Rec."Customer Name") { }
                field(Treated; Rec.Treated) { }
                field("Job No."; Rec."Job No.") { }
                field("User ID last modified"; Rec."User ID last modified")
                {
                    Visible = false;
                }
                field("Date last modified"; Rec."Date last modified")
                {
                    Visible = false;
                }
            }
            part(Control50009; "kvsPSAJobPSPLineListPart")
            {
                SubPageLink = "HISCustomer Reference" = FIELD("Customer Reference No.");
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
        Rec."Job No." := Rec.GetFilter("Job No.");
        if Rec."Job No." <> '' then begin
            rJob.Get(Rec."Job No.");
            Rec."Customer No." := rJob."Sell-to Customer No.";
        end;
    end;
}

#pragma implicitwith restore

