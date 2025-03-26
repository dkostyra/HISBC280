pageextension 50252 HISOPPFinance extends "OPP Finance Role Center"
{
    layout
    {
        addlast(rolecenter)
        {
            part("aWF - To-do Activities"; "aWF - To-do Activities")
            {
                ApplicationArea = All;
                Caption = 'aWF To-do Activities';
            }
        }
    }
    actions
    {
        addlast(Reports)
        {
            action(HISVATVIESDeclarationXml)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'VAT AT- VIES Declaration XML', Comment = 'en-US=VAT - VIES Declaration XML|de-DE=Zusammenfassende Meldung AT';
                Image = VATStatement;
                RunObject = report "VAT - VIES Declaration XML";
            }
        }
    }
}
