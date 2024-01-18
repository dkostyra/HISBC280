tableextension 50301 HIStableextension50301 extends "Employee Field Line/T"
{
    fields
    {

        //Unsupported feature: Property Modification (Data type) on ""W/Stand-In Name 2"(Field 127)".

        modify("W/Entered by User No.")
        {
            TableRelation = "User Line Vol.1/T"."User No.";
        }
        modify("Vacation Field")
        {
            OptionCaption = ' ,Agreed,Handicap,Special,Payed,Additive,Carried fwd.,C-Handicap,C-Special,Agreed H,Handicap H,Special H,Carried fwd.H,C-Handicap H,C-Special H';
        }
        modify("Vacation Value")
        {
            BlankZero = true;
        }
        modify("User No. of Last Change")
        {
            TableRelation = "User Line Vol.1/T"."User No.";
        }
        modify("Decimal Value")
        {
            BlankZero = true;
        }

        //Unsupported feature: Deletion (FieldCollection) on ""Department No. Reference"(Field 251)".


        //Unsupported feature: Deletion (FieldCollection) on ""Division No. Reference"(Field 252)".


        //Unsupported feature: Deletion (FieldCollection) on ""Activity No. Reference"(Field 253)".


        //Unsupported feature: Deletion (FieldCollection) on ""Pay Group No. Reference"(Field 254)".


        //Unsupported feature: Deletion (FieldCollection) on ""Company No. Reference"(Field 255)".


        //Unsupported feature: Deletion (FieldCollection) on ""Group No. 1 Reference"(Field 256)".


        //Unsupported feature: Deletion (FieldCollection) on ""Group No. 2 Reference"(Field 257)".


        //Unsupported feature: Deletion (FieldCollection) on ""Group No. 3 Reference"(Field 258)".


        //Unsupported feature: Deletion (FieldCollection) on ""Time Object No. Reference"(Field 259)".

        field(260; "HISField Name"; Text[30])
        {
            Caption = 'Field Name';
        }
        field(261; "HISField Value"; Text[80])
        {
            Caption = 'Field Value';
        }
        field(262; "HISField Value from Date"; Date)
        {
            Caption = 'Field Value from Date';
        }
        field(263; "HISField Value to Date"; Date)
        {
            Caption = 'Field Value to Date';
        }
    }


    //Unsupported feature: Code Modification on "OnModify".

    //trigger OnModify()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    WorkFlowLineCheck;

    if "Workflow-Control" > 0 then begin
    #4..91
          GrATAppl."Superior Date 6" := "W/Superior Date 6";
          GrATAppl."Status Appl. Management" := "W/Status Appl. Management";
          GrATAppl.Modify;
          LcEmplField := 'WORKFLOWLINE';
          if "W/Clocking Type" > 0 then begin
            LcEmplField := 'TIMECORRECTIONLINE';
          end;
          if (GrATAppl."Stand-In No. 1" <> '') and (GrATAppl."Stand-In No. 1" <> "Employee No.") then begin
            WorkFlowLineUpdate(GrATAppl."Stand-In No. 1",LcEmplField);
    #101..320
      end;
    end;

    if "Empl. Field No." = 'PLAN' then begin
      GrEmplFieldLine.Reset;
      GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.","Employee No.");
      GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'PLAN');
      if GrEmplFieldLine.Find('-') then begin
        repeat
          if (GrEmplFieldLine."From Date" <> 0D) and (GrEmplFieldLine."To Date" <> 0D) and
    #331..347
    "Date of Last Change" := Today;
    "Time of Last Change" := Time;
    "User No. of Last Change" := UpperCase(UserId);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..94
          LcEmplField := TgConstWORKFLOWLINE;
          if "W/Clocking Type" > 0 then begin
            LcEmplField := TgConstTIMECORRECTIONLINE;
    #98..323
    if "Empl. Field No." = TgConstPLAN then begin
      GrEmplFieldLine.Reset;
      GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.","Employee No.");
      GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstPLAN);
    #328..350
    */
    //end;

    var
        TgConstPLAN: Label 'PLAN';
        TgConstTIMECORRECTIONLINE: Label 'TIMECORRECTIONLINE';
        TgConstWORKFLOWLINE: Label 'WORKFLOWLINE';
}

