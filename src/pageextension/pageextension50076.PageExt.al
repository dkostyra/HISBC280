pageextension 50076 HISpageextension50076 extends "Report Selection - Sales"
{
    // #1..45
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-06  stw     270          Insert new Usage for Sales Proforma Credit Memo
    layout
    {
        modify(ReportUsage)
        {
            OptionCaption = 'Quote,Blanket Order,Order,Invoice,Work Order,Return Order,Credit Memo,Shipment,Return Receipt,Sales Document - Test,Prepayment Document - Test,Archived Quote,Archived Order,Archived Return Order,Pick Instruction,Customer Statement,Draft Invoice,Pro Forma Invoice,Archived Blanket Order,,,,,,,,,Contract Confirm.,Advance Invoice,Advance Credit Memo,Advance Closing Credit Memo,,,Pro Forma Credit Memo';
        }
    }


    //Unsupported feature: Property Modification (OptionString) on "ReportUsage2(Variable 1000)".

    //var
    //>>>> ORIGINAL VALUE:
    //ReportUsage2 : Quote,"Blanket Order",Order,Invoice,"Work Order","Return Order","Credit Memo",Shipment,"Return Receipt","Sales Document - Test","Prepayment Document - Test","Archived Quote","Archived Order","Archived Return Order","Pick Instruction","Customer Statement","Draft Invoice","Pro Forma Invoice","Archived Blanket Order",,,,,,,,,"Contract Confirm.","Advance Invoice","Advance Credit Memo","Advance Closing Credit Memo";
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //ReportUsage2 : Quote,"Blanket Order",Order,Invoice,"Work Order","Return Order","Credit Memo",Shipment,"Return Receipt","Sales Document - Test","Prepayment Document - Test","Archived Quote","Archived Order","Archived Return Order","Pick Instruction","Customer Statement","Draft Invoice","Pro Forma Invoice","Archived Blanket Order",,,,,,,,,"Contract Confirm.","Advance Invoice","Advance Credit Memo","Advance Closing Credit Memo",,,"Pro Forma Credit Memo";
    //Variable type has not been exported.


    //Unsupported feature: Code Modification on "SetUsageFilter(PROCEDURE 1)".

    //procedure SetUsageFilter();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    if ModifyRec then
      if Modify then;
    FilterGroup(2);
    #4..52
      ReportUsage2::"Advance Closing Credit Memo":
      SetRange(Usage,Usage::"S.Adv.Cl.Cr.M");
      // Stop AZ01.mr
    end;
    FilterGroup(0);
    CurrPage.Update;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..55

      // START KVS001.stw
      ReportUsage2::"Pro Forma Credit Memo":
        SetRange(Usage,Usage::"S.Prof.Cr.M");
      // STOP KVS001.stw
    #56..58
    */
    //end;


    //Unsupported feature: Code Modification on "InitUsageFilter(PROCEDURE 2)".

    //procedure InitUsageFilter();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    if GetFilter(Usage) <> '' then begin
      if Evaluate(DummyReportSelections.Usage,GetFilter(Usage)) then
        case DummyReportSelections.Usage of
    #4..38
            ReportUsage2 := ReportUsage2::"Pro Forma Invoice";
          Usage::"S.Arch.Blanket":
            ReportUsage2 := ReportUsage2::"Archived Blanket Order";
        end;
      SetRange(Usage);
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..41
          // START KVS001.stw
          Usage::"S.Prof.Cr.M":
             ReportUsage2 := ReportUsage2::"Pro Forma Credit Memo";
          // STOP KVS001.stw
    #42..44
    */
    //end;
}

