pageextension 50176 HISpageextension50176 extends "Project Account Setup"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-29  stw     1015         new group: Hörmann
    //                                      show field "Dim. Code Responsibility Cent."
    layout
    {
        addafter("Usage unit cost")
        {
            group("Hörmann")
            {
                Caption = 'Hörmann';
                Description = 'KVS New';
                field("HISDim. Code Responsibility Cent."; "Dim. Code Responsibility Cent.")
                {
                    Description = 'KVS New';
                }
            }
        }
    }
}

