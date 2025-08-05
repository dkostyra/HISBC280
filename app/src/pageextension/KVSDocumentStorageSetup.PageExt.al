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
                field("HISKVSTag for Document Type"; Rec."HISKVSTag for Document Type")
                {
                    ToolTip = ' ', Locked = true;
                    ApplicationArea = All;
                }
                field("HIS Doc. Type Selection List"; Rec."HIS Doc. Type Selection List")
                {
                    ToolTip = ' ', Locked = true;
                    ApplicationArea = All;
                }
                field("HIS Sel. List Ent. Contr."; Rec."HIS Sel. List Ent. Contr.")
                {
                    ToolTip = ' ', Locked = true;
                    ApplicationArea = All;
                }
                field("HIS Sel. List Ent. Contr. Name"; Rec."HIS Sel. List Ent. Contr. Name")
                {
                    ToolTip = ' ', Locked = true;
                    ApplicationArea = All;
                }
                field("HISKVSTag for Advance No"; Rec."HISKVSTag for Advance No")
                {
                    ToolTip = ' ', Locked = true;
                    ApplicationArea = All;
                }
            }
        }
    }
}
