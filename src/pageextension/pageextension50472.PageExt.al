#pragma implicitwith disable
pageextension 50472 HISpageextension50472 extends CreateAbsencesApplTVX
{
    // DS01 30.10.2020 Anpassungen bzgl. Agiles Vertreter
    // DS02 16.11.2020 Neues Feld im Zeitkonto bzgl. Abfrage Heiligabend/Silvester
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2020-11-03  stw     1116         Agiles Substitute should not be mandatory
    layout
    {
        addfirst("Stand-In/Superiors 1/2")
        {
            group("HISAgiles Workflow Vertreter")
            {
                Caption = 'Agiles Workflow Vertreter';
                Visible = gbagiles;
                field("HISAgiles Substitute No."; Rec."HISAgiles Substitute No.")
                {
                    Caption = 'Agiles Superior No.';
                    Visible = GbAgiles;

                    trigger OnValidate()
                    begin
                        Rec.CalcFields("HISAgiles Substitute Name");
                    end;
                }
                field("HISAgiles Substitute Name"; Rec."HISAgiles Substitute Name")
                {
                    Caption = 'Agiles Superior Name';
                    Visible = GbAgiles;
                }
            }
        }
    }


    var
        TgConstWORKFLOW: Label 'WORKFLOW';
        GbAgiles: Boolean;
        GrAgilesEmpl: Record "aWF - Employee";
        GfAgilesEmpl: Page "aWF - Employee List";
        GcAgilesSup: Code[20];
        GtAgilesSup: Text[80];



}

#pragma implicitwith restore

