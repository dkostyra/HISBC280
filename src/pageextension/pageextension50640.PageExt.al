pageextension 50640 HISpageextension50640 extends "CDC Document List With Image"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS058  2020-02-04  DAKO    100050264    New Fields "E-Mail Subject", "E-Mail Date"
    layout
    {
        addafter("Delegated To User ID")
        {
            field("HISE-Mail Date"; "E-Mail Date")
            {
                Description = 'HIS New';
            }
            field("HISE-Mail Subject"; "E-Mail Subject")
            {
                Description = 'HIS New';
            }
        }
    }
}

