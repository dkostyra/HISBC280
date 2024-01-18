pageextension 50511 HISpageextension50511 extends "CockpitKeyData/TM"
{
    layout
    {
        modify(GnNumEmplTotal)
        {
            ApplicationArea = All;
        }
        modify(GnNumEmplEmpl)
        {
            ApplicationArea = All;
        }
        modify(GnNumEmplSub)
        {
            ApplicationArea = All;
        }
        modify(GnNumEmplLeased)
        {
            ApplicationArea = All;
        }
        modify(GnNumEmplAppl)
        {
            ApplicationArea = All;
        }
        modify(GnNumEmplService)
        {
            ApplicationArea = All;
        }
        modify(GnNumEmplTrainee)
        {
            ApplicationArea = All;
        }
        modify(GnNumEmplAppr)
        {
            ApplicationArea = All;
        }
        modify(GnNumEmplStud)
        {
            ApplicationArea = All;
        }
        modify(GnNumEmplIndi)
        {
            ApplicationArea = All;
        }
        modify(GnNumEmplFullTime)
        {
            ApplicationArea = All;
        }
        modify(GnNumEmplPartTime)
        {
            ApplicationArea = All;
        }
        modify(GnRelFemale)
        {
            Visible = GbRelFemaleMaleDiverseVisi;
            ApplicationArea = All;
        }
        modify(GnRelMale)
        {
            Visible = GbRelFemaleMaleDiverseVisi;
            ApplicationArea = All;
        }
        modify(GnAverageAge)
        {
            ApplicationArea = All;
        }
        modify(GnAverageSeniority)
        {
            ApplicationArea = All;
        }
        modify(GnRelSalaried)
        {
            ApplicationArea = All;
        }
        modify(GnRelCommercial)
        {
            ApplicationArea = All;
        }
        modify(GnEducationRate)
        {
            ApplicationArea = All;
        }
        modify(GnEngagementRate)
        {
            ApplicationArea = All;
        }
        modify(GnAverageApplProcTime)
        {
            ApplicationArea = All;
        }
        modify(GnJobsUnfilled)
        {
            ApplicationArea = All;
        }
        modify(GnContractsLimited)
        {
            ApplicationArea = All;
        }
        modify(GnContractsUnlimited)
        {
            ApplicationArea = All;
        }
        modify(GnAbsDayPlannedTAGroup)
        {
            ApplicationArea = All;
        }
        modify(GnAbsDayUnplannedTAGroup)
        {
            ApplicationArea = All;
        }
        modify(GnAbsDayIndiv1TAGroup)
        {
            ApplicationArea = All;
        }
        modify(GnAbsDayIndiv2TAGroup)
        {
            ApplicationArea = All;
        }
        addafter(GnRelMale)
        {
            field(HISGnRelDiverse; GnRelDiverse)
            {
                ApplicationArea = All;
                BlankZero = true;
                Caption = 'Employee Relation Diverse';
                Visible = GbRelFemaleMaleDiverseVisi;
            }
        }
    }

    var
        GuStdServices: Codeunit "StandardServices/T";

    var
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;

    var
        GbRelFemaleMaleDiverse: Boolean;

    var
        GnTotalFemaleMaleDiverse: Decimal;

    var
        GnNumMale: Decimal;
        GnNumDiverse: Decimal;

    var
        GnRelDiverse: Decimal;

    var
        [InDataSet]
        GbRelFemaleMaleDiverseVisi: Boolean;


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GuApplServices.TMUserAccessCheck('P5056740');

        GrSetupTM.Get('1');

        #5..13
        GnNumEmplIndi := 0;
        GnNumEmplFullTime := 0;
        GnNumEmplPartTime := 0;
        GnTotalFemaleMale := 0;
        GnNumFemale := 0;
        GnRelFemale := 0;
        GnRelMale := 0;
        GnTotalAge := 0;
        GnNumAge := 0;
        GnAverageAge := 0;
        #24..49
        GbNumEmplStudVisi := false;
        GbNumEmplIndiVisi := false;
        GbNumEmplHrsWeekVisi := false;
        GbRelFemaleMaleVisi := false;
        GbAverageAgeVisi := false;
        GbAverageSeniorityVisi := false;
        GbRelSalariedCommercialVisi := false;
        #57..87
          GbNumEmplIndi := GrSetupCock.NumEmplIndi;
          GbNumEmplHrsWeek := GrSetupCock.NumEmplHrsWeek;
          GnNumEmplHrsWeekThreshold := GrSetupCock.NumEmplHrsWeekThreshold;
          GbRelFemaleMale := GrSetupCock.RelFemaleMale;
          GbAverageAge := GrSetupCock.AverageAge;
          GbAverageSeniority := GrSetupCock.AverageSeniority;
          GbRelSalariedCommercial := GrSetupCock.RelSalariedCommercial;
        #95..129
            GbNumEmplIndi := GrUserCock.NumEmplIndi;
            GbNumEmplHrsWeek := GrUserCock.NumEmplHrsWeek;
            GnNumEmplHrsWeekThreshold := GrUserCock.NumEmplHrsWeekThreshold;
            GbRelFemaleMale := GrUserCock.RelFemaleMale;
            GbAverageAge := GrUserCock.AverageAge;
            GbAverageSeniority := GrUserCock.AverageSeniority;
            GbRelSalariedCommercial := GrUserCock.RelSalariedCommercial;
        #137..390
          end;
        end;

        if GbRelFemaleMale then begin
          GbRelFemaleMaleVisi := true;
          GrEmployee.Reset;
          GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
          if GbFilterEmplStatusActive then begin
        #399..402
          end;
          if GrEmployee.Find('-') then begin
            repeat
              if (GrEmployee.Sex = GrEmployee.Sex::female) or (GrEmployee.Sex = GrEmployee.Sex::male) then begin
                GnTotalFemaleMale := GnTotalFemaleMale + 1;
              end;
              if GrEmployee.Sex = GrEmployee.Sex::female then begin
                GnNumFemale := GnNumFemale + 1;
              end;
            until GrEmployee.Next = 0;
          end;
          if GnTotalFemaleMale > 0 then begin
            GnRelFemale := GnNumFemale * 100 / GnTotalFemaleMale;
            GnRelMale := 100 - GnRelFemale;
          end;
        end;

        #420..431
              if GrEmployee.Age > 0 then begin
                GnTotalAge := GnTotalAge + GrEmployee.Age;
                GnNumAge := GnNumAge + 1;
              end;
            until GrEmployee.Next = 0;
          end;
        #438..754
            end;
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        GuStdServices.TvUserPermissionCheckPage(CurrPage.ObjectId(false),GoPermissionType);
        if GoPermissionType = GoPermissionType::read then begin
          CurrPage.Editable(false);
          GbPermissionEnabled := false;
        end else begin
          GbPermissionEnabled := true;
        end;
        #2..16
        GnTotalFemaleMaleDiverse := 0;
        GnNumFemale := 0;
        GnNumMale := 0;
        GnNumDiverse := 0;
        GnRelFemale := 0;
        GnRelMale := 0;
        GnRelDiverse := 0;
        #21..52
        GbRelFemaleMaleDiverseVisi := false;
        #54..90
          GbRelFemaleMaleDiverse := GrSetupCock.RelFemaleMaleDiverse;
        #92..132
            GbRelFemaleMaleDiverse := GrUserCock.RelFemaleMaleDiverse;
        #134..393
        if GbRelFemaleMaleDiverse then begin
          GbRelFemaleMaleDiverseVisi := true;
        #396..405
              if (GrEmployee.Sex = GrEmployee.Sex::female) or (GrEmployee.Sex = GrEmployee.Sex::male) or (GrEmployee.Sex = GrEmployee.Sex::diverse) then begin
                GnTotalFemaleMaleDiverse := GnTotalFemaleMaleDiverse + 1;
        #408..411
              if GrEmployee.Sex = GrEmployee.Sex::male then begin
                GnNumMale := GnNumMale + 1;
              end;
              if GrEmployee.Sex = GrEmployee.Sex::diverse then begin
                GnNumDiverse := GnNumDiverse + 1;
        #435..437
          if GnTotalFemaleMaleDiverse > 0 then begin
            GnRelFemale := GnNumFemale * 100 / GnTotalFemaleMaleDiverse;
            GnRelMale := GnNumMale * 100 / GnTotalFemaleMaleDiverse;
            GnRelDiverse := GnNumDiverse * 100 / GnTotalFemaleMaleDiverse;
        #417..757
        */
        //end;
}

