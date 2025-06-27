pageextension 50095 HISGSGInboundOrder extends "GSG Inbound Order"
{
    actions
    {
        addbefore("Create Service Order")
        {
            action("HISCreate/Update Job")
            {
                ApplicationArea = All;
                Caption = 'Create/Update Job', Comment = 'Projekt erstellen/aktualisieren';
                Image = Job;

                trigger OnAction()
                var
                    HandymanMgt: Codeunit HISHandymanMgt;
                    HandymanSingleInstanceMgt: Codeunit HISHandymanSingleInstanceMgt;
                begin
                    HandymanSingleInstanceMgt.SetHandymanLocation(CopyStr(Rec.Address1, 1, 20));
                    HandymanSingleInstanceMgt.SetHSID(Rec.HSID);
                    HandymanMgt.Run(Rec);
                    HandymanSingleInstanceMgt.SetHandymanLocation('');
                    HandymanSingleInstanceMgt.SetHSID(0);
                end;
            }
            action(HISRelease)
            {
                ApplicationArea = All;
                Caption = 'Release';
                Image = ReleaseDoc;

                trigger OnAction()
                var
                    HandymanMgt: Codeunit HISHandymanMgt;
                begin
                    HandymanMgt.CreateJournalLines(Rec);
                end;
            }
        }
        addafter("Create Service Order_Promoted")
        {
            actionref("HISCreate/Update Job_promoted"; "HISCreate/Update Job") { }
            actionref(Release_promoted; HISRelease) { }
        }
    }
}