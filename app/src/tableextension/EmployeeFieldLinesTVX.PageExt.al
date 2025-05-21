pageextension 50271 EmployeeFieldLinesTVX extends EmployeeFieldLinesTVX
{
    layout
    {
        addafter(APPL39)
        {
            field("HISAgiles Substitute No."; Rec."HISAgiles Substitute No.") { ApplicationArea = All; }
            field("HISAgiles Subtitute Name"; Rec."HISAgiles Subtitute Name")
            {
                ApplicationArea = All;
            }
        }
    }
}
