pageextension 50234 HISKVSDocumentStorageSetup extends KVSDMSDocumentStorageSetup
{
    layout
    {
        addlast(Content)
        {
            group(HISHoermann)
            {
                Caption = 'Hörmann', Locked = true;
                field("HISSearch Def. Advance Contr."; Rec."HISSearch Def. Adv. Contr.")
                {
                    ToolTip = ' ', Locked = true;
                    ApplicationArea = All;
                }
                field("HISStorage Def. Adv. Contr."; Rec."HISStorage Def. Adv. Contr.")
                {
                    ToolTip = ' ', Locked = true;
                    ApplicationArea = All;
                }
            }
        }
    }
}
