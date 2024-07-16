page 50040 "HISCustomer References PSP"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Customer Reference Numbers';
    PageType = List;
    SourceTable = "HISCustomer Reference";

    layout
    {
        area(Content)
        {
            repeater(RepeaterCtrl)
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
            part(Control50009; KVSPSAJobPSPLineListPart)
            {
                SubPageLink = "HISCustomer Reference" = field("Customer Reference No.");
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    var
        Job: Record Job;
    begin
#pragma warning disable AA0139        
        Rec."Job No." := Rec.GetFilter("Job No.");
#pragma warning restore AA0139        
        if Rec."Job No." <> '' then begin
            Job.Get(Rec."Job No.");
            Rec."Customer No." := Job."Sell-to Customer No.";
        end;
    end;
}
