pageextension 50068 HISpageextension50068 extends "Incoming Doc. Attach. FactBox"
{
    actions
    {
        addafter(IncomingDoc)
        {
            action("HISKWP Import")
            {
                Caption = 'KWP Import';
                Image = Import;
                ApplicationArea = All;

                trigger OnAction()
                var
                    KWPImp: Codeunit "HISKWP Mgt";
                begin
                    KWPImp.Run;
                end;
            }
        }
    }
}

