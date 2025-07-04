pageextension 50233 KVSDocumentStorageSetup extends KVSDMSDocumentStorageSetup
{
    layout
    {
        addlast(Content)
        {
            group(Hoermann)
            {
                Caption = 'Hörmann', Locked = true;
                field("Search Def. Advance Contr."; Rec."HISSearch Def. Adv. Contr.")
                {
                    ToolTip = ' ', Locked = true;
                    ApplicationArea = All;
                }
            }
        }
    }
}
