pageextension 50068 HISIncomingDocAttachFactBox extends "Incoming Doc. Attach. FactBox"
{
    actions
    {
        addafter(IncomingDoc)
        {
            action(HISKWPImport)
            {
                ApplicationArea = All;
                Caption = 'KWP Import';
                Image = Import;

                trigger OnAction()
                begin
                    Codeunit.Run(Codeunit::HISKWPManagement);
                end;
            }
        }
    }
}

