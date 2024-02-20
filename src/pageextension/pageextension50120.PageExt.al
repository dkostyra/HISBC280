#pragma implicitwith disable
pageextension 50120 HISpageextension50120 extends "Employee List"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS143  2020-10-27  DAKO    100061256    New Field "Company E-Mail"
    //                                              New Action: Count Records
    //
    // HIS.DAKO   23-03-06  NEW Fields "City", "Address", "Gender"
    layout
    {
        addafter("Country/Region Code")
        {
            field(HISAddress; Rec.Address)
            {
                ApplicationArea = All;
            }
            field(HISCity; Rec.City)
            {
                ApplicationArea = All;
            }
            field(HISGender; Rec.Gender)
            {
                ApplicationArea = All;
            }
        }
        addafter("E-Mail")
        {
            field("HISCompany E-Mail"; Rec."Company E-Mail")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
        }
    }
    actions
    {
        addafter("Con&fidential Info. Overview")
        {
            action("HISRecord Count")
            {
                ApplicationArea = All;
                Caption = 'Record Count';
                Image = Questionaire;

                trigger OnAction()
                var
                    NoOfRecordsMsg: Label 'No. of Records in Filter %1: %2';
                begin
                    Message(NoOfRecordsMsg, Rec.GetFilters, Rec.Count);
                end;
            }
        }
    }
}

#pragma implicitwith restore
