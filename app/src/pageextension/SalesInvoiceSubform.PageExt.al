pageextension 50025 "HISSales Invoice Subform" extends "Sales Invoice Subform"
{
    layout
    {
        modify("KVSADVEntry No. Planning Entry")
        {
            trigger OnLookup(var Text: Text): Boolean
            var
                KVSADVAdvanceChain: Record KVSADVAdvanceChain;
                KVSADVAdvancePlanningEntry: Record "KVSADVAdvance Planning Entry";
                KVSADVAdvancePlanningLines: Page "HISAdvance Planning Lines";
            begin
                Rec.TestField("KVSADVAdvance Chain No.");
                KVSADVAdvanceChain.Get(Rec."KVSADVAdvance Chain No.");
                KVSADVAdvancePlanningEntry.SetRange("Advance Chain Entry No.", KVSADVAdvanceChain."Entry No.");
                KVSADVAdvancePlanningEntry.SetRange("Planing Type", KVSADVAdvancePlanningEntry."Planing Type"::Advance);

                KVSADVAdvancePlanningLines.LookupMode(true);
                KVSADVAdvancePlanningLines.SetTableView(KVSADVAdvancePlanningEntry);
                if KVSADVAdvancePlanningLines.RunModal() = ACTION::LookupOK then begin
                    KVSADVAdvancePlanningLines.GetRecord(KVSADVAdvancePlanningEntry);
                    Rec.Validate("KVSADVEntry No. Planning Entry", KVSADVAdvancePlanningEntry."Entry No.");
                end;
            end;
        }
        addafter(Description)
        {
            field("HISDescription 2"; Rec."Description 2")
            {
                ApplicationArea = All;
            }
        }
        addafter("Blanket Order Line No.")
        {
            field("HISCustomer Reference"; Rec."HISCustomer Reference")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISEntry No. Planning Entry"; Rec."KVSADVEntry No. Planning Entry")
            {
                ApplicationArea = All;
                Editable = false;
                Visible = false;
            }
        }
    }
}
