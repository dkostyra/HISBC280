tableextension 50034 "HISPurch.Cr.Memo Line" extends "Purch. Cr. Memo Line"
{
    // #1..139
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-05  stw     195          New Field 90000 "Job No. Filter" Code20
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS216  2021-02-26  DAKO    200046442    Fieldlength of "Vendor Item No." = 30
    fields
    {
        modify("IC Partner Reference")
        {
            //Unsupported feature: Property Modification (Data type) on ""IC Partner Reference"(Field 108)".

            Description = 'HIS Length increased';
        }
        modify("Vendor Item No.")
        {
            //Unsupported feature: Property Modification (Data type) on ""Vendor Item No."(Field 70)".

            Description = 'HIS: Externd to 30';
        }

    }
}
