tableextension 50397 HIStableextension50397 extends "CDC Template"
{
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 001 2022-02-14  psc  HOER46-5     Fields added: 50000 - 50002
    // 002 2022-05-23  psc  HOER46-5     Field added: 50003 "Transfer Prices to Order Lines"
    // 003 2023-04-21  psc  HOER46-80    Field added: 50004 "Transfer Qty. from Order Conf."
    // 004 2023-10-06  stw  HOER99-1763  New Fields for Advance Integration ("Update Adv. Plan on Register", "Allow Create Adv. Entry")
    fields
    {
        //Unsupported feature: Code Modification on ""Purch. Inv. Reg. Step 2"(Field 105).OnValidate".

        //trigger  Inv()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if ("Purch. Inv. Reg. Step 2" in ["Purch. Inv. Reg. Step 2"::Release,"Purch. Inv. Reg. Step 2"::Post]) then
          if not "Purch. Auto App. within Var." then
            Validate("Purch. Auto App. within Var.",true);

        if "Purch. Inv. Reg. Step 2" = "Purch. Inv. Reg. Step 2"::"Submit for Approval" then
          CDCModuleLicense.IsApprovalActivated(true);

        ModifyAllTemplatesOptions("Purch. Inv. Reg. Step 2",FieldNo("Purch. Inv. Reg. Step 2"));
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if "Purch. Inv. Reg. Step 2" in ["Purch. Inv. Reg. Step 2"::Release,"Purch. Inv. Reg. Step 2"::Post] then
        #2..8
        */
        //end;

        //Unsupported feature: Code Modification on ""Purch. Cr.Memo Reg. Step 2"(Field 113).OnValidate".

        //trigger  Cr()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if ("Purch. Cr.Memo Reg. Step 2" in ["Purch. Cr.Memo Reg. Step 2"::Release,"Purch. Cr.Memo Reg. Step 2"::Post]) then
          if not "Purch. Auto App. within Var." then
            Validate("Purch. Auto App. within Var.",true);

        if "Purch. Cr.Memo Reg. Step 2" = "Purch. Cr.Memo Reg. Step 2"::"Submit for Approval" then
          CDCModuleLicense.IsApprovalActivated(true);

        ModifyAllTemplatesOptions("Purch. Cr.Memo Reg. Step 2",FieldNo("Purch. Cr.Memo Reg. Step 2"));
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if "Purch. Cr.Memo Reg. Step 2" in ["Purch. Cr.Memo Reg. Step 2"::Release,"Purch. Cr.Memo Reg. Step 2"::Post] then
        #2..8
        */
        //end;

        //Unsupported feature: Code Modification on ""Purch. Auto App. within Var."(Field 118).OnValidate".

        //trigger  Auto App()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if not "Purch. Auto App. within Var." then begin
          if ("Purch. Inv. Reg. Step 2" in ["Purch. Inv. Reg. Step 2"::Release,"Purch. Inv. Reg. Step 2"::Post]) then
            Error(PurchAutoAppErr,FieldCaption("Purch. Auto App. within Var."),not "Purch. Auto App. within Var.",
              FieldCaption("Purch. Inv. Reg. Step 2"),"Purch. Inv. Reg. Step 2",TableCaption,"No.");

          if ("Purch. Cr.Memo Reg. Step 2" in ["Purch. Cr.Memo Reg. Step 2"::Release,"Purch. Cr.Memo Reg. Step 2"::Post]) then
            Error(PurchAutoAppErr,FieldCaption("Purch. Auto App. within Var."),not "Purch. Auto App. within Var.",
              FieldCaption("Purch. Cr.Memo Reg. Step 2"),"Purch. Cr.Memo Reg. Step 2",TableCaption,"No.");
        end;

        ModifyAllTemplates(Format("Purch. Auto App. within Var.",0,9),FieldNo("Purch. Auto App. within Var."));
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if not "Purch. Auto App. within Var." then begin
          if "Purch. Inv. Reg. Step 2" in ["Purch. Inv. Reg. Step 2"::Release,"Purch. Inv. Reg. Step 2"::Post] then
        #3..5
          if "Purch. Cr.Memo Reg. Step 2" in ["Purch. Cr.Memo Reg. Step 2"::Release,"Purch. Cr.Memo Reg. Step 2"::Post] then
        #7..11
        */
        //end;
        field(50000; "HISArch. Order on Register"; Boolean)
        {
            Caption = 'Archive Order on Register';
            DataClassification = CustomerContent;
            Description = 'KVS001.psc';

            trigger OnValidate()
            begin
                // Start KVS001.psc
                ModifyAllTemplates(Format("HISArch. Order on Register", 0, 9), FieldNo("HISArch. Order on Register"));
                // Stop KVS001.psc
            end;
        }
        field(50001; HISHintForUnmatchedOrderLines; Option)
        {
            Caption = 'Hint for Order lines without matched OC Line';
            DataClassification = CustomerContent;
            Description = 'KVS001.psc';
            OptionCaption = 'Warning,Error,No Hint';
            OptionMembers = Warning,Error,"No Hint";

            trigger OnValidate()
            begin
                // Start KVS001.psc
                ModifyAllTemplatesOptions(HISHintForUnmatchedOrderLines, FieldNo(HISHintForUnmatchedOrderLines));
                // Stop KVS001.psc
            end;
        }
        field(50002; "HISUpdate Order Lines on Reg."; Boolean)
        {
            Caption = 'Update Order Lines on Reg.';
            DataClassification = CustomerContent;
            Description = 'KVS001.psc';

            trigger OnValidate()
            begin
                // Start KVS001.psc
                ModifyAllTemplates(Format("HISUpdate Order Lines on Reg.", 0, 9), FieldNo("HISUpdate Order Lines on Reg."));
                // Stop KVS001.psc
            end;
        }
        field(50003; HISTransferPricestoOrderLines; Boolean)
        {
            Caption = 'Transfer Prices to Order Lines';
            DataClassification = CustomerContent;
            Description = 'KVS002.psc';
            InitValue = true;

            trigger OnValidate()
            begin
                // Start KVS001.psc
                ModifyAllTemplates(Format(HISTransferPricestoOrderLines, 0, 9), FieldNo(HISTransferPricestoOrderLines));
                // Stop KVS001.psc
            end;
        }
        field(50004; HISTransferQtyfromOrderConf; Boolean)
        {
            Caption = 'Transfer Qty. from Order Conf.';
            DataClassification = CustomerContent;
            Description = 'KVS003.psc';
        }
        // ToDo : Advance Plan Fields
        // field(75770; "HISUpdate Adv. Plan on Register"; Boolean)
        // {
        //     Caption = 'Update Adv. Plan on Register';
        //     DataClassification = CustomerContent;
        //     Description = 'KVS004.stw';

        //     trigger OnValidate()
        //     begin
        //         // START KVS004.stw
        //         ModifyAllTemplates(Format("HISUpdate Adv. Plan on Register"), FieldNo("HISUpdate Adv. Plan on Register"));
        //         // STOP KVS004.stw
        //     end;
        // }
        // field(75771; "HISAllow Create Adv. Entry"; Boolean)
        // {
        //     Caption = 'Allow create new Adv. Plan Entries';
        //     DataClassification = CustomerContent;
        //     Description = 'KVS004.stw';

        //     trigger OnValidate()
        //     begin
        //         // START KVS004.stw
        //         ModifyAllTemplates(Format("HISAllow Create Adv. Entry"), FieldNo("HISAllow Create Adv. Entry"));
        //         // STOP KVS004.stw
        //     end;
        // }
    }

    //Unsupported feature: Code Modification on "CreateNew(PROCEDURE 1000000008)".

    //procedure CreateNew();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    DocCat.Get(DocCatCode);
    if DocCat."Source Table No." <> 0 then
      if (NewRecIDTreeID = 0) then
        Error(Text007);

    Template.SetCurrentKey("Category Code","Source Record ID Tree ID");
    #7..101

    Template2.Modify(true);
    exit(Template2."No.");
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    DocCat.Get(DocCatCode);
    if DocCat."Source Table No." <> 0 then
      if NewRecIDTreeID = 0 then
    #4..104
    */
    //end;

    //Unsupported feature: Code Modification on "MakeUniqueNames(PROCEDURE 161024015)".

    //procedure MakeUniqueNames();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    if Template.FindSet then
      repeat
        Desc := CaptureMgt.ReplaceIllegalFilterCharacters(Template.Description,false,MaxStrLen(Template.Description));
        Desc := CaptureMgt.Replace(Desc,',','',false);
        TempTemplate.SetRange(Description,Desc);
        while TempTemplate.FindFirst do begin
          i := i + 1;
          Desc := CaptureMgt.ReplaceIllegalFilterCharacters(
            Template.Description,false,
            MaxStrLen(Template.Description) - 3 - StrLen(Format(i))) + ' (' + Format(i) + ')';
          TempTemplate.SetRange(Description,Desc);
        end;

    #14..16
      until Template.Next = 0;

    TempTemplate.SetRange(Description);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..7
          Desc :=
             CaptureMgt.ReplaceIllegalFilterCharacters(
               Template.Description,false,
               MaxStrLen(Template.Description) - 3 - StrLen(Format(i))) + ' (' + Format(i) + ')';
    #11..19
    */
    //end;

    //Unsupported feature: Code Modification on "Clone(PROCEDURE 1000000000)".

    //procedure Clone();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    if FromTemplate."Data Type" = FromTemplate."Data Type"::XML then
      if ToTemplateType = ToTemplateType::Master then
        FromTemplate.CalcFields("XML Stylesheet File");
    #4..6
    ToTemplate."No." := ToTemplNo;
    ToTemplate.Validate(Type,ToTemplateType);
    if (FromTemplate."Category Code" = ToDocCatCode) and
      (FromTemplate.Type = FromTemplate.Type::Master) and
      (ToTemplateType = ToTemplateType::" ")
    then
      ToTemplate."Master Template No." := FromTemplate."No.";
    ToTemplate.Insert(true);
    #15..47
      until FromDataTransl.Next = 0;

    exit(ToTemplate."No.");
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..9
        (FromTemplate.Type = FromTemplate.Type::Master) and
        (ToTemplateType = ToTemplateType::" ")
    #12..50
    */
    //end;

    //Unsupported feature: Code Modification on "ManuallyAddTemplField(PROCEDURE 161024013)".

    //procedure ManuallyAddTemplField();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    if Document.Get(DocumentNo) then begin
      FoundDiscounts := CreateMissingDiscChargeField(Document,TempField,true);
      FoundCharges := CreateMissingDiscChargeField(Document,TempField,false);
    #4..60
                LastType := Format(Field.Type);
              end;
              TempField.TransferFields(Field);
              TempField."Field Name" := '     '  + Field."Field Name";
              TempField.Insert;
            end;
          until Field.Next = 0;
    #68..93
        exit(true);
      end;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..63
              TempField."Field Name" := '     ' + Field."Field Name";
    #65..96
    */
    //end;

    //Unsupported feature: Code Modification on "CreateMissingDiscChargeField(PROCEDURE 6086200)".

    //procedure CreateMissingDiscChargeField();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    if Document."No." = '' then
      exit;
    if not Document.BuildXmlBuffer(XmlBuffer) then
    #4..67
            NewFieldXmlPath := XmlLibrary.GetXmlPathToLastElement(XmlPath);

          if (ReasonCode <> '') and (ReasonText <> '') then
            TempCreatedLogicalExpr := StrSubstNo('(%1=''%2'' and %3=''%4'')',ReasonCodeNodeName,ReasonCode,
              ReasonTextNodeName,ReasonText);

          if (ReasonCode <> '') then
            TempCreatedLogicalExpr := StrSubstNo('%1=''%2''',ReasonCodeNodeName,ReasonCode)
          else
            if (ReasonText <> '') then
              TempCreatedLogicalExpr := StrSubstNo('%1=''%2''',ReasonTextNodeName,ReasonText);

          Field.Reset;
    #81..152
      end;
    end;
    TempField.Reset;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..70
            TempCreatedLogicalExpr :=
               StrSubstNo('(%1=''%2'' and %3=''%4'')',ReasonCodeNodeName,ReasonCode,
                 ReasonTextNodeName,ReasonText);

          if ReasonCode <> '' then
            TempCreatedLogicalExpr := StrSubstNo('%1=''%2''',ReasonCodeNodeName,ReasonCode)
          else
            if ReasonText <> '' then
    #78..155
    */
    //end;

    //Unsupported feature: Code Modification on "CreateHiddenLineTempFields(PROCEDURE 6085618)".

    //procedure CreateHiddenLineTempFields();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    if Document."File Type" = Document."File Type"::XML then begin
      Field.SetCurrentKey("Template No.",Type,"Sort Order");
      Field.SetRange("Template No.",Document."Template No.");
    #4..19
            TempField.TransferFields(Field);
            TempField."Sort Order" := 999;
            TempField."Template No." := 'ZZZHIDENFIELDS';
            TempField."Field Name" := '     '  + Field."Field Name";
            TempField.Insert;
          end;
        until Field.Next = 0;
      end;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..22
            TempField."Field Name" := '     ' + Field."Field Name";
    #24..28
    */
    //end;

    //Unsupported feature: Code Modification on "ManuallyRemoveTemplField(PROCEDURE 1160040002)".

    //procedure ManuallyRemoveTemplField();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    Field.SetCurrentKey("Template No.",Type,"Sort Order");
    Field.SetRange("Template No.","No.");
    if "Recognize Lines" = "Recognize Lines"::No then
    #4..20
          LastType := Format(Field.Type);
        end;
        TempField.TransferFields(Field);
        TempField."Field Name" := '     '  + Field."Field Name";
        TempField.Insert;
      until Field.Next = 0;
    end;
    #28..40
        exit(true);
      end;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..23
        TempField."Field Name" := '     ' + Field."Field Name";
    #25..43
    */
    //end;

    //Unsupported feature: Code Modification on "ModifyAllTemplates(PROCEDURE 1)".

    //procedure ModifyAllTemplates();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    if not GuiAllowed then
      exit;

    #4..13
    if not ToRecRef.FINDSET(TRUE) then
      exit;

    if not Confirm(StrSubstNo(UpdateTemplateQst,RecIDMgt.GetFieldCaption(DATABASE::"CDC Template",FieldNumber),FieldCaption(
      "Master Template No."),"No.","Category Code"))
    then
      exit;

    #22..29
      if Format(ToFieldRef.Value) <> FieldValue then begin
        i += 1;
        Window.Update(1,StrSubstNo(Text011,i,Total));
        Window.Update(2, (i / Total * 10000) div 1);

        COConfigMgt.AddFieldValue(ToFieldRef,Field,FieldValue,true);
        ToRecRef.Modify;
      end;
    until ToRecRef.Next = 0;

    Window.Close;
    MessageHandler.ShowMessageNotification(StrSubstNo(Text012,i),false);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..16
    if not Confirm(
       StrSubstNo(
       UpdateTemplateQst,RecIDMgt.GetFieldCaption(DATABASE::"CDC Template",FieldNumber),FieldCaption(
        "Master Template No."),"No.","Category Code"))
    #19..32
        Window.Update(2,(i / Total * 10000) div 1);
    #34..41
    */
    //end;

    //Unsupported feature: Code Modification on "DrillDownSearchTexts(PROCEDURE 1160040003)".

    //procedure DrillDownSearchTexts();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    if "Search Text" <> '' then begin
      TempTemplateSearchText."Template No." := "No.";
      TempTemplateSearchText."Entry No." := 0;
    #4..47
            TemplateSearchText."Template No." := "No.";
            TemplateSearchText."Entry No." := EntryNo;
            TemplateSearchText.Insert;
          until TempTemplateSearchText.Next = 0
        end;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..50
          until TempTemplateSearchText.Next = 0;
        end;
    end;
    */
    //end;

    //Unsupported feature: Code Modification on "ImportStylesheet(PROCEDURE 6085579)".

    //procedure ImportStylesheet();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    CalcFields("XML Stylesheet File"); //For versions older than 6.00.00
    if "XML Stylesheet File".HasValue then
      if not Confirm(OverwriteStylesheetQst) then
    #4..11
    if "XML Stylesheet File Extension" = 'zip' then begin
      ZipMgt.SelectFileFromZipFile(TempFile,"XML Stylesheet Main Filename","XML Stylesheet Main Filename C");

      if ("XML Stylesheet Main Filename" = '') or ( "XML Stylesheet Main Filename C" = '') then
        Error('');
    end else begin
      "XML Stylesheet Main Filename" := TempFile.Name;
    #19..21
    SetStylesheetFile(TempFile);

    RefreshDocumentsHtml;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..14
      if ("XML Stylesheet Main Filename" = '') or ("XML Stylesheet Main Filename C" = '') then
    #16..24
    */
    //end;
}
