pageextension 50010 HISpageextension50010 extends "Customer Ledger Entries"
{
    // #1..24
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-08  stw     101          Fields added: - Document Date
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS063  2020-03-09  DAKO    KT969        new Field "Last Issued Reminder Level"
    // 002 HIS085  2020-05-18  DAKO                 new Field Customer Posting Group
    // 003 HIS152  2020-11-19  DAKO    KT933        New Page Action "Export KWP"
    // 004 HIS     2022-12-13  DAKO                 New Field "Due Date adjusted"
    layout
    {
        modify("Pmt. Discount Date")
        {

            //Unsupported feature: Property Modification (Name) on ""Pmt. Discount Date"(Control 18)".


            //Unsupported feature: Property Modification (SourceExpr) on ""Pmt. Discount Date"(Control 18)".

            Visible = false;
        }
        addafter("On Hold")
        {
            field("HISLast Issued Reminder Level"; "Last Issued Reminder Level")
            {
                Description = 'HIS New';
            }
        }
        addafter("OPP Installment Entry")
        {
            field("HISDocument Date"; "Document Date")
            {
                Description = 'KVS New';
            }
            field("HISCustomer Posting Group"; "Customer Posting Group")
            {
                Description = 'HIS New';
            }
        }
    }
    actions
    {
        addafter(ShowDocumentAttachment)
        {
            action("HISExport KWP")
            {
                Caption = 'Export KWP';
                Description = 'HIS New';
                Image = Export;
                RunObject = Report "Create KWP Export";
            }
        }
    }
}

