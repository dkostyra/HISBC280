tableextension 50081 "HISContact Industry Group" extends "Contact Industry Group"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS391  2022-03-23  DAKO    200067555    New Field "Description",
    //                                              no Validate of Tablerelation Contact No.
    fields
    {
        //Unsupported feature: Property Insertion (ValidateTableRelation) on ""Contact No."(Field 1)".

        //Unsupported feature: Property Insertion (TestTableRelation) on ""Contact No."(Field 1)".

        field(50000; HISDescription; Text[250])
        {
            Caption = 'Description';
            DataClassification = CustomerContent;
        }
    }
}
