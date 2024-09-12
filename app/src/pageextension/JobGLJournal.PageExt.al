pageextension 50106 "HISJob G/L Journal" extends "Job G/L Journal"
{
    layout
    {
        addafter("VAT Difference")
        {
            field("HISSales Posting"; Rec."KVSPSASales Posting")
            {
                ApplicationArea = All;
            }
        }
    }
    actions
    {
        addafter("Renumber Document Numbers")
        {
            action(HISCSVImport)
            {
                ApplicationArea = All;
                Caption = 'CSV Import';
                Image = Import;

                trigger OnAction()
                var
                    OPPCSVPortLoc: Record "OPP CSV Port";
                begin
                    OPPCSVPortLoc.SetRange("Table Caption", Rec.TableCaption);
                    Page.Run(Page::"OPP CSV Port List", OPPCSVPortLoc);
                end;
            }
        }
        addlast(Category_Process)
        {
            actionref(HISCSVImport_Promoted; HISCSVImport)
            {
            }
        }
    }
}
