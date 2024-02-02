/*
#pragma implicitwith disable
pageextension 50271 HISpageextension50271 extends KVSKBADocumentTextTranslation
{
    // #1..11
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-23  stw     66           New Field added
    //                                      - "Footer Text Left 5"- "Footer Text Left 7"
    //                                      - "Footer Text Right 5" - "Footer Text Right 7"
    //                                      - "Footer Center 1-7"
    //                                      Fields Visible FALSE: "Footer Center Left 1"-"Footer Center Left 4","Footer Center Right 1"-"Footer Center Right 4"
    layout
    {

        //Unsupported feature: Property Modification (ImplicitType) on ""Footer Text Left 1"(Control 5048761)".


        //Unsupported feature: Property Modification (ImplicitType) on ""Footer Text Left 2"(Control 5048762)".


        //Unsupported feature: Property Modification (ImplicitType) on ""Footer Text Left 3"(Control 5048763)".


        //Unsupported feature: Property Modification (ImplicitType) on ""Footer Text Left 4"(Control 5048764)".

        // modify("Footer Text Center-Left 1")
        // {
        //     Description = 'KVS Visible FALSE';
        //     Visible = false;
        // }
        // modify("Footer Text Center-Left 2")
        // {
        //     Description = 'KVS Visible FALSE';
        //     Visible = false;
        // }
        // modify("Footer Text Center-Left 3")
        // {
        //     Description = 'KVS Visible FALSE';
        //     Visible = false;
        // }
        // modify("Footer Text Center-Left 4")
        // {
        //     Description = 'KVS Visible FALSE';
        //     Visible = false;
        // }
        // modify("Footer Text Center-Right 1")
        // {
        //     Description = 'KVS Visible FALSE';
        //     Visible = false;
        // }
        // modify("Footer Text Center-Right 2")
        // {
        //     Description = 'KVS Visible FALSE';
        //     Visible = false;
        // }
        // modify("Footer Text Center-Right 3")
        // {
        //     Description = 'KVS Visible FALSE';
        //     Visible = false;
        // }
        // modify("Footer Text Center-Right 4")
        // {
        //     Description = 'KVS Visible FALSE';
        //     Visible = false;
        // }

        //Unsupported feature: Property Modification (ImplicitType) on ""Footer Text Right 1"(Control 5048773)".


        //Unsupported feature: Property Modification (ImplicitType) on ""Footer Text Right 2"(Control 5048774)".


        //Unsupported feature: Property Modification (ImplicitType) on ""Footer Text Right 3"(Control 5048775)".


        //Unsupported feature: Property Modification (ImplicitType) on ""Footer Text Right 4"(Control 5048776)".

        addafter("Footer Text Left 4")
        {
            field("HISFooter Text Left 5"; Rec."HISFooter Text Left 5")
            {
                Description = 'KVS New';
            }
            field("HISFooter Text Left 6"; Rec."HISFooter Text Left 6")
            {
                Description = 'KVS New';
            }
            field("HISFooter Text Left 7"; Rec."HISFooter Text Left 7")
            {
                Description = 'KVS New';
            }
        }
        addafter("Footer Text Center-Left 4")
        {
            // field("HISFooter Text Center 1"; "HISFooter Text Center 1")
            // {
            //     Description = 'HIS New';
            // }
            // field("HISFooter Text Center 2"; "HISFooter Text Center 2")
            // {
            //     Description = 'HIS New';
            // }
            // field("HISFooter Text Center 3"; "HISFooter Text Center 3")
            // {
            //     Description = 'HIS New';
            // }
            // field("HISFooter Text Center 4"; "HISFooter Text Center 4")
            // {
            //     Description = 'HIS New';
            // }
            field("HISFooter Text Center 5"; Rec."HISFooter Text Center 5")
            {
                Description = 'HIS New';
            }
            field("HISFooter Text Center 6"; Rec."HISFooter Text Center 6")
            {
                Description = 'HIS New';
            }
            field("HISFooter Text Center 7"; Rec."HISFooter Text Center 7")
            {
                Description = 'HIS New';
            }
        }
        addafter("Footer Text Right 4")
        {
            field("HISFooter Text Right 5"; Rec."HISFooter Text Right 5")
            {
                Description = 'HIS New';
            }
            field("HISFooter Text Right 6"; Rec."HISFooter Text Right 6")
            {
                Description = 'HIS New';
            }
            field("HISFooter Text Right 7"; Rec."HISFooter Text Right 7")
            {
                Description = 'HIS New';
            }
        }
    }
}

#pragma implicitwith restore
*/
