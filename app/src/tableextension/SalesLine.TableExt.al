tableextension 50012 "HISSales Line" extends "Sales Line"
{
    fields
    {
        modify("Job No.")
        {
            TableRelation = Job."No." where(Blocked = filter(" "),
                                             Status = filter(<> Completed));
        }

        // TODO: HIS Check if still necessary HIS025.dako
        //Unsupported feature: Code Insertion on ""Entry No. Planning Entry"(Field 67424)".

        //trigger OnLookup(var Text: Text): Boolean
        //var
        //_HISLoc_: Boolean;
        //rAdvPlanEntry: Record "KVSADVAdvance Planning Entry";
        //pAdvPlanEntries: Page "Sales Advance Planning Entries";
        //begin
        /*
        //HIS025.dako++
        //Table Relation:
        //IF (Adv. Source Type=CONST(Job)) "Advance Planning Entry"."Entry No." WHERE (Source Type=CONST(Job),Source No.=FIELD(Adv. Source No.),Planing Type=CONST(Advance)) ELSE IF (Adv. Source Type=CONST(Sales)) "Advance Planning Entry"."Entry No." WHERE
        GetSalesHeader();
        if "Adv. Source Type" = "Adv. Source Type"::Job then begin
          rAdvPlanEntry.SetRange("Source Type",rAdvPlanEntry."Source Type"::Job);
          rAdvPlanEntry.SetRange("Source No.","Adv. Source No.");
          rAdvPlanEntry.SetRange("Planing Type",rAdvPlanEntry."Planing Type"::Advance);
        end;
        if "Adv. Source Type" = "Adv. Source Type"::Sales then begin
          rAdvPlanEntry.SetRange("Source Type",rAdvPlanEntry."Source Type"::Sales);
          rAdvPlanEntry.SetRange("Source No.","Adv. Source No.");
          rAdvPlanEntry.SetRange("Planing Type",rAdvPlanEntry."Planing Type"::Advance);
        end;
        pAdvPlanEntries.LookupMode(true);
        pAdvPlanEntries.IgnoreLookUpOK();
        pAdvPlanEntries.DefSalesHeader(SalesHeader);
        pAdvPlanEntries.SetTableView(rAdvPlanEntry);
        if pAdvPlanEntries.RunModal = ACTION::LookupOK then begin
          pAdvPlanEntries.GetRecord(rAdvPlanEntry);
          Validate("Entry No. Planning Entry",rAdvPlanEntry."Entry No.");
        end;
        //HIS025.dako--
        */
        //end;

        field(50000; "HISCustomer Reference"; Code[30])
        {
            Caption = 'Customer Reference';
            DataClassification = CustomerContent;
            Description = 'HIS126.DAKO';
            TableRelation = "HISCustomer Reference"."Customer Reference No.";

            trigger OnLookup()
            var
                rCustRef: Record "HISCustomer Reference";
                rJob: Record Job;
                fCustRef: Page "HISCustomer References";
            begin
                rJob.Get("Job No.");
                rCustRef.SetRange("Customer No.", rJob."Bill-to Customer No.");
                rCustRef.SetRange("Job No.", "Job No.");
                rCustRef.SetRange(Treated, false);
                fCustRef.LookupMode(true);
                fCustRef.SetTableView(rCustRef);
                if fCustRef.RunModal() = Action::LookupOK then begin
                    fCustRef.GetRecord(rCustRef);
                    "HISCustomer Reference" := rCustRef."Customer Reference No.";
                end;
            end;
        }
    }

    procedure HISSetOrigSalesLine(SalesLine: Record "Sales Line")
    begin
        OrigSalesLine := SalesLine;
        OrigSalesLineSet := true;
    end;

    procedure HISResetOrigSalesLine()
    begin
        Clear(OrigSalesLine);
        OrigSalesLineSet := false;
    end;

    procedure HISGetOrigSalesLine(var SalesLine: Record "Sales Line"): Boolean
    begin
        SalesLine := OrigSalesLine;
        exit(OrigSalesLineSet);
    end;
    // TODO: HIS Check if Rec.TestField("Line No."); still necessary (HIS.DAKO)
    //Unsupported feature: Code Modification on "GetActivitySingleLine(PROCEDURE 5025852)".

    //procedure GetActivitySingleLine();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    // START PSA117.stw
    with SalesLineLoc do begin
      SalesLineLoc := Rec;  //new
      GetActivityLoc.GetActForSalesLine(SalesLineLoc);
      CreateDim(
    #6..9
      Rec := SalesLineLoc;  //new
    end;
    // STOP PSA117.stw
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    // START PSA117.stw
    with SalesLineLoc do begin
      // HIS.DAKO++
      Rec.TestField("Line No.");
      // HIS.DAKO--
    #3..12
    */
    //end;

    var
        OrigSalesLine: Record "Sales Line";
        OrigSalesLineSet: Boolean;
}
