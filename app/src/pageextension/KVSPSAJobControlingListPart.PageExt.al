pageextension 50232 HISKVSPSAJobControlingListPart extends "KVSPSAJob Controling List Part"
{
    layout
    {
        addafter(No)
        {
            field("HISSell-to Name"; Rec."Sell-to Customer Name")
            {
                ApplicationArea = All;
            }
            field("HISBill-to Name"; Rec."Bill-to Name")
            {
                ApplicationArea = All;
            }
        }
        addafter(PersonResponsible)
        {
            field("HISResponsible Name"; Rec."KVSPSAResponsible Name")
            {
                ApplicationArea = All;
                DrillDown = false;
            }
        }
    }
}

