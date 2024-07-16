tableextension 50000 HISKVSADVAdvancePlanningEntry extends "KVSADVAdvance Planning Entry"
{
    fields
    {
        modify("KVSPSAADVWork Package Code")
        {
            trigger OnAfterValidate()
            begin
                HISSetCustRefForAdvPlanEntry(Rec);
            end;
        }
        modify("KVSPSAADVMilestone passed")
        {
            trigger OnAfterValidate()
            begin
                if Rec."KVSPSAADVMilestone passed" then begin
                    Rec."HISMilestone Date" := Today;
#pragma warning disable AA0139        
                    Rec."HISMilestone UserID" := UserId;
#pragma warning restore AA0139                    
                end
            end;
        }
        field(50000; "HISG/L Account No."; Code[20])
        {
            Caption = 'G/L Account No.';
            DataClassification = CustomerContent;
            TableRelation = "G/L Account" where("Direct Posting" = const(true));

            trigger OnValidate()
            var
                C_HIS_GLAccNotForPlanningTypeAdvanceErr: Label 'You can''t use G/L Account No. for Planing Type Advance Invoice.';
            begin
                if ("HISG/L Account No." <> '') and
                   ("Planing Type" = "Planing Type"::Advance)
                then
                    Error(C_HIS_GLAccNotForPlanningTypeAdvanceErr);
            end;
        }
        field(50001; "HISPosting Date"; Date)
        {
            CalcFormula = lookup("Sales Invoice Header"."Posting Date" where("No." = field("Advance Invoice No.")));
            Caption = 'Sales Inv. Posting Date';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50003; "HISCustomer Reference No."; Code[30])
        {
            Caption = 'Customer Reference No.';
            DataClassification = CustomerContent;
            Description = 'HIS126.DAKO';
            TableRelation = "HISCustomer Reference"."Customer Reference No." where("Job No." = field("Job No."), Treated = const(false));
            ValidateTableRelation = false;

            trigger OnLookup()
            var
                CustomerReference: Record "HISCustomer Reference";
                Job: Record Job;
                CustomerReferences: Page "HISCustomer References";
            begin
                Job.Get(Rec."Job No.");
                CustomerReference.SetRange("Job No.", Rec."Job No.");
                CustomerReference.SetRange(Treated, false);
                CustomerReferences.LookupMode(true);

                CustomerReferences.SetRecord(CustomerReference);
                CustomerReferences.SetTableView(CustomerReference);
                if CustomerReferences.RunModal() = Action::LookupOK then begin
                    CustomerReferences.GetRecord(CustomerReference);
                    "HISCustomer Reference No." := CustomerReference."Customer Reference No.";
                end;
            end;
        }
        field(50004; "HISRemaining Amount"; Decimal)
        {
            CalcFormula = sum("Detailed Cust. Ledg. Entry"."KVSADVNet Amount (LCY)" where("Document Type" = const(Invoice),
                                                                                     "Document No." = field("Advance Invoice No."),
                                                                                    "KVSADVAdvance Chain No." = field("Advance Chain Entry No.")));
            Caption = 'Remaining Amount (net) Sales';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50005; "HISAdvance Credit Memo No."; Code[20])
        {
            Caption = 'Advance Credit Memo No.';
            DataClassification = CustomerContent;
            Editable = false;
            TableRelation = "Sales Cr.Memo Header";
        }
        field(50006; "HISPurch. Inv. Posting Date"; Date)
        {
            CalcFormula = lookup("Purch. Inv. Header"."Posting Date" where("No." = field("Advance Invoice No.")));
            Caption = 'Purch. Inv. Posting Date';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50007; "HISPurchase Remaining Amount"; Decimal)
        {
            CalcFormula = sum("Detailed Vendor Ledg. Entry"."KVSADVNet Amount (LCY)" where("Document Type" = const(Invoice),
                                                                                      "Document No." = field("Advance Invoice No."),
                                                                                      "KVSADVAdvance Chain No." = field("Advance Chain Entry No.")));
            Caption = 'Remaining Amunt (net) Purch.';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50010; "HISMilestone Date"; Date)
        {
            Caption = 'Milestone Date';
            DataClassification = CustomerContent;
        }
        field(50011; "HISMilestone UserID"; Code[50])
        {
            Caption = 'Milestone User ID';
            DataClassification = EndUserIdentifiableInformation;
            TableRelation = User."User Name";
            ValidateTableRelation = false;
            Editable = false;
        }
        field(50020; "HISGuarantee Statement No."; Code[20])
        {
            Caption = 'Guarantee Statement No.';
            DataClassification = CustomerContent;
            TableRelation = if ("Source Account Type" = const(Customer)) "HISGuarantee Statement"
                where(
                    Type = const(HISPartnerType::Customer),
                    "Cust. Vend. No." = field("Source Account No."),
                    "Job No." = field("Job No."))
            else
            if ("Source Account Type" = const(Vendor)) "HISGuarantee Statement"
                    where(
                        Type = const(HISPartnerType::Vendor),
                        "Cust. Vend. No." = field("Source Account No."),
                        "Job No." = field("Job No."));
        }
        field(50021; "HISGuarantee Statement Status"; Enum HISGuaranteeStatementStatus)
        {
            CalcFormula = lookup("HISGuarantee Statement".Status where("No." = field("HISGuarantee Statement No.")));
            Caption = 'Guarantee Statement Status';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    trigger OnInsert()
    begin
        // TODO: KUMA ECM
        //UpdateECMDocsOnInsert(Rec."Job No.", Rec."Entry No.", Rec."HISCustomer Reference No.");
    end;

    trigger OnModify()
    begin
        // TODO: KUMA ECM
        /*
        if (Rec."HISCustomer Reference No." = '') AND (xRec."HISCustomer Reference No." <> '') then
            UpdateECMDocsOnDelete(Rec."Job No.", Rec."Entry No.", xRec."HISCustomer Reference No.")
        else
            if xRec."HISCustomer Reference No." <> Rec."HISCustomer Reference No." then begin
                UpdateECMDocsOnModify(Rec."Job No.", Rec."Entry No.", Rec."HISCustomer Reference No.");
                if xRec."HISCustomer Reference No." <> '' then
                    UpdateECMDocsOnModify(Rec."Job No.", Rec."Entry No.", xRec."HISCustomer Reference No.");
            end;
        */
    end;

    trigger OnDelete()
    begin
        // TODO: KUMA ECM
        //UpdateECMDocsOnDelete(Rec."Job No.",Rec."Entry No.",Rec."HISCustomer Reference No.");
    end;

    local procedure HISSetCustRefForAdvPlanEntry(var AdvPlanEntry: Record "KVSADVAdvance Planning Entry");
    var
        KVSPSAJobPSPLine: Record KVSPSAJobPSPLine;
    begin
        KVSPSAJobPSPLine.Reset();
        KVSPSAJobPSPLine.SetRange("Job No.", AdvPlanEntry."Job No.");
        KVSPSAJobPSPLine.SetRange(Active, true);
        KVSPSAJobPSPLine.SetRange(Type, KVSPSAJobPSPLine.Type::"Work Package");
        KVSPSAJobPSPLine.SetRange("No.", AdvPlanEntry."KVSPSAADVWork Package Code");
        KVSPSAJobPSPLine.SetRange("Phase Code", AdvPlanEntry."KVSPSAADVPhase Code"); // Phase, task, step added - Work package alone may not be unique enough
        KVSPSAJobPSPLine.SetRange("Task Code", AdvPlanEntry."KVSPSAADVTask Code");
        KVSPSAJobPSPLine.SetRange("Step Code", AdvPlanEntry."KVSPSAADVStep Code");
        if KVSPSAJobPSPLine.FindFirst() then begin
            AdvPlanEntry."HISCustomer Reference No." := KVSPSAJobPSPLine."HISCustomer Reference";
            AdvPlanEntry.Description := KVSPSAJobPSPLine.Description;
            AdvPlanEntry."Description 2" := KVSPSAJobPSPLine."Description 2";
        end else begin
            KVSPSAJobPSPLine.SetRange("Phase Code"); // Phase, task, step added - Work package alone may not be unique enough
            KVSPSAJobPSPLine.SetRange("Task Code");
            KVSPSAJobPSPLine.SetRange("Step Code");
            if KVSPSAJobPSPLine.FindFirst() then begin
                AdvPlanEntry."HISCustomer Reference No." := KVSPSAJobPSPLine."HISCustomer Reference";
                AdvPlanEntry.Description := KVSPSAJobPSPLine.Description;
                AdvPlanEntry."Description 2" := KVSPSAJobPSPLine."Description 2";
            end;
        end;
    end;

    procedure HISFromAdvancePlanningEntryToAdvancePlanningEntry(FromAdvancePlanningEntry: Record "KVSADVAdvance Planning Entry"; WithValidation: Boolean)
    begin
        if WithValidation then begin
            Rec.Validate("Job No.", FromAdvancePlanningEntry."Job No.");
            Rec.Validate("KVSPSAADVWork Package Code", FromAdvancePlanningEntry."KVSPSAADVWork Package Code");
            Rec.Validate("KVSPSAADVPhase Code", FromAdvancePlanningEntry."KVSPSAADVPhase Code");
            Rec.Validate("KVSPSAADVTask Code", FromAdvancePlanningEntry."KVSPSAADVTask Code");
            Rec.Validate("KVSPSAADVStep Code", FromAdvancePlanningEntry."KVSPSAADVStep Code");
        end else begin
            Rec."Job No." := FromAdvancePlanningEntry."Job No.";
            Rec."KVSPSAADVWork Package Code" := FromAdvancePlanningEntry."KVSPSAADVWork Package Code";
            Rec."KVSPSAADVPhase Code" := FromAdvancePlanningEntry."KVSPSAADVPhase Code";
            Rec."KVSPSAADVTask Code" := FromAdvancePlanningEntry."KVSPSAADVTask Code";
            Rec."KVSPSAADVStep Code" := FromAdvancePlanningEntry."KVSPSAADVStep Code";
        end;
    end;

    // TODO: KUMA ECM 
    /*
    LOCAL PROCEDURE UpdateECMDocsOnInsert@50001(JobNoPar@50001 : Code[20];EntrytNrPar@50000 : Integer;CustomerReferenceNoPar@50020 : Code[30]) : Boolean;
    VAR
      ECMBridgeLoc@50019 : Codeunit 5408907;
      QueryLoc@50018 : DotNet "'EcmBridge4Nav.Api, Version=2.1.0.0, Culture=neutral, PublicKeyToken=feeafc8cfa1f94b1'.EcmBridge4Nav.Api.Query" RUNONCLIENT;
      ParameterBuilderLoc@50017 : DotNet "'EcmBridge4Nav.Api, Version=2.1.0.0, Culture=neutral, PublicKeyToken=feeafc8cfa1f94b1'.EcmBridge4Nav.Api.ParameterBuilder";
      ECMFieldList@50016 : DotNet "'mscorlib, Version=4.0.0.0, Culture=neutral, PublicKeyToken=b77a5c561934e089'.System.Array" RUNONCLIENT;
      ECMField@50015 : DotNet "'EcmBridge4Nav.Api, Version=2.1.0.0, Culture=neutral, PublicKeyToken=feeafc8cfa1f94b1'.EcmBridge4Nav.Api.NavParameter.Configuration.Field" RUNONCLIENT;
      ParamaterLoc@50014 : Text;
      EntryNoText@50013 : Text[30];
      ParameterLoc2@50012 : Text;
      ParameterUpdLoc@50011 : Text;
      ParameterNewLoc@50010 : Text;
      arrayCurrVorgangsNrLoc@50009 : ARRAY [1000] OF Text;
      QueryCategoryLoc@50008 : Text;
      HitCountLoc@50007 : Integer;
      jLoc@50006 : Integer;
      kLoc@50005 : Integer;
      countMaxLoc@50004 : Integer;
      AnzPlanLfdNrFouncLoc@50003 : Boolean;
      UpdateOkLoc@50002 : Boolean;
      AdvancePlanningEntryLoc@50021 : Record 67420;
      iLoc@50022 : Integer;
      EntyNoArrayLoc@50023 : ARRAY [1000] OF Text;
      ParameterBuilderNewLoc@50024 : DotNet "'EcmBridge4Nav.Api, Version=2.1.0.0, Culture=neutral, PublicKeyToken=feeafc8cfa1f94b1'.EcmBridge4Nav.Api.ParameterBuilder";
      MyFieldValueLoc@50027 : Variant;
      MyFieldNameLoc@50026 : Text;
      MyFieldTypeLoc@50025 : Text;
      SequenceNoLoc@50028 : Integer;
      ERROR001@50032 : TextConst 'DEU=Mehr als ein Dokument gefunden.;ENU=More then one document found.';
      ERROR002@50031 : TextConst 'DEU=Fehler beim Update des Dokuments.;ENU=Error while updating the document.';
      ERROR003@50030 : TextConst 'DEU=Fehler bei Verbindung zur ECMBridge;ENU=No connection to ECMBridge';
      ERROR004@50029 : TextConst 'DEU=Fehlender Parameter fr Funktion CheckNUpdateBarcodeDoc;ENU=Missing parameter while calling function EcmAddGuaranteeNoToDocs';
    BEGIN
      // Start KVS001.mfe
      ECMBridgeLoc.InitECMBridge;
      QueryLoc := QueryLoc.Query(ECMBridgeLoc.GetClientSession);
      ParameterBuilderLoc := ParameterBuilderLoc.ParameterBuilder;
      ParameterBuilderNewLoc := ParameterBuilderNewLoc.ParameterBuilder;

      AdvancePlanningEntryLoc.RESET;
      AdvancePlanningEntryLoc.SETRANGE("Job No.",JobNoPar);
      AdvancePlanningEntryLoc.SETRANGE("Customer Reference No.",CustomerReferenceNoPar);
      IF AdvancePlanningEntryLoc.FINDFIRST THEN BEGIN
        iLoc := 0;
        REPEAT
          SetValuetoArray(EntyNoArrayLoc,iLoc,FORMAT(AdvancePlanningEntryLoc."Entry No."));
        UNTIL (AdvancePlanningEntryLoc.NEXT = 0) OR (iLoc >= 1000);
        SetValuetoArray(EntyNoArrayLoc,iLoc,FORMAT("Entry No."));
      END ELSE BEGIN
        EXIT(TRUE);
      END;

      ParameterBuilderLoc.Category := 'PSA/Verkauf/Vertrag';
      ParameterBuilderLoc.AddField('Projektnummer',JobNoPar,TRUE,TRUE,10000,FALSE,'String');
      ParameterBuilderLoc.AddField('ExBelegNr',CustomerReferenceNoPar,TRUE,TRUE,10100,FALSE,'String');
      ParamaterLoc := ParameterBuilderLoc.GetParameterString;

      QueryLoc.SetFieldValues(ParamaterLoc);
      HitCountLoc := QueryLoc.Search;
      IF HitCountLoc > 0 THEN BEGIN
        REPEAT
          QueryCategoryLoc := QueryLoc.GetValue('$Category');
          IF QueryCategoryLoc = 'PSA/Verkauf/Vertrag' THEN BEGIN
            ParameterLoc2 := QueryLoc.GetIndexValues;
            ParameterBuilderLoc.Clear;
            countMaxLoc := ParameterBuilderLoc.ParseParameterString(ParameterLoc2);
            //Read field list from parameterstring 'ParameterLoc2'
            kLoc := 0;
            AnzPlanLfdNrFouncLoc := FALSE;
            FOREACH ECMField IN ParameterBuilderLoc.Fields DO BEGIN
              IF ECMField.Name <> 'AnzahlPlanLfdNr' THEN BEGIN
                MyFieldValueLoc := ECMField.Value;
                MyFieldNameLoc := FORMAT(ECMField.Name);
                MyFieldTypeLoc := FORMAT(ECMField.DataType);
                SequenceNoLoc := 10000 + kLoc;
                ParameterBuilderNewLoc.AddField(MyFieldNameLoc,MyFieldValueLoc,TRUE,TRUE,SequenceNoLoc,FALSE,MyFieldTypeLoc);
                kLoc += 1;
              END;
            END;
            // Add current EntryNos from array EntyNoArrayLoc
            FOR jLoc := 1 TO iLoc DO BEGIN
              SequenceNoLoc := 10000 + kLoc;
              ParameterBuilderNewLoc.AddField('AnzahlPlanLfdNr',EntyNoArrayLoc[jLoc],TRUE,TRUE,SequenceNoLoc,FALSE,'String');
              kLoc += 1;
            END;
            //Get the new parameter string from the paramBuilder
            ParameterNewLoc := ParameterBuilderNewLoc.GetParameterString;
            //Set the expanded field list and update the document
            IF QueryLoc.SetIndexValues(ParameterNewLoc) THEN BEGIN
              UpdateOkLoc := QueryLoc.Update;
              IF NOT UpdateOkLoc THEN BEGIN
                ERROR(ERROR002);
                EXIT(FALSE);
              END;
            END;
          END;
        UNTIL QueryLoc.Next = FALSE;

      END;
      // Stop KVS001.mfe
    END;

    LOCAL PROCEDURE UpdateECMDocsOnModify@50009(JobNoPar@50001 : Code[20];EntrytNrPar@50000 : Integer;CustomerReferenceNoPar@50020 : Code[30]) : Boolean;
    VAR
      ECMBridgeLoc@50019 : Codeunit 5408907;
      QueryLoc@50018 : DotNet "'EcmBridge4Nav.Api, Version=2.1.0.0, Culture=neutral, PublicKeyToken=feeafc8cfa1f94b1'.EcmBridge4Nav.Api.Query" RUNONCLIENT;
      ParameterBuilderLoc@50017 : DotNet "'EcmBridge4Nav.Api, Version=2.1.0.0, Culture=neutral, PublicKeyToken=feeafc8cfa1f94b1'.EcmBridge4Nav.Api.ParameterBuilder";
      ECMFieldList@50016 : DotNet "'mscorlib, Version=4.0.0.0, Culture=neutral, PublicKeyToken=b77a5c561934e089'.System.Array" RUNONCLIENT;
      ECMField@50015 : DotNet "'EcmBridge4Nav.Api, Version=2.1.0.0, Culture=neutral, PublicKeyToken=feeafc8cfa1f94b1'.EcmBridge4Nav.Api.NavParameter.Configuration.Field" RUNONCLIENT;
      ParamaterLoc@50014 : Text;
      EntryNoText@50013 : Text[30];
      ParameterLoc2@50012 : Text;
      ParameterUpdLoc@50011 : Text;
      ParameterNewLoc@50010 : Text;
      arrayCurrVorgangsNrLoc@50009 : ARRAY [1000] OF Text;
      QueryCategoryLoc@50008 : Text;
      HitCountLoc@50007 : Integer;
      jLoc@50006 : Integer;
      kLoc@50005 : Integer;
      countMaxLoc@50004 : Integer;
      AnzPlanLfdNrFouncLoc@50003 : Boolean;
      UpdateOkLoc@50002 : Boolean;
      AdvancePlanningEntryLoc@50021 : Record 67420;
      iLoc@50022 : Integer;
      EntyNoArrayLoc@50023 : ARRAY [1000] OF Text;
      ParameterBuilderNewLoc@50024 : DotNet "'EcmBridge4Nav.Api, Version=2.1.0.0, Culture=neutral, PublicKeyToken=feeafc8cfa1f94b1'.EcmBridge4Nav.Api.ParameterBuilder";
      MyFieldValueLoc@50027 : Variant;
      MyFieldNameLoc@50026 : Text;
      MyFieldTypeLoc@50025 : Text;
      SequenceNoLoc@50028 : Integer;
      ERROR001@50032 : TextConst 'DEU=Mehr als ein Dokument gefunden.;ENU=More then one document found.';
      ERROR002@50031 : TextConst 'DEU=Fehler beim Update des Dokuments.;ENU=Error while updating the document.';
      ERROR003@50030 : TextConst 'DEU=Fehler bei Verbindung zur ECMBridge;ENU=No connection to ECMBridge';
      ERROR004@50029 : TextConst 'DEU=Fehlender Parameter fr Funktion CheckNUpdateBarcodeDoc;ENU=Missing parameter while calling function EcmAddGuaranteeNoToDocs';
    BEGIN
      // Start KVS001.mfe
      ECMBridgeLoc.InitECMBridge;
      QueryLoc := QueryLoc.Query(ECMBridgeLoc.GetClientSession);
      ParameterBuilderLoc := ParameterBuilderLoc.ParameterBuilder;
      ParameterBuilderNewLoc := ParameterBuilderNewLoc.ParameterBuilder;

      AdvancePlanningEntryLoc.RESET;
      AdvancePlanningEntryLoc.SETRANGE("Job No.",JobNoPar);
      AdvancePlanningEntryLoc.SETRANGE("Customer Reference No.",CustomerReferenceNoPar);
      IF AdvancePlanningEntryLoc.FINDFIRST THEN BEGIN
        iLoc := 0;
        REPEAT
          SetValuetoArray(EntyNoArrayLoc,iLoc,FORMAT(AdvancePlanningEntryLoc."Entry No."));
        UNTIL (AdvancePlanningEntryLoc.NEXT = 0) OR (iLoc >= 1000);
        SetValuetoArray(EntyNoArrayLoc,iLoc,FORMAT("Entry No."));
      END ELSE BEGIN
        EXIT(TRUE);
      END;

      ParameterBuilderLoc.Category := 'PSA/Verkauf/Vertrag';
      ParameterBuilderLoc.AddField('Projektnummer',JobNoPar,TRUE,TRUE,10000,FALSE,'String');
      ParameterBuilderLoc.AddField('ExBelegNr',CustomerReferenceNoPar,TRUE,TRUE,10100,FALSE,'String');
      ParamaterLoc := ParameterBuilderLoc.GetParameterString;

      QueryLoc.SetFieldValues(ParamaterLoc);
      HitCountLoc := QueryLoc.Search;
      IF HitCountLoc > 0 THEN BEGIN
        REPEAT
          QueryCategoryLoc := QueryLoc.GetValue('$Category');
          IF QueryCategoryLoc = 'PSA/Verkauf/Vertrag' THEN BEGIN
            ParameterLoc2 := QueryLoc.GetIndexValues;
            ParameterBuilderLoc.Clear;
            countMaxLoc := ParameterBuilderLoc.ParseParameterString(ParameterLoc2);
            //Read field list from parameterstring 'ParameterLoc2'
            kLoc := 0;
            AnzPlanLfdNrFouncLoc := FALSE;
            FOREACH ECMField IN ParameterBuilderLoc.Fields DO BEGIN
              IF ECMField.Name <> 'AnzahlPlanLfdNr' THEN BEGIN
                MyFieldValueLoc := ECMField.Value;
                MyFieldNameLoc := FORMAT(ECMField.Name);
                MyFieldTypeLoc := FORMAT(ECMField.DataType);
                SequenceNoLoc := 10000 + kLoc;
                ParameterBuilderNewLoc.AddField(MyFieldNameLoc,MyFieldValueLoc,TRUE,TRUE,SequenceNoLoc,FALSE,MyFieldTypeLoc);
                kLoc += 1;
              END;
            END;
            // Add current EntryNos from array EntyNoArrayLoc
            FOR jLoc := 1 TO iLoc DO BEGIN
              SequenceNoLoc := 10000 + kLoc;
              ParameterBuilderNewLoc.AddField('AnzahlPlanLfdNr',EntyNoArrayLoc[jLoc],TRUE,TRUE,SequenceNoLoc,FALSE,'String');
              kLoc += 1;
            END;
            //Get the new parameter string from the paramBuilder
            ParameterNewLoc := ParameterBuilderNewLoc.GetParameterString;
            //Set the expanded field list and update the document
            IF QueryLoc.SetIndexValues(ParameterNewLoc) THEN BEGIN
              UpdateOkLoc := QueryLoc.Update;
              IF NOT UpdateOkLoc THEN BEGIN
                ERROR(ERROR002);
                EXIT(FALSE);
              END;
            END;
          END;
        UNTIL QueryLoc.Next = FALSE;

      END;
      // Stop KVS001.mfe
    END;

    LOCAL PROCEDURE UpdateECMDocsOnDelete@50013(JobNoPar@50001 : Code[20];EntrytNrPar@50000 : Integer;CustomerReferenceNoPar@50020 : Code[30]) : Boolean;
    VAR
      ECMBridgeLoc@50019 : Codeunit 5408907;
      QueryLoc@50018 : DotNet "'EcmBridge4Nav.Api, Version=2.1.0.0, Culture=neutral, PublicKeyToken=feeafc8cfa1f94b1'.EcmBridge4Nav.Api.Query" RUNONCLIENT;
      ParameterBuilderLoc@50017 : DotNet "'EcmBridge4Nav.Api, Version=2.1.0.0, Culture=neutral, PublicKeyToken=feeafc8cfa1f94b1'.EcmBridge4Nav.Api.ParameterBuilder";
      ECMFieldList@50016 : DotNet "'mscorlib, Version=4.0.0.0, Culture=neutral, PublicKeyToken=b77a5c561934e089'.System.Array" RUNONCLIENT;
      ECMField@50015 : DotNet "'EcmBridge4Nav.Api, Version=2.1.0.0, Culture=neutral, PublicKeyToken=feeafc8cfa1f94b1'.EcmBridge4Nav.Api.NavParameter.Configuration.Field" RUNONCLIENT;
      ParamaterLoc@50014 : Text;
      EntryNoText@50013 : Text[30];
      ParameterLoc2@50012 : Text;
      ParameterUpdLoc@50011 : Text;
      ParameterNewLoc@50010 : Text;
      arrayCurrVorgangsNrLoc@50009 : ARRAY [1000] OF Text;
      QueryCategoryLoc@50008 : Text;
      HitCountLoc@50007 : Integer;
      jLoc@50006 : Integer;
      kLoc@50005 : Integer;
      countMaxLoc@50004 : Integer;
      AnzPlanLfdNrFouncLoc@50003 : Boolean;
      UpdateOkLoc@50002 : Boolean;
      AdvancePlanningEntryLoc@50021 : Record 67420;
      iLoc@50022 : Integer;
      EntyNoArrayLoc@50023 : ARRAY [1000] OF Text;
      ParameterBuilderNewLoc@50024 : DotNet "'EcmBridge4Nav.Api, Version=2.1.0.0, Culture=neutral, PublicKeyToken=feeafc8cfa1f94b1'.EcmBridge4Nav.Api.ParameterBuilder";
      MyFieldValueLoc@50027 : Variant;
      MyFieldNameLoc@50026 : Text;
      MyFieldTypeLoc@50025 : Text;
      SequenceNoLoc@50028 : Integer;
      ERROR001@50032 : TextConst 'DEU=Mehr als ein Dokument gefunden.;ENU=More then one document found.';
      ERROR002@50031 : TextConst 'DEU=Fehler beim Update des Dokuments.;ENU=Error while updating the document.';
      ERROR003@50030 : TextConst 'DEU=Fehler bei Verbindung zur ECMBridge;ENU=No connection to ECMBridge';
      ERROR004@50029 : TextConst 'DEU=Fehlender Parameter fr Funktion CheckNUpdateBarcodeDoc;ENU=Missing parameter while calling function EcmAddGuaranteeNoToDocs';
      MyFieldNamePrevLoc@60000 : Text;
      MyFieldValuePrevLoc@60001 : Variant;
    BEGIN
      // Start KVS001.mfe
      ECMBridgeLoc.InitECMBridge;
      QueryLoc := QueryLoc.Query(ECMBridgeLoc.GetClientSession);
      ParameterBuilderLoc := ParameterBuilderLoc.ParameterBuilder;
      ParameterBuilderNewLoc := ParameterBuilderNewLoc.ParameterBuilder;

      AdvancePlanningEntryLoc.RESET;
      AdvancePlanningEntryLoc.SETRANGE("Job No.",JobNoPar);
      AdvancePlanningEntryLoc.SETRANGE("Customer Reference No.",CustomerReferenceNoPar);
      IF AdvancePlanningEntryLoc.FINDFIRST THEN BEGIN
        iLoc := 0;
        REPEAT
          IF AdvancePlanningEntryLoc."Entry No." <> EntrytNrPar THEN BEGIN
            SetValuetoArray(EntyNoArrayLoc,iLoc,FORMAT(AdvancePlanningEntryLoc."Entry No."));
          END;
        UNTIL (AdvancePlanningEntryLoc.NEXT = 0) OR (iLoc >= 1000);
      END ELSE BEGIN
        EXIT(TRUE);
      END;

      ParameterBuilderLoc.Category := 'PSA/Verkauf/Vertrag';
      ParameterBuilderLoc.AddField('Projektnummer',JobNoPar,TRUE,TRUE,10000,FALSE,'String');
      //ParameterBuilderLoc.AddField('ExBelegNr', CustomerReferenceNoPar, TRUE, TRUE, 10100, FALSE, 'String');
      ParameterBuilderLoc.AddField('AnzahlPlanLfdNr',EntrytNrPar,TRUE,TRUE,10200,FALSE,'String');
      ParamaterLoc := ParameterBuilderLoc.GetParameterString;

      QueryLoc.SetFieldValues(ParamaterLoc);
      HitCountLoc := QueryLoc.Search;
      IF HitCountLoc > 0 THEN BEGIN
        REPEAT
          QueryCategoryLoc := QueryLoc.GetValue('$Category');
          IF QueryCategoryLoc = 'PSA/Verkauf/Vertrag' THEN BEGIN
            ParameterLoc2 := QueryLoc.GetIndexValues;
            //start kvs004.kha
            //ParameterBuilderLoc.Clear;
            ParameterBuilderLoc := ParameterBuilderLoc.ParameterBuilder;
            ParameterBuilderNewLoc := ParameterBuilderNewLoc.ParameterBuilder;
            //stop kvs004.kha
            countMaxLoc := ParameterBuilderLoc.ParseParameterString(ParameterLoc2);
            //Read field list from parameterstring 'ParameterLoc2'
            kLoc := 0;
            AnzPlanLfdNrFouncLoc := FALSE;
            FOREACH ECMField IN ParameterBuilderLoc.Fields DO BEGIN
              IF ECMField.Name <> 'AnzahlPlanLfdNr' THEN BEGIN
                MyFieldValueLoc := ECMField.Value;
                MyFieldNameLoc := FORMAT(ECMField.Name);
                MyFieldTypeLoc := FORMAT(ECMField.DataType);
                //start kvs004.kha
                IF (MyFieldNameLoc <> MyFieldNamePrevLoc) OR (FORMAT(MyFieldValueLoc) <> FORMAT(MyFieldValuePrevLoc)) THEN BEGIN
                  SequenceNoLoc := 10000 + kLoc;
                  ParameterBuilderNewLoc.AddField(MyFieldNameLoc,MyFieldValueLoc,TRUE,TRUE,SequenceNoLoc,FALSE,MyFieldTypeLoc);
                  kLoc += 1;
                END;
                //stop kvs004.kha
              END;
            END;
            // Add current EntryNos from array EntyNoArrayLoc
            FOR jLoc := 1 TO iLoc DO BEGIN
              SequenceNoLoc := 10000 + kLoc;
              ParameterBuilderNewLoc.AddField('AnzahlPlanLfdNr',EntyNoArrayLoc[jLoc],TRUE,TRUE,SequenceNoLoc,FALSE,'String');
              kLoc += 1;
            END;
            //Get the new parameter string from the paramBuilder
            ParameterNewLoc := ParameterBuilderNewLoc.GetParameterString;
            //Set the expanded field list and update the document
            IF QueryLoc.SetIndexValues(ParameterNewLoc) THEN BEGIN
              UpdateOkLoc := QueryLoc.Update;
              IF NOT UpdateOkLoc THEN BEGIN
                ERROR(ERROR002);
                EXIT(FALSE);
              END;
            END;
          END;
        UNTIL QueryLoc.Next = FALSE;

      END;
      // Stop KVS001.mfe
    END;
    */
}
