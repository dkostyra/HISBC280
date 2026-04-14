// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-03-25  AnMa    200152384   neues Feld: Vorgabewert für Feld "Verwendung der Lagerortadresse" für "Einkaufsbelege erstellen" aus Projekt

tableextension 50055 "HISJobs Setup" extends "Jobs Setup"
{
    fields
    {
        field(50000; "HISItem No. for Job Shipment"; Code[20])
        {
            Caption = 'Item No. for Job Shipment';
            DataClassification = CustomerContent;
            TableRelation = Item;
        }
        field(50001; "HISConfRelease Close Job Card"; Boolean)
        {
            Caption = 'Confirm Release On Close Job Card';
            DataClassification = CustomerContent;
        }
        field(50002; "HISAllowNegValues in Forecast"; Boolean)
        {
            Caption = 'Allow Negative Values in Forecast';
            DataClassification = CustomerContent;
        }
        field(50003; "HISAbsenceReplfrom last abs."; Boolean)
        {
            Caption = 'Absence replacement from last absence';
            DataClassification = CustomerContent;
            Description = 'KVS014.LUDU';
        }
        field(50010; "HISOverhead Surcharge %"; Decimal)
        {
            Caption = 'Overhead Surcharge %';
            DataClassification = CustomerContent;
        }
        field(50020; "HISUpdUnitCost for Job Shipmt."; Boolean)
        {
            Caption = 'Upd. Unit Cost for Job Shipmt.';
            DataClassification = CustomerContent;
            Description = 'HIS069';
        }
        field(50060; "HISAdv. Payment Term from Job"; Boolean)
        {
            Caption = 'Adv. Payment Term from Job';
            DataClassification = CustomerContent;
            Description = 'HIS';
        }
        field(50070; "HISNo Quote Check Job finish"; Boolean)
        {
            Caption = 'No Quote Check Job finish';
            DataClassification = CustomerContent;
            Description = 'HIS';
        }
        field(50080; HISAdvProdPostingGroupFilter; Text[100])
        {
            Caption = 'Adv. Prod.Posting Group Filter';
            DataClassification = CustomerContent;
        }
        field(50090; HISZDEPreAssignment; Boolean)
        {
            Caption = 'ZDE Line Pre-Assignment';
            DataClassification = CustomerContent;
            Description = 'HIS';
            ToolTip = 'Transfers data from the previous row on New Record';
        }

        field(50100; "HISDefault Vendor Job Budget"; Code[20])
        {
            Caption = 'Default Vendor Job Budget';
            DataClassification = CustomerContent;
            Description = 'HIS336';
            TableRelation = Vendor;
        }
        field(50101; "HISDefault Ship-to Job Address"; Boolean)
        {
            Caption = 'Default Ship-to Job Address';
            DataClassification = CustomerContent;
            Description = 'HIS336';
        }

        // Start HIS Ticket#200152384  
        field(50102; "HISUse Ship-to Location Addr."; Boolean)
        {
            Caption = 'Use Ship-to Location Address (Purchase)', comment = 'Verwendung der Lagerortadresse (Einkauf)';
            DataClassification = CustomerContent;
        }
        // Stop HIS Ticket#200152384
        field(50110; "HISNoSerJob Shipment from SO"; Code[20])
        {
            Caption = 'No. Series for Job Shmpt. from Order';
            DataClassification = CustomerContent;
            Description = 'HIS376';
            TableRelation = "No. Series";
        }
        field(50111; "HISFixed Budget on new PSP"; Boolean)
        {
            Caption = 'Fixed Budget on New PSP';
            DataClassification = CustomerContent;
            Description = 'HIS378';
        }
        field(50112; "HISUse HLG Job Fields"; Boolean)
        {
            Caption = 'Use HLG Job Fields';
            DataClassification = CustomerContent;
            Description = 'HIS391';
        }
        field(50120; HISCalculateBreakTimeZDEHeader; Boolean)
        {
            Caption = 'Calculate Break Time in ZDE Header';
            DataClassification = CustomerContent;
        }
        field(50130; HISStepPSPTemplate; Code[20])
        {
            Caption = 'Step PSP Template';
            DataClassification = CustomerContent;
            TableRelation = "KVSPSAJob Template".Code;
        }
        field(50140; HISUseJobSalespersonSales; Boolean)
        {
            Caption = 'Use Job Salesperson for Sales Documents';
            DataClassification = CustomerContent;

        }
        field(50500; "HISIgnoreNoSeries Job Template"; Boolean)
        {
            Caption = 'Ignore No. Series Job Template';
            DataClassification = CustomerContent;
        }
        field(50501; "HISBudget Block in Order"; Boolean)
        {
            Caption = 'Budget Block in Order';
            DataClassification = CustomerContent;
        }
        field(50550; "HIS Plan Value Version"; enum KVSPSAPSPVersionSelectionType)
        {
            Caption = 'Plan Value Version';
            DataClassification = CustomerContent;
        }
        field(50551; "HIS Forecast Value Version"; enum KVSPSAPSPVersionSelectionType)
        {
            Caption = 'Forecast Value Version';
            DataClassification = CustomerContent;
        }
        field(50600; "HISDefJobValue Forecast Filter"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            Caption = 'Default Job Order Value Forecast Filter';
            DataClassification = CustomerContent;
            Description = 'KVS006';
            MinValue = 0;
        }
        field(50700; "HISSales Proforma Inv. Caption"; Text[50])
        {
            Caption = 'Sales Proforma Invoice Caption', Comment = 'Bezeichnung Proformarechnung';
            DataClassification = CustomerContent;
        }
        field(50800; HISMaintenanceJobTemplate; Code[20])
        {
            Caption = 'Handyman Job Template (Maintenance)';
            DataClassification = CustomerContent;
            TableRelation = "KVSPSAJob Template";
        }
        field(50801; HISInspectionJobTemplate; Code[20])
        {
            Caption = 'Handyman Job Template (Inspection)';
            DataClassification = CustomerContent;
            TableRelation = "KVSPSAJob Template";
        }
        field(50802; HISRepairJobTemplate; Code[20])
        {
            Caption = 'Handyman Job Template (Repair)';
            DataClassification = CustomerContent;
            TableRelation = "KVSPSAJob Template";
        }
        field(50900; "HISProject Forecast active"; Boolean)
        {
            Caption = 'Project Forecast active';
            DataClassification = CustomerContent;
        }

    }
    internal procedure GetRecordOnce()
    begin
        if RecordHasBeenRead then
            exit;

        Get();
        RecordHasBeenRead := true;
    end;

    var
        RecordHasBeenRead: Boolean;
}
