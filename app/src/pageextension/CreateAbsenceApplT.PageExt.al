pageextension 50286 HISCreateAbsenceApplT extends CreateAbsencesApplTVX
{
    layout
    {
        addafter(GnRemVacPlanned)
        {
            field(HISAgilesSubstituteNo; Rec."HISAgiles Substitute No.")
            {
                ApplicationArea = All;
            }
            field("HISAgiles Substitute Name"; Rec."HISAgiles Substitute Name")
            {
                ApplicationArea = All;
            }
        }
    }
}
