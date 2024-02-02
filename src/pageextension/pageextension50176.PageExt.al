pageextension 50176 HISpageextension50176 extends KVSPSAJobAccountSetupNew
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
        addafter(WorkPackageDescription)
        {


            field("HISDim. Code Responsibility Cent."; Rec."HISDim. Code Responsibility Cent.")
            {
                Description = 'KVS New';
            }

        }
    }
}

