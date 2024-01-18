tableextension 50329 HIStableextension50329 extends "Absent Time Application/T"
{
    // DS01 30.10.2020 Neue Felder für Agiles Workflow
    fields
    {

        //Unsupported feature: Property Modification (Data type) on ""Stand-In Name 2"(Field 27)".

        modify("Created by User No.")
        {
            TableRelation = "User Line Vol.1/T"."User No.";
        }
        field(50000; "HISAgiles Substitute No."; Code[20])
        {
            Caption = 'Agiles Superior No.';
            DataClassification = ToBeClassified;
            Description = 'DS01';
            TableRelation = "aWF - Employee".Code;
        }
        field(50001; "HISAgiles Substitute Name"; Text[80])
        {
            CalcFormula = Lookup ("aWF - Employee".Name WHERE (Code = FIELD ("Agiles Substitute No.")));
            Caption = 'Agiles Substitute Name';
            Description = 'DS01';
            Editable = false;
            FieldClass = FlowField;
        }
    }


    //Unsupported feature: Code Modification on "OnInsert".

    //trigger OnInsert()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    GrSetup.Get('1');
    GrSetup2.Get('1');
    if not GrEmployee.Get("Employee No.") then begin
    #4..114

    GrATAppl.Reset;
    GrATAppl.SetCurrentKey(GrATAppl."Process No.");
    if GrATAppl.Find('+') then begin
      "Process No." := GrATAppl."Process No." + 1;
    end;
    GiMTLineNo := 10000;
    GrATAppl.Reset;
    GrATAppl.SetRange(GrATAppl."Employee No.","Employee No.");
    GrATAppl.SetRange(GrATAppl."From Date","From Date");
    GrATAppl.SetRange(GrATAppl."To Date","To Date");
    if GrATAppl.Find('+') then begin
      GiMTLineNo := GrATAppl."Line No." + 10000;
    end;
    "Line No." := GiMTLineNo;
    #130..138
       ("Superior No. 4" = '') and ("Superior No. 5" = '') and ("Superior No. 6" = '') then begin
      GrEmplFieldLine.Reset;
      GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.","Employee No.");
      GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'WORKFLOW');
      if "Clocking Type" = 0 then begin
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Workflow-Control",
           GrEmplFieldLine."Workflow-Control"::"Absent Time Applications");
    #146..466
        TimeCorrectionLineNew("Superior No. 6",true);
      end;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..117
    if GrATAppl.FindLast then begin
    #119..125
    if GrATAppl.FindLast then begin
    #127..141
      GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstWORKFLOW);
    #143..469
    */
    //end;


    //Unsupported feature: Code Modification on "WorkFlowLineNew(PROCEDURE 1113500000)".

    //procedure WorkFlowLineNew();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    LiLineNo := 10000;
    GrEmplFieldLine.Reset;
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",PcEmplNo);
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'WORKFLOWLINE');
    if GrEmplFieldLine.Find('+') then begin
      LiLineNo := GrEmplFieldLine."Line No." + 10000;
    end;
    GrEmplFieldLine.Init;
    GrEmplFieldLine."Employee No." := PcEmplNo;
    GrEmplFieldLine."Empl. Field No." := 'WORKFLOWLINE';
    GrEmplFieldLine."Line No." := LiLineNo;
    GrEmplFieldLine.Insert;
    GrEmplFieldLine."W/Employee No." := "Employee No.";
    #14..121
          "TA No. Workflow","TA Value Workflow",Comment,0,Format("Process No."));
      end;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..3
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstWORKFLOWLINE);
    if GrEmplFieldLine.FindLast then begin
    #6..9
    GrEmplFieldLine."Empl. Field No." := TgConstWORKFLOWLINE;
    #11..124
    */
    //end;


    //Unsupported feature: Code Modification on "WorkFlowLineCancel(PROCEDURE 2)".

    //procedure WorkFlowLineCancel();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    GrEmplFieldLine.Reset;
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",PcEmplNo);
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'WORKFLOWLINE');
    GrEmplFieldLine.SetRange(GrEmplFieldLine."W/Employee No.","Employee No.");
    GrEmplFieldLine.SetRange(GrEmplFieldLine."W/From Date","From Date");
    GrEmplFieldLine.SetRange(GrEmplFieldLine."W/To Date","To Date");
    #7..10
      GrEmplFieldLine."W/Status Processing" := false;
      GrEmplFieldLine.Modify;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    GrEmplFieldLine.Reset;
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",PcEmplNo);
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstWORKFLOWLINE);
    #4..13
    */
    //end;


    //Unsupported feature: Code Modification on "TimeCorrectionLineNew(PROCEDURE 1000000002)".

    //procedure TimeCorrectionLineNew();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    LiLineNo := 10000;
    GrEmplFieldLine.Reset;
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",PcEmplNo);
    GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'TIMECORRECTIONLINE');
    if GrEmplFieldLine.Find('+') then begin
      LiLineNo := GrEmplFieldLine."Line No." + 10000;
    end;
    GrEmplFieldLine.Init;
    #9..91
      GuExpServices.CreateEMailTimeCorrection("Employee No.",PcEmplNo,"From Date",Rec,
        Comment,0,Format("Process No."));
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..4
    if GrEmplFieldLine.FindLast then begin
    #6..94
    */
    //end;

    //Unsupported feature: Property Deletion (LookupPageID).


    //Unsupported feature: Property Deletion (DrillDownPageID).


    var
        TgConstWORKFLOW: Label 'WORKFLOW';
        TgConstWORKFLOWLINE: Label 'WORKFLOWLINE';
}

