pageextension 50041 HISpageextension50041 extends "Sales Quote Subform"
{
    // #1..98
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS126  2020-10-13  DAKO    KT1296       New Field "Customer Reference"
    // 002 HIS     2022-11-18  DAKO                 New Field "Description 2"
    layout
    {
        addafter(Description)
        {
            field("HISDescription 2"; "Description 2")
            {
            }
        }
        addafter("Product Comm. Grp. Code")
        {
            field("HISCustomer Reference"; "Customer Reference")
            {
                Description = 'HIS NEw';
            }
        }
    }
}

