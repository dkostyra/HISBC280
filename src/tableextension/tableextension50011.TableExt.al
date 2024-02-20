tableextension 50011 HIStableextension50011 extends "Sales Header"
{
    // #1..257
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ECMModule
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-20  stw     1594         Implemented ECM Back Again
    //                                      (Field Unp. Document to Archive ECM, Key)
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-04  stw     153          Extend TableRelation "Job" with Status Lost
    //                         195          New Field 90000 "Job No. Filter" Code20
    // 002 2023-04-27  sk      HOER46-76    RecalculateSalesLines: SetCheckAdvOnRecreateSalesLines, GetCheckAdvOnRecreateSalesLines for Adv.Cr.Memo
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS146  2020-11-03  DAKO    HIS146       Transfer Customer Reference when recreating SalesLine
    // 002 HIS182  2021-01-19  DAKO    200043817    New Field HISFinishEntry
    // 006 HIS445  2022-06-02  DAKO    HIS445       Keep Entry No. Planning ENtry Info's on RecreateSalesLine
    // 007 HIS468  2022-09-08  DAKO    HIS468       New Field "Company Contact No.".
    // 008 HIS     2023-07-25  DAKO                 HIS468 moved to CU "Ext. Sales Header"
    // 009 HIS     2023-07-25  DAKO                 HIS146 and HIS445 moved to CU "Ext. Sales Header"
    // 010 HIS     2023-11-07  DAKO                 New Field "Company Location Code"
    fields
    {
        modify("KVSPSAEfficiency Period")
        {
            Caption = 'Efficiency Period';
        }
        modify("KVSPSAJob No.")
        {
            //      Status = FILTER(<> Completed & <> Lost));
            Description = 'KVS: Do Not Allow Status Lost';
            // ToDo : Job Status Filter
            TableRelation = Job."No."; // WHERE(Blocked = FILTER(" " | Times),
        }
        field(50000; "HISFinish Entry"; Boolean)
        {
            Caption = 'Finish Entry';
            DataClassification = CustomerContent;
            Description = 'HIS182.DAKO';
        }
        field(50010; "HISCompany Contact No."; Code[20])
        {
            Caption = 'Company Contact No.';
            DataClassification = CustomerContent;
        }
        field(50011; "HISCompany Location Code"; Code[20])
        {
            Caption = 'Company Location Code';
            DataClassification = CustomerContent;
            Description = 'HIS.DAKO';
            TableRelation = "HISCompany Location".Code;
        }
        field(90000; "HISJob No. Filter"; Code[20])
        {
            CalcFormula = lookup("Sales Header"."KVSPSAJob No." where("KVSPSAJob No." = field("KVSPSAJob No.")));
            Caption = 'Job No. Filter';
            Editable = false;
            FieldClass = FlowField;
        }
        field(95000; "HISUnpDocument to archive ECM"; Boolean)
        {
            Caption = 'Unp. Document to archive in ECM';
            DataClassification = CustomerContent;
            Description = 'KVS For ECM - only for Printed Quote/Orders';
        }
    }
    // keys
    // {
    //     key(Key1; "Unp. Document to archive ECM")
    //     {
    //     }
    // }

    //Unsupported feature: Variable Insertion (Variable: _KVSLoc_) (VariableCollection) on "RecreateSalesLines(PROCEDURE 4)".

    //Unsupported feature: Variable Insertion (Variable: SingleInstanceMgt) (VariableCollection) on "RecreateSalesLines(PROCEDURE 4)".

    //Unsupported feature: Code Modification on "RecreateSalesLines(PROCEDURE 4)".

    //procedure RecreateSalesLines();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    if not SalesLinesExist then
      exit;

    #4..18
        Confirmed := Confirm(ConfirmText,false,ChangedFieldName);
      end;

    if Confirmed then begin
      SalesLine.LockTable;
      ItemChargeAssgntSales.LockTable;
    #25..152
      Error(StrSubstNo(RecreateSalesLinesCancelErr,ChangedFieldName));

    SalesLine.BlockDynamicTracking(false);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..21
    // Start kvs002.sk
    SingleInstanceMgt.SetCheckAdvOnRecreateSalesLines(true);
    // Stop kvs002.sk
    #22..155

    // Start kvs002.sk
    SingleInstanceMgt.SetCheckAdvOnRecreateSalesLines(false);
    // Stop kvs002.sk
    */
    //end;

    //Unsupported feature: Code Modification on "UpdateSellToCust(PROCEDURE 25)".

    //procedure UpdateSellToCust();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    if not Cont.Get(ContactNo) then begin
      "Sell-to Contact" := '';
      exit;
    end;
    "Sell-to Contact No." := Cont."No.";

    if Cont.Type = Cont.Type::Person then
      ContactBusinessRelationFound := ContBusinessRelation.FindByContact(ContBusinessRelation."Link to Table"::Customer,Cont."No.");
    if not ContactBusinessRelationFound then
    #10..85
      Validate("Bill-to Contact No.","Sell-to Contact No.");

    OnAfterUpdateSellToCust(Rec,Cont);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..5
    #7..88
    */
    //end;

    //Unsupported feature: Code Modification on "CreateSalesLine(PROCEDURE 78)".

    //procedure CreateSalesLine();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    OnBeforeCreateSalesLine(TempSalesLine,IsHandled);
    if IsHandled then
      exit;
    #4..29
        SalesLine."Purchase Order No." := TempSalesLine."Purchase Order No.";
        SalesLine."Purch. Order Line No." := TempSalesLine."Purch. Order Line No.";
        SalesLine."Drop Shipment" := SalesLine."Purch. Order Line No." <> 0;
        // Start psa27.mr
        if TempSalesLine."Job No." <> '' then begin
          SalesLine.Validate("Job No.", TempSalesLine."Job No.");
    #36..61
    OnBeforeSalesLineInsert(SalesLine,TempSalesLine);
    SalesLine.Insert;
    OnAfterCreateSalesLine(SalesLine,TempSalesLine);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..32

    #33..64
    */
    //end;
}
