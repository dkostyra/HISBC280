pageextension 50068 "HISIncomingDocAttachFactBox" extends "Incoming Doc. Attach. FactBox"
{
    actions
    {
        addafter(IncomingDoc)
        {
            action("HISKWP Import")
            {
                ApplicationArea = All;
                Caption = 'KWP Import';
                Image = Import;

                trigger OnAction()
                var
                    KWPImp: Codeunit "HISKWP Mgt";
                begin
                    KWPImp.Run();
                end;
            }
        }
    }
}
