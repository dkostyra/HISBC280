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
                Visible = false;
                Enabled = false;

                trigger OnAction()
                var
                    InbOrderSalarycode: Record "GSG Inbound Order Salarycode";
                    GlobalHandymanAddinSettings: Record "GSG Handyman Add-in Settings";
                    Job: Record Job;
                    HandymanMgt: Codeunit HISHandymanMgt;
                    CanNotReleaseError: Label 'Cannot release order before the project has been created/updated.';
                begin
                    if Rec.OrderType in ['11', '12'] then
                        if Rec.KVSProjectNo = '' then
                            Error(CanNotReleaseError);
                    if Rec.InternalOrder <> 1 then
                        HandymanMgt.CreateJournalLines(Rec)
                    else begin
                        //Post unproductive Hours
                        Job.Get(Rec.MainOrder);
                        GlobalHandymanAddinSettings.Get();
                        GlobalHandymanAddinSettings.TestField(HISWorkTypeBrake);
                        GlobalHandymanAddinSettings.TestField(HISJobTimeJnlTemplateName);
                        GlobalHandymanAddinSettings.TestField(HISWorkPackageUnprodHours);
                        GlobalHandymanAddinSettings.TestField(HISWorkTypeTravelKilometer);

                        InbOrderSalarycode.SetRange(HSID, Rec.HSID);
                        InbOrderSalarycode.SetRange(Exclude, false);
                        InbOrderSalarycode.SetFilter(SalaryCode, '<>%1', GlobalHandymanAddinSettings.HISWorkTypeBrake);
                        InbOrderSalarycode.SetFilter(HISProcessed, '=%1', false);
                        if InbOrderSalarycode.FindSet() then
                            repeat
                                if InbOrderSalarycode.SalaryCode = GlobalHandymanAddinSettings.HISWorkTypeTravelKilometer then
                                    HandymanMgt.CreateJobJournalLineForKilometer(InbOrderSalarycode, Rec, Job, true)
                                else
                                    HandymanMgt.CreateJobTimeJournalLine(InbOrderSalarycode, Rec, Job, true);
                            until InbOrderSalarycode.Next() = 0;
                    end;
                    if (Rec.OrderType <> '12') and (Rec.SalesDocType <> Rec.SalesDocType::Invoice) and (Rec.Requsition = '') then begin
                        Rec."Updated Order" := true;
                        Rec.Modify();
                    end;
                end;
            }
            action(HISReleaseHours)
            {
                ApplicationArea = All;
                Caption = 'Release Hours';
                Image = ReleaseDoc;

                trigger OnAction()
                var
                    HandymanMgt: Codeunit HISHandymanMgt;
                    CanNotReleaseHoursError: Label 'Cannot release hours before the project has been created/updated.';
                begin
                    if Rec.OrderType in ['11', '12'] then
                        if Rec.KVSProjectNo = '' then
                            Error(CanNotReleaseHoursError);
                    HandymanMgt.ReleaseHours(Rec);
                end;
            }
            action(HISReleaseMaterials)
            {
                ApplicationArea = All;
                Caption = 'Release Materials';
                Image = ReleaseDoc;

                trigger OnAction()
                var
                    HandymanMgt: Codeunit HISHandymanMgt;
                    CanNotReleaseMaterialsError: Label 'Cannot release materials before the project has been created/updated.';
                begin
                    if Rec.OrderType in ['11', '12'] then
                        if Rec.KVSProjectNo = '' then
                            Error(CanNotReleaseMaterialsError);
                    HandymanMgt.ReleaseMaterials(Rec);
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