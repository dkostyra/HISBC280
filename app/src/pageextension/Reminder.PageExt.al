pageextension 50309 HISReminder extends Reminder
{
    layout
    {
        addafter("OPP Salesperson Code")
        {
            field(HISYourReference; rec."Your Reference")
            {
                ApplicationArea = All;
                Caption = 'Your Reference';
            }
        }
    }
}