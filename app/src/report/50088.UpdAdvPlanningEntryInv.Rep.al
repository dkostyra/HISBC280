report 50088 "Upd. Adv. Planning Entry Inv."
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Upd. Adv. Planning Entry Inv.';
    // TODO AZ: Wird nicht migriert, da vermutlich aktuell verwendet, um Felder zu korrigieren.
    /*
    ProcessingOnly = true;

    dataset
    {
        dataitem("Sales Invoice Line"; "Sales Invoice Line")
        {
            DataItemTableView = SORTING ("Document No.", "Line No.");
            RequestFilterFields = "Document No.", "Entry No. Planning Entry";
            dataitem("Advance Planning Entry"; "Advance Planning Entry")
            {
                DataItemLink = "Entry No." = FIELD ("Entry No. Planning Entry");
                DataItemTableView = SORTING ("Entry No.");

                trigger OnAfterGetRecord()
                var
                    InvHeader: Record "Sales Invoice Header";
                begin
                    if ("Advance Planning Entry"."Advance Invoice No." = '') and
                       ("Advance Planning Entry"."Entry No." = "Sales Invoice Line"."Entry No. Planning Entry") then begin
                        InvHeader.Get("Sales Invoice Line"."Document No.");
                        "Advance Planning Entry"."Advance Invoice No." := InvHeader."No.";
                        "Advance Planning Entry"."Date of Invoice" := InvHeader."Posting Date";
                        "Advance Planning Entry".Modify;
                        i += 1;
                    end;
                end;
            }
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

    trigger OnPostReport()
    begin
        if GuiAllowed then
            Message('%1 Datensätze aktualisiert', i);
    end;

    var
        i: Integer;
        */
}
