tableextension 50116 HIStableextension50116 extends "Project Account Ledger Entry"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-11  stw     1487        Add new option ",Job Ledger Entry" to "Performance Source Type"
    fields
    {
        modify("Performance Source Type")
        {
            OptionCaption = ' ,Resource,Machine Centers,Work Centers,,,,,,,,,,Performance Type,Job Ledger Entry';

            //Unsupported feature: Property Modification (OptionString) on ""Performance Source Type"(Field 60)".

            Description = 'KVS: Extend Optionstring with Job Ledger Entry';
        }
    }
}

