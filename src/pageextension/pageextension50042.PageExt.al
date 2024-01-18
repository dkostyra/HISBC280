pageextension 50042 HISpageextension50042 extends "Sales Cr. Memo Subform"
{
    // #1..86
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS126  2020-10-13  DAKO    KT1296       New Field "Customer Reference"
    layout
    {
        addafter("Product Comm. Grp. Code")
        {
            field("HISCustomer Reference"; "Customer Reference")
            {
                Description = 'HIS New';
            }
        }
    }
}

