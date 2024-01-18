pageextension 50339 HISpageextension50339 extends "TempVision Comment Lines/T"
{
    layout
    {
        modify(Date)
        {
            ApplicationArea = All;
        }
        modify(Remark)
        {
            ApplicationArea = All;
        }
        modify("Code")
        {
            ApplicationArea = All;
        }
    }
}

