#pragma implicitwith disable
pageextension 50041 "HISSales Quote Subform" extends "Sales Quote Subform"
{
    // #1..98
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS126  2020-10-13  DAKO    KT1296       New Field "HISCustomer Reference"
    // 002 HIS     2022-11-18  DAKO                 New Field "Description 2"
    layout
    {
        addafter(Description)
        {
            field("HISDescription 2"; Rec."Description 2")
            {
                ApplicationArea = All;
            }

            field("HISCustomer Reference"; Rec."HISCustomer Reference")
            {
                ApplicationArea = All;
                Description = 'HIS NEw';
            }
        }
    }
}

#pragma implicitwith restore
