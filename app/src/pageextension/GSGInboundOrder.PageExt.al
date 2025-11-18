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
                Visible = Rec.InternalOrder <> 1;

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
                    InbOrderSalarycode: Record "GSG Inbound Order Salarycode";
                    GlobalHandymanSettings: Record "GSG Handyman Add-in Settings";
                    Job: Record Job;
                    HandymanMgt: Codeunit HISHandymanMgt;
                begin
                    if Rec.InternalOrder <> 1 then
                        HandymanMgt.CreateJournalLines(Rec)
                    else begin
                        //Post unproductive Hours
                        Job.Get(Rec.MainOrder);
                        GlobalHandymanSettings.Get();
                        GlobalHandymanSettings.TestField(HISWorkTypeBrake);
                        GlobalHandymanSettings.TestField(HISJobTimeJnlTemplateName);
                        GlobalHandymanSettings.TestField(HISWorkPackageUnprodHours);

                        InbOrderSalarycode.SetRange(HSID, Rec.HSID);
                        InbOrderSalarycode.SetFilter(SalaryCode, '<>%1', GlobalHandymanSettings.HISWorkTypeBrake);
                        InbOrderSalarycode.SetFilter(HISProcessed, '=%1', false);
                        if InbOrderSalarycode.FindSet() then
                            repeat
                                HandymanMgt.CreateJobTimeJournalLine(InbOrderSalarycode, Rec, Job, true);
                            until InbOrderSalarycode.Next() = 0;
                    end;
                    Rec."Updated Order" := true;
                    Rec.Modify();
                end;
            }
        }
        addafter("Create Service Order_Promoted")
        {
            actionref("HISCreate/Update Job_promoted"; "HISCreate/Update Job") { }
            actionref(Release_promoted; HISRelease) { }
        }
        modify("Create Sales Order")
        {
            Visible = Rec.InternalOrder <> 1;
        }
        modify("Create Sales Order_Promoted")
        {
            Visible = Rec.InternalOrder <> 1;
        }
        modify("Create Document")
        {
            Visible = Rec.InternalOrder <> 1;
        }
        modify("Create Document_Promoted")
        {
            Visible = Rec.InternalOrder <> 1;
        }
        /*
        modify("Create Sales Document")
        {
            Visible = Rec.InternalOrder <> 1;
        }
        modify("Create Sales Document_Promoted")
        {
            Visible = Rec.InternalOrder <> 1;
        }
        */
        modify("Create Service Order")
        {
            Visible = Rec.InternalOrder <> 1;
        }
        modify("Create Service Order_Promoted")
        {
            Visible = Rec.InternalOrder <> 1;
        }
    }
}