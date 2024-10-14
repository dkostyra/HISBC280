pageextension 50186 HISKBADocTextTranslationCard extends KVSKBADocTextTranslationCard
{
    layout
    {
        addlast(General)
        {
            field(HISPurchaseOrderAfterText; Rec.HISPurchaseOrderAfterText)
            {
                ApplicationArea = All;
            }
        }
        // modify(LeftCenterColumn)
        // {
        //     Visible = false;
        // }
        // modify(RightCenterColumn)
        // {
        //     Visible = false;
        // }
        // modify("Footer Text Center-Left 1")
        // {
        //     Visible = false;
        // }
        // modify("Footer Text Center-Left 2")
        // {
        //     Visible = false;
        // }
        // modify("Footer Text Center-Left 3")
        // {
        //     Visible = false;
        // }
        // modify("Footer Text Center-Left 4")
        // {
        //     Visible = false;
        // }
        // modify("Footer Text Center-Right 1")
        // {
        //     Visible = false;
        // }
        // modify("Footer Text Center-Right 2")
        // {
        //     Visible = false;
        // }
        // modify("Footer Text Center-Right 3")
        // {
        //     Visible = false;
        // }
        // modify("Footer Text Center-Right 4")
        // {
        //     Visible = false;
        // }
        addafter("Footer Text Left 4")
        {
            field(HISFooterTextLeft5; Rec."HISFooter Text Left 5")
            {
                ApplicationArea = All;
            }
            field(HISFooterTextLeft6; Rec."HISFooter Text Left 6")
            {
                ApplicationArea = All;
            }
            field(HISFooterTextLeft7; Rec."HISFooter Text Left 7")
            {
                ApplicationArea = All;
            }
        }
        addafter(LeftColumn)
        {
            // group(HISCenterColumn)
            // {
            //     Caption = 'Center Column', Comment = 'Mittlere Spalte';

            //     field(HISFooterTextCenter1; Rec."HISFooter Text Center 1")
            //     {
            //         ApplicationArea = All;
            //     }
            //     field(HISFooterTextCenter2; Rec."HISFooter Text Center 2")
            //     {
            //         ApplicationArea = All;
            //     }
            //     field(HISFooterTextCenter3; Rec."HISFooter Text Center 3")
            //     {
            //         ApplicationArea = All;
            //     }
            //     field(HISFooterTextCenter4; Rec."HISFooter Text Center 4")
            //     {
            //         ApplicationArea = All;
            //     }
            //     field(HISFooterTextCenter5; Rec."HISFooter Text Center 5")
            //     {
            //         ApplicationArea = All;
            //     }
            //     field(HISFooterTextCenter6; Rec."HISFooter Text Center 6")
            //     {
            //         ApplicationArea = All;
            //     }
            //     field(HISFooterTextCenter7; Rec."HISFooter Text Center 7")
            //     {
            //         ApplicationArea = All;
            //     }
            // }
        }
        addafter("Footer Text Right 4")
        {
            field(HISFooterTextRight5; Rec."HISFooter Text Right 5")
            {
                ApplicationArea = All;
            }
            field(HISFooterTextRight6; Rec."HISFooter Text Right 6")
            {
                ApplicationArea = All;
            }
            field(HISFooterTextRight7; Rec."HISFooter Text Right 7")
            {
                ApplicationArea = All;
            }
        }
    }
}