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

                trigger OnAction()
                var
                    KWPImp: Codeunit "KWP Mgt";
                begin
                    KWPImp.Run;
                end;
            }
        }
    }
}

