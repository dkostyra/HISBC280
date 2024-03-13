pageextension 50046 "HISGeneral Ledger Setup" extends "General Ledger Setup"
{
    layout
    {
        addlast(General)
        {
            field("Don't Update Doc. Date Auto."; Rec."Don't Update Doc. Date Auto.")
            {
                ApplicationArea = All;
            }
        }
        addbefore(Control1900309501)
        {
            group(HISKVSNumberingGrp)
            {
                Caption = 'Numbering';

                field("HISGuarantor Nos."; Rec."HISGuarantor Nos.")
                {
                    ApplicationArea = All;
                }
                field("HISGuarantee Statement Nos."; Rec."HISGuarantee Statement Nos.")
                {
                    ApplicationArea = All;
                }
                field("HISEquipment Nos."; Rec."HISEquipment Nos.")
                {
                    ApplicationArea = All;
                }
            }
        }
        movefirst(HISKVSNumberingGrp; "Bank Account Nos.")
    }
}
