#pragma implicitwith disable
pageextension 50640 "HISCDCDocumentListWithImage" extends "CDC Document List With Image"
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
            field("HISE-Mail Date"; Rec."E-Mail Date")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
            field("HISE-Mail Subject"; Rec."E-Mail Subject")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
        }
    }
}

#pragma implicitwith restore
