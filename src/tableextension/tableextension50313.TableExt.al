tableextension 50313 HIStableextension50313 extends "CASE/T"
{
    LookupPageID = "CASE List/T";
    DrillDownPageID = "CASE List/T";
    fields
    {
        modify("Allocation (5)")
        {
            OptionCaption = ' ,equal,plus,minus,round 1/0.5/0.25/0.24,Sum,Plan/Wk,RV.d,RV.Yr.bef.d,RV.h,RV.Yr.bef.h,Relax O,Relax A,V.total,HV,HRV.d,Num.DO.No.,Num.DO.Type,I1,I2,I3,AV,round 0.1,Old-V.del,TObj-h,Num.WD,Split,VAC.yr.bef.d';

            //Unsupported feature: Property Modification (OptionString) on ""Allocation (5)"(Field 123)".

        }
        modify("Allocation (6)")
        {
            OptionCaption = ' ,equal,plus,minus,round 1/0.5/0.25/0.24,Sum,Plan/Wk,RV.d,RV.Yr.bef.d,RV.h,RV.Yr.bef.h,Relax O,Relax A,V.total,HV,HRV.d,Num.DO.No.,Num.DO.Type,I1,I2,I3,AV,round 0.1,Old-V.del,TObj-h,Num.WD,Split,VAC.yr.bef.d';

            //Unsupported feature: Property Modification (OptionString) on ""Allocation (6)"(Field 132)".

        }
        modify("Allocation (7)")
        {
            OptionCaption = ' ,equal,plus,minus,round 1/0.5/0.25/0.24,Sum,Plan/Wk,RV.d,RV.Yr.bef.d,RV.h,RV.Yr.bef.h,Relax O,Relax A,V.total,HV,HRV.d,Num.DO.No.,Num.DO.Type,I1,I2,I3,AV,round 0.1,Old-V.del,TObj-h,Num.WD,Split,VAC.yr.bef.d';

            //Unsupported feature: Property Modification (OptionString) on ""Allocation (7)"(Field 142)".

        }
        field(4; HISHide; Boolean)
        {
            Caption = 'Hide';
        }
        field(64; "HISIf no Clocking"; Boolean)
        {
            Caption = 'If no Clocking';
        }
        field(310; "HISFDC 2x CASE Prog1 Inactive"; Boolean)
        {
            Caption = 'FDC 2x CASE Prog1 Inactive';
        }
        field(311; "HISThen Terminal Clock. 2 n. Day"; Boolean)
        {
            Caption = 'Then Terminal Clock. 2 n. Day';
            DataClassification = ToBeClassified;
        }
    }
}

