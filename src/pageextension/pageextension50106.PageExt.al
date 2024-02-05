#pragma implicitwith disable
pageextension 50106 HISpageextension50106 extends "Job G/L Journal"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-02  stw     940          Insert new Page Action "CSVImport"
    // 
    // 
    // HIS.DAKO 2023-02-28  New Field "Sales Posting"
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
                Caption = 'CSV Import';
                Description = 'KVS New';
                Image = Import;
                ApplicationArea = All;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;

                trigger OnAction()
                var
                    OPPCSVPortLoc: Record "OPP CSV Port";
                begin
                    // START KVS001.stw
                    OPPCSVPortLoc.SetRange("Table Caption", Rec.TableCaption);
                    PAGE.Run(PAGE::"OPP CSV Port List", OPPCSVPortLoc);
                    // STOP KVS001.stw
                end;
            }
        }
    }
}

#pragma implicitwith restore

