codeunit 50009 "HISZDE Release Management"
{
    // TODO New PSA
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSARelease ZDE Card", KVSPSAOnBeforeTestQuantity, '', false, false)]
    local procedure SkipLinesWithEmptyQuantity(var IsHandled: Boolean)
    begin
        IsHandled := true;
    end;

    /*
        trigger OnRun()
        begin
            Error(PostingNotApprovedErr);
        end;

        var
            TempVisionSetupVol3T: Record TempVisionSetupVol3TVX;
            PostingNotApprovedErr: Label 'Time posting on a Sunday or holiday without approval is not allowed. Please make a request via soft terminal!';
            NoTimeAccountFoundErr: Label 'No approval account was found.  This is required for the activated vacation approval.';
            AccountClassInvalidErr: Label '%1 muss in %2, für eine aktivierte Feiertagsgenehmigung, einen Wert enthalten.';

        [EventSubscriber(ObjectType::Codeunit, 5026223, 'OnBeforeCode', '', false, false)]
        local procedure ReleaseZDECardOnBeforePost(var ZDEHeaderVar: Record "KVSPSAZDE-Header"; var NoMessagesVar: Boolean)
        var
            ReleaseZDECardLoc: Codeunit "KVSPSARelease ZDE Card";
            TimeCheckSetupLoc: Record "HISTime Check Setup";
        begin
            if ZDEHeaderVar.IsTemporary then
                exit;

            TimeCheckSetupLoc.Get;
            if not TimeCheckSetupLoc."Auto Release on Posting" then
                exit;

            if ZDEHeaderVar.Status = ZDEHeaderVar.Status::open then
                ReleaseZDECardLoc.Run(ZDEHeaderVar);
        end;

        [EventSubscriber(ObjectType::Codeunit, 5026225, 'OnBeforeReleaseZDEHeader', '', false, false)]
        local procedure CheckZDEApprovalOnBeforeReleaseZDECard(var ZDEHeaderVar: Record "KVSPSAZDE-Header")
        begin
            if ZDEHeaderVar.IsTemporary then
                exit;

            if not IsApprovalNecessaryFromSetup then
                exit;

            if CheckBaseCalenderChange(ZDEHeaderVar.Date) then begin
                CheckTimeEntry(ZDEHeaderVar.Date, ZDEHeaderVar."No.");
            end;
        end;

        local procedure IsApprovalNecessaryFromSetup(): Boolean
        begin
            TempVisionSetupVol3T.Get('1');
            if (TempVisionSetupVol3T."HÖR/PubHolApproval") and
               (TempVisionSetupVol3T."HÖR/TAClassIndividual" = TempVisionSetupVol3T."HÖR/TAClassIndividual"::" ")
            then
                Error(AccountClassInvalidErr, TempVisionSetupVol3T.FieldCaption("HÖR/PubHolApproval"), TempVisionSetupVol3T.TableCaption);
            exit(TempVisionSetupVol3T."HÖR/PubHolApproval");
        end;

        internal procedure CheckBaseCalenderChange(PostingDatePar: Date): Boolean
        var
            DateLoc: Record Date;
            ResourcesSetupLoc: Record "Resources Setup";
            CalendarMgtLoc: Codeunit "Calendar Management";
            TempText: Text;
        begin
            ResourcesSetupLoc.Get;

            DateLoc.Get(DateLoc."Period Type"::Date, PostingDatePar);
            if (CalendarMgtLoc.CheckCustomizedDateStatus(0, '', '', ResourcesSetupLoc."KVSPSABase Calendar Code", PostingDatePar, TempText)) and
               (DateLoc."Period No." <> 6) // Saturday
            then
                exit(true);
            exit(false);
        end;

        local procedure CheckTimeEntry(PostingDatePar: Date; ResourceNoPar: Code[20])
        var
            EmployeeFieldLineLoc: Record EmployeeFieldLineTVX;
            UserSetupLoc: Record "User Setup";
            EmployeeLoc: Record "EmployeeTVX";
            TimeAccountLoc: Record TimeAccountTVX;
            FoundLoc: Boolean;
        begin
            FoundLoc := false;

            // Find User and tempvision employee
            UserSetupLoc.SetRange("KVSPSAResource No.", ResourceNoPar);
            UserSetupLoc.FindFirst;
            EmployeeLoc.SetRange("Employee User ID", UserSetupLoc."User ID");
            EmployeeLoc.FindFirst;

            // filter time acocunts according to new setup field
            TimeAccountLoc.SetRange("Class (Individual)", TempVisionSetupVol3T."HÖR/TAClassIndividual");
            if TimeAccountLoc.FINDSET(FALSE) then begin
                EmployeeFieldLineLoc.SetRange("W/Employee No.", EmployeeLoc."No.");
                EmployeeFieldLineLoc.SetRange("W/From Date", PostingDatePar);
                EmployeeFieldLineLoc.SetRange("W/Status Appl. Management", EmployeeFieldLineLoc."W/Status Appl. Management"::Approved);
                repeat
                    // find time entry for time account
                    EmployeeFieldLineLoc.SetRange("W/Time Acc. No. - Miss. Day 1", TimeAccountLoc."No.");
                    if not EmployeeFieldLineLoc.IsEmpty then begin
                        exit; // found = approved
                    end;
                until (TimeAccountLoc.Next = 0);
            end else begin
                Error(NoTimeAccountFoundErr);
            end;

            Error(PostingNotApprovedErr); // not found = not approved
        end;

        [EventSubscriber(ObjectType::Table, 5026243, 'OnAfterModifyEvent', '', false, false)]
        internal procedure Sub_T5026243_OnAfterModify(var Rec: Record "KVSPSAZDE-Line"; var xRec: Record "KVSPSAZDE-Line"; RunTrigger: Boolean)
        begin
            CalcZDEHEaderBreakTime(Rec);
        end;

        [EventSubscriber(ObjectType::Table, 5026243, 'OnAfterDeleteEvent', '', false, false)]
        internal procedure Sub_T5026243_OnAfterDelete(var Rec: Record "KVSPSAZDE-Line"; RunTrigger: Boolean)
        begin
            CalcZDEHEaderBreakTime(Rec);
        end;

        local procedure CalcZDEHEaderBreakTime(ZDELinePar: Record "KVSPSAZDE-Line")
        var
            ZDEHeaderLoc: Record "KVSPSAZDE-Header";
            ZDELineLoc: Record "KVSPSAZDE-Line";
        begin
            ZDEHeaderLoc.SetRange("No.", ZDELinePar."ZDE No.");
            ZDEHeaderLoc.SetRange(Date, ZDELinePar.Date);
            if ZDEHeaderLoc.FindFirst() then begin  //suche alle Zeilen zu der ZDE Karte
                ZDELineLoc.SetRange("ZDE No.", ZDELinePar."ZDE No.");
                ZDELineLoc.SetRange(Date, ZDELinePar.Date);
                //sortiere nach startzeit audsteigend
                ZDELineLoc.SetCurrentKey("Start Time");
                ZDELineLoc.SetAscending("Start Time", true);
                //finde ersten Datensatz
                if (ZDELineLoc.FindFirst()) and (ZDELineLoc."Start Time" <> 0T) then begin
                    //Schreibe Startzeit in Kopf mit einem Vallidate in Startzeit
                    ZDEHeaderLoc.Validate("From Time", ZDELineLoc."Start Time");
                end;
                //finde letzten Datensatz
                if ZDELineLoc.FindLast() then begin
                    //Schreibe Endzeit in Kopf mit einem VaN
                    if ZDELineLoc."End Time" <> 0T then begin
                        ZDEHeaderLoc.Validate("To Time", ZDELineLoc."End Time");
                    end else begin
                        ZDEHeaderLoc.Validate("To Time", ZDELinePar."End Time");
                    end;
                end;
                ZDEHeaderLoc.CalcFields("Qty. Allocated");
                ZDEHeaderLoc.Validate("Break Time", ((ZDEHeaderLoc."To Time" - ZDEHeaderLoc."From Time") / 3600000) - (ZDEHeaderLoc."Qty. Allocated"));
                ZDEHeaderLoc.Modify(true);
            end;
        end;

        */
}
