codeunit 5056405 "HISClockingServices/T"
{
    TableNo = "Job Queue Entry";

    trigger OnRun()
    begin
    end;

    var
        GuStdServices: Codeunit "StandardServices/T";
        GrSetup: Record "TempVision Setup Vol.1/T";
        GrSetup2: Record "TempVision Setup Vol.2/T";
        GrTimeClock: Record "Time Clocking/T";
        TgError001: Label 'Cause of absence %1 not correct ! Please try again';
        TgError002: Label 'You have to choose an employee';
        TgError003: Label 'You have to enter a valid from/to date';
        TgError004: Label 'You have to enter a cause of absence';
        TgError005: Label 'This program is blocked for this user !';
        TgError006: Label 'Special Day %1 invalid. Please try again';
        TgError007: Label 'You have to create a Special Day';

    [Scope('Internal')]
    procedure ReadTimeClockComeLeave(PcEmplNo: Code[20]; PdDate: Date; PbActClock: Boolean; var PzFirstComeClock: Time; var PcFirstComeRef: Code[1]; var PoFirstComeSource: Option Terminalbuchung,"eingefügte Buchung","gelöschte Buchung","automatische Buchung"; var PzLastComeClock: Time; var PcLastComeRef: Code[1]; var PoLastComeSource: Option Terminalbuchung,"eingefügte Buchung","gelöschte Buchung","automatische Buchung"; var PzFirstLeaveClock: Time; var PcFirstLeaveRef: Code[1]; var PoFirstLeaveSource: Option Terminalbuchung,"eingefügte Buchung","gelöschte Buchung","automatische Buchung"; var PzLastLeaveClock: Time; var PcLastLeaveRef: Code[1]; var PoLastLeaveSource: Option Terminalbuchung,"eingefügte Buchung","gelöschte Buchung","automatische Buchung")
    var
        LbFirst: Boolean;
    begin
        //ReadTimeClockComeLeave

        LbFirst := true;
        PzFirstComeClock := 0T;
        PcFirstComeRef := '';
        PoFirstComeSource := 0;
        PzLastComeClock := 0T;
        PcLastComeRef := '';
        PoLastComeSource := 0;
        PzFirstLeaveClock := 0T;
        PcFirstLeaveRef := '';
        PoFirstLeaveSource := 0;
        PzLastLeaveClock := 0T;
        PcLastLeaveRef := '';
        PoLastLeaveSource := 0;

        GrTimeClock.Reset;
        GrTimeClock.SetRange(GrTimeClock."Employee No.", PcEmplNo);
        GrTimeClock.SetRange(GrTimeClock."Current Date", PdDate);
        if GrTimeClock.Find('-') then begin
            repeat
                if LbFirst then begin
                    LbFirst := false;
                    if GrTimeClock."Coming Source" <> GrTimeClock."Coming Source"::"Deleted Clocking" then begin
                        if not PbActClock then begin
                            if GrTimeClock."Coming Clocking Original" <> 0T then begin
                                PzFirstComeClock := GrTimeClock."Coming Clocking Original";
                                PcFirstComeRef := GrTimeClock."Coming Ref. Original";
                            end;
                        end else begin
                            if GrTimeClock."Coming Clocking Actual" <> 0T then begin
                                PzFirstComeClock := GrTimeClock."Coming Clocking Actual";
                                PcFirstComeRef := GrTimeClock."Coming Ref. Actual";
                            end;
                        end;
                        PoFirstComeSource := GrTimeClock."Coming Source";
                    end;
                    if GrTimeClock."Leaving Source" <> GrTimeClock."Leaving Source"::"Deleted Clocking" then begin
                        if not PbActClock then begin
                            if GrTimeClock."Leaving Clocking Original" <> 0T then begin
                                PzFirstLeaveClock := GrTimeClock."Leaving Clocking Original";
                                PcFirstLeaveRef := GrTimeClock."Leaving Ref. Original";
                            end;
                        end else begin
                            if GrTimeClock."Leaving Clocking Actual" <> 0T then begin
                                PzFirstLeaveClock := GrTimeClock."Leaving Clocking Actual";
                                PcFirstLeaveRef := GrTimeClock."Leaving Ref. Actual";
                            end;
                        end;
                        PoFirstLeaveSource := GrTimeClock."Leaving Source";
                    end;
                end;
                if GrTimeClock."Coming Source" <> GrTimeClock."Coming Source"::"Deleted Clocking" then begin
                    if not PbActClock then begin
                        if GrTimeClock."Coming Clocking Original" <> 0T then begin
                            PzLastComeClock := GrTimeClock."Coming Clocking Original";
                            PcLastComeRef := GrTimeClock."Coming Ref. Original";
                        end;
                    end else begin
                        if GrTimeClock."Coming Clocking Actual" <> 0T then begin
                            PzLastComeClock := GrTimeClock."Coming Clocking Actual";
                            PcLastComeRef := GrTimeClock."Coming Ref. Actual";
                        end;
                    end;
                    PoLastComeSource := GrTimeClock."Coming Source";
                end;
                if GrTimeClock."Leaving Source" <> GrTimeClock."Leaving Source"::"Deleted Clocking" then begin
                    if not PbActClock then begin
                        if GrTimeClock."Leaving Clocking Original" <> 0T then begin
                            PzLastLeaveClock := GrTimeClock."Leaving Clocking Original";
                            PcLastLeaveRef := GrTimeClock."Leaving Ref. Original";
                        end;
                    end else begin
                        if GrTimeClock."Leaving Clocking Actual" <> 0T then begin
                            PzLastLeaveClock := GrTimeClock."Leaving Clocking Actual";
                            PcLastLeaveRef := GrTimeClock."Leaving Ref. Actual";
                        end;
                    end;
                    PoLastLeaveSource := GrTimeClock."Leaving Source";
                end;
            until GrTimeClock.Next = 0;
        end;
    end;
}

