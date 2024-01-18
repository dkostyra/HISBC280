pageextension 50024 HISpageextension50024 extends "Sales Order Subform"
{
    // #1..105
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS126  2020-10-13  DAKO    KT1296       New Field "Customer Reference"
    // 002 HIS     2022-11-03  DAKO                 New Field "Description 2"
    layout
    {
        addafter(Description)
        {
            field("HISDescription 2"; "Description 2")
            {
            }
        }
        addafter("Blanket Order Line No.")
        {
            field("HISCustomer Reference"; "Customer Reference")
            {
                Description = 'HIS New';
                Visible = false;
            }
        }
    }
}

