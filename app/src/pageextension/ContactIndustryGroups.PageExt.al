pageextension 50112 "HISContact Industry Groups" extends "Contact Industry Groups"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS391  2022-03-23  DAKO    200067555    New Field "Description"
    layout
    {
        addafter("Industry Group Description")
        {
            field(HISDescription; Rec.HISDescription)
            {
                ApplicationArea = All;
                Description = 'HIS';
            }
        }
    }
}
