#pragma implicitwith disable
pageextension 50342 HISpageextension50342 extends EmployeeListTVX
{
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 KVS024  2020-04-21  stw     1157         HIS001
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS070  2020-04-08  DAKO    100053418    New Field "Employee User ID"
    //                                              Add Action "Count Record"
    // 
    // HIS.DAKO  2023-03-06 New Fields "First Name", "Last Name", "Sex"

    layout
    {

        addafter(GID3)
        {
            field("HISFirst Name"; Rec."First Name")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISLast Name"; Rec."Last Name")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISSex; Rec.Sex)
            {
                ApplicationArea = All;
                Visible = false;
            }
        }

        addafter(GID42)
        {
            field("HISEmployee User ID"; Rec."Employee User ID")
            {
                ApplicationArea = All;
            }
        }
    }
    actions
    {
        addafter("F&unctions")
        {
            action("HISRecord Count")
            {
                Caption = 'Record Count';
                Image = Questionaire;
                ApplicationArea = All;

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

