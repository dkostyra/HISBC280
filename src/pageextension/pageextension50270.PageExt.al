pageextension 50270 HISpageextension50270 extends "Document Text Translation Card"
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
    //                                      Group Visible FALSE: Center Left, Center Right
    layout
    {

        //Unsupported feature: Property Modification (ImplicitType) on ""Footer Text Left 1"(Control 5048762)".


        //Unsupported feature: Property Modification (ImplicitType) on ""Footer Text Left 2"(Control 5048763)".


        //Unsupported feature: Property Modification (ImplicitType) on ""Footer Text Left 3"(Control 5048764)".


        //Unsupported feature: Property Modification (ImplicitType) on ""Footer Text Left 4"(Control 5048765)".

        modify(LeftCenterColumn)
        {
            Description = 'KVS Visible FALSE';
            Visible = false;
        }
        modify(RightCenterColumn)
        {
            Description = 'KVS Visible FALSE';
        }

        //Unsupported feature: Property Modification (ImplicitType) on ""Footer Text Right 1"(Control 5048777)".


        //Unsupported feature: Property Modification (ImplicitType) on ""Footer Text Right 2"(Control 5048778)".


        //Unsupported feature: Property Modification (ImplicitType) on ""Footer Text Right 3"(Control 5048779)".


        //Unsupported feature: Property Modification (ImplicitType) on ""Footer Text Right 4"(Control 5048780)".

        addafter("Footer Text Left 4")
        {
            field("HISFooter Text Left 5"; "Footer Text Left 5")
            {
                Description = 'KVS New';
            }
            field("HISFooter Text Left 6"; "Footer Text Left 6")
            {
                Description = 'KVS New';
            }
            field("HISFooter Text Left 7"; "Footer Text Left 7")
            {
                Description = 'KVS New';
            }
        }
        addafter(LeftCenterColumn)
        {
            group(HISCenterColumn)
            {
                Caption = 'Center Column';
                Description = 'KVS New';
                field("HISFooter Text Center 1"; "Footer Text Center 1")
                {
                    Description = 'KVS New';
                }
                field("HISFooter Text Center 2"; "Footer Text Center 2")
                {
                    Description = 'KVS New';
                }
                field("HISFooter Text Center 3"; "Footer Text Center 3")
                {
                    Description = 'KVS New';
                }
                field("HISFooter Text Center 4"; "Footer Text Center 4")
                {
                    Description = 'KVS New';
                }
                field("HISFooter Text Center 5"; "Footer Text Center 5")
                {
                    Description = 'KVS New';
                }
                field("HISFooter Text Center 6"; "Footer Text Center 6")
                {
                    Description = 'KVS New';
                }
                field("HISFooter Text Center 7"; "Footer Text Center 7")
                {
                    Description = 'KVS New';
                }
            }
        }
        addafter("Footer Text Right 4")
        {
            field("HISFooter Text Right 5"; "Footer Text Right 5")
            {
                Description = 'KVS New';
            }
            field("HISFooter Text Right 6"; "Footer Text Right 6")
            {
                Description = 'KVS New';
            }
            field("HISFooter Text Right 7"; "Footer Text Right 7")
            {
                Description = 'KVS New';
            }
        }
    }
}

