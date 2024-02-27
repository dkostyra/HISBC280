tableextension 50119 "HISIssued Deliv. Reminder Line" extends "Issued Deliv. Reminder Line"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS216  2021-02-26  DAKO    200046442    Fieldlength of "Vendor Item No." = 30
    fields
    {
        modify("Vendor Item No.")
        {
            //Unsupported feature: Property Modification (Data type) on ""Vendor Item No."(Field 18)".

            Description = 'HIS Increased Length from 20 to 30';
        }
    }
}
