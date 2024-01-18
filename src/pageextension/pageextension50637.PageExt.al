pageextension 50637 HISpageextension50637 extends "CDC Document Category Card"
{
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 001 2022-02-14  psc  HOER46-5     Field added: 50000 - 50001
    layout
    {
        addafter(Description)
        {
            field("HISDocument Type"; "Document Type")
            {
                Description = 'KVS';
            }
            field("HISFieldmapping for ECM"; "Fieldmapping for ECM")
            {
                Description = 'KVS';
            }
        }
    }
}

