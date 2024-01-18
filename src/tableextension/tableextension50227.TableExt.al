tableextension 50227 HIStableextension50227 extends "Issued P.Ord. Conf. Rem. Line"
{
    // #1..18
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS216  2021-02-26  DAKO    200046442    Fieldlength of "Vendor Item No."
    fields
    {
        modify("Vendor Item No.")
        {

            //Unsupported feature: Property Modification (Data type) on ""Vendor Item No."(Field 18)".

            Description = 'HIS: Extend Vendor Item No.';
        }
    }
}

