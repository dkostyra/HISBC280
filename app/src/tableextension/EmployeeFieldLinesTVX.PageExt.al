pageextension 50271 EmployeeFieldLinesTVX extends EmployeeFieldLinesTVX
{
    layout
    {
        addlast(content)
        {
            field("HISAgiles Substitute No."; Rec."HISAgiles Substitute No.") { ApplicationArea = All; }
            field("HISAgiles Subtitute Name"; Rec."HISAgiles Subtitute Name")
            {
                ApplicationArea = All;
            }
        }
    }
}
