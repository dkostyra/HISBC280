pageextension 50120 "HISEmployee List" extends "Employee List"
{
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

