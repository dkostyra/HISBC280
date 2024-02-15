// ToDo : Missing Page "CRK Documents"
// pageextension 50330 HISpageextension50330 extends "CRK Documents"
// {

//     //Unsupported feature: Property Modification (Name) on ""CRK Documents"(Page 5050370)".

//     Caption = 'TE-Hotel and Meals Factbix';

//     //Unsupported feature: Property Modification (SourceTable) on ""CRK Documents"(Page 5050370)".


//     //Unsupported feature: Property Modification (PageType) on ""CRK Documents"(Page 5050370)".

//     Editable = false;

//     //Unsupported feature: Property Insertion (RefreshOnActivate) on ""CRK Documents"(Page 5050370)".

//     layout
//     {
//         modify(Group)
//         {

//             //Unsupported feature: Property Modification (Level) on "Group(Control 1113400001)".


//             //Unsupported feature: Property Modification (ControlType) on "Group(Control 1113400001)".


//             //Unsupported feature: Property Modification (Name) on "Group(Control 1113400001)".

//             ApplicationArea = All;

//             //Unsupported feature: Property Insertion (SourceExpr) on "Group(Control 1113400001)".

//             CaptionClass = GetFieldCaptionOtherCosts(3);
//             Visible = OtherCost3Visible;

//             //Unsupported feature: Property Insertion (ImplicitType) on "Group(Control 1113400001)".

//         }
//         modify("Entry No.")
//         {

//             //Unsupported feature: Property Modification (Name) on ""Entry No."(Control 1113400002)".


//             //Unsupported feature: Property Modification (SourceExpr) on ""Entry No."(Control 1113400002)".


//             //Unsupported feature: Property Modification (ImplicitType) on ""Entry No."(Control 1113400002)".

//             CaptionClass = GetFieldCaptionOtherCosts(2);
//             Visible = OtherCost2Visible;
//         }
//         modify("Account No.")
//         {

//             //Unsupported feature: Property Modification (Name) on ""Account No."(Control 1113400003)".


//             //Unsupported feature: Property Modification (SourceExpr) on ""Account No."(Control 1113400003)".


//             //Unsupported feature: Property Modification (ImplicitType) on ""Account No."(Control 1113400003)".

//             CaptionClass = GetFieldCaptionOtherCosts(1);
//             Visible = OtherCost1Visible;
//         }
//         modify("Part Account No.")
//         {

//             //Unsupported feature: Property Modification (Name) on ""Part Account No."(Control 1113400004)".


//             //Unsupported feature: Property Modification (SourceExpr) on ""Part Account No."(Control 1113400004)".


//             //Unsupported feature: Property Modification (ImplicitType) on ""Part Account No."(Control 1113400004)".

//             CaptionClass = GetFieldCaptionOtherCosts(4);
//         }
//         modify("Line No.")
//         {

//             //Unsupported feature: Property Modification (Name) on ""Line No."(Control 1113400005)".


//             //Unsupported feature: Property Modification (SourceExpr) on ""Line No."(Control 1113400005)".


//             //Unsupported feature: Property Modification (ImplicitType) on ""Line No."(Control 1113400005)".

//             Caption = 'Boarding';
//         }
//         modify("Sub. No.")
//         {

//             //Unsupported feature: Property Modification (Name) on ""Sub. No."(Control 1113400006)".


//             //Unsupported feature: Property Modification (SourceExpr) on ""Sub. No."(Control 1113400006)".

//             Caption = 'Boarding VAT %';

//             //Unsupported feature: Property Insertion (DecimalPlaces) on ""Sub. No."(Control 1113400006)".

//             Visible = false;
//         }
//         modify(Document)
//         {

//             //Unsupported feature: Property Modification (Name) on "Document(Control 1113400007)".


//             //Unsupported feature: Property Modification (SourceExpr) on "Document(Control 1113400007)".

//             Caption = 'Boarding VAT Amount (LCY)';

//             //Unsupported feature: Property Insertion (DecimalPlaces) on "Document(Control 1113400007)".

//             CaptionClass = BoardingTxt + GetVATBracketCaptionClass(1) + VATAmountTxt;
//             Style = Strong;
//             StyleExpr = TRUE;
//         }
//         modify("Document Extension")
//         {

//             //Unsupported feature: Property Modification (Name) on ""Document Extension"(Control 1113400008)".


//             //Unsupported feature: Property Modification (SourceExpr) on ""Document Extension"(Control 1113400008)".


//             //Unsupported feature: Property Insertion (DecimalPlaces) on ""Document Extension"(Control 1113400008)".

//             CaptionClass = GetFieldCaptionOtherCosts(4) + GetVATBracketCaptionClass(2) + VATAmountTxt;
//             Style = Strong;
//             StyleExpr = TRUE;
//         }
//         modify("Document Filename")
//         {

//             //Unsupported feature: Property Modification (Name) on ""Document Filename"(Control 1113400009)".


//             //Unsupported feature: Property Modification (SourceExpr) on ""Document Filename"(Control 1113400009)".


//             //Unsupported feature: Property Insertion (DecimalPlaces) on ""Document Filename"(Control 1113400009)".

//             CaptionClass = GetFieldCaptionOtherCosts(4) + VATPercentTxt;
//             Visible = false;
//         }

//         //Unsupported feature: Property Deletion (GroupType) on "Group(Control 1113400001)".


//         //Unsupported feature: Code Insertion on ""Cost Breakfast"(Control 1113400004)".

//         //trigger OnValidate()
//         //Parameters and return type have not been exported.
//         //begin
//         /*
//         CalcVAT();
//         */
//         //end;


//         //Unsupported feature: Code Insertion on ""Cost Hotel"(Control 1113400005)".

//         //trigger OnValidate()
//         //Parameters and return type have not been exported.
//         //begin
//         /*
//         CalcVAT();
//         */
//         //end;

//         //Unsupported feature: Property Deletion (ImplicitType) on ""Sub. No."(Control 1113400006)".


//         //Unsupported feature: Property Deletion (ImplicitType) on "Document(Control 1113400007)".


//         //Unsupported feature: Property Deletion (ImplicitType) on ""Document Extension"(Control 1113400008)".


//         //Unsupported feature: Property Deletion (ImplicitType) on ""Document Filename"(Control 1113400009)".

//         addfirst(Content)
//         {
//             group("HISVAT Totals")
//             {
//                 Caption = 'VAT Totals';
//                 field("TotalVATAmountLCYArray[1]"; TotalVATAmountLCYArray[1])
//                 {
//                     ApplicationArea = All;
//                     CaptionClass = GetVATCaptionClass(1);
//                     DecimalPlaces = 2 : 2;
//                 }
//                 field("TotalVATAmountLCYArray[2]"; TotalVATAmountLCYArray[2])
//                 {
//                     ApplicationArea = All;
//                     CaptionClass = GetVATCaptionClass(2);
//                     DecimalPlaces = 2 : 2;
//                 }
//                 field("TotalVATAmountLCYArray[3]"; TotalVATAmountLCYArray[3])
//                 {
//                     ApplicationArea = All;
//                     CaptionClass = GetVATCaptionClass(3);
//                     DecimalPlaces = 2 : 2;
//                     Visible = false;
//                 }
//                 field("TotalVATAmountLCYArray[4]"; TotalVATAmountLCYArray[4])
//                 {
//                     ApplicationArea = All;
//                     CaptionClass = GetVATCaptionClass(4);
//                     DecimalPlaces = 2 : 2;
//                     Visible = false;
//                 }
//                 field("TotalVATAmountLCYArray[5]"; TotalVATAmountLCYArray[5])
//                 {
//                     ApplicationArea = All;
//                     CaptionClass = GetVATCaptionClass(5);
//                     DecimalPlaces = 2 : 2;
//                     Visible = false;
//                 }
//             }
//             group(HISAmounts)
//             {
//                 Caption = 'Amounts';
//             }
//         }
//         addafter(Document)
//         {
//             label(Control1113400017)
//             {
//                 ApplicationArea = All;
//                 CaptionClass = SeparatorTxt;
//                 ShowCaption = false;
//                 Visible = false;
//             }
//         }
//         addafter("Document Extension")
//         {
//             label(Control1113400019)
//             {
//                 ApplicationArea = All;
//                 CaptionClass = SeparatorTxt;
//                 ShowCaption = false;
//                 Visible = false;
//             }
//         }
//         addafter("Account No.")
//         {
//             field("VATPercentArray[3]"; VATPercentArray[3])
//             {
//                 ApplicationArea = All;
//                 CaptionClass = GetFieldCaptionOtherCosts(1) + VATPercentTxt;
//                 DecimalPlaces = 0 : 2;
//                 Visible = false;
//             }
//             field("VATAmountLCYArray[3]"; VATAmountLCYArray[3])
//             {
//                 ApplicationArea = All;
//                 CaptionClass = GetFieldCaptionOtherCosts(1) + GetVATBracketCaptionClass(3) + VATAmountTxt;
//                 DecimalPlaces = 2 : 2;
//                 Style = Strong;
//                 StyleExpr = TRUE;
//                 Visible = OtherCost1Visible;
//             }
//             label(Control1113400020)
//             {
//                 ApplicationArea = All;
//                 CaptionClass = SeparatorTxt;
//                 ShowCaption = false;
//                 Visible = false;
//             }
//         }
//         addafter("Entry No.")
//         {
//             field("VATPercentArray[4]"; VATPercentArray[4])
//             {
//                 ApplicationArea = All;
//                 CaptionClass = GetFieldCaptionOtherCosts(2) + VATPercentTxt;
//                 DecimalPlaces = 0 : 2;
//                 Visible = false;
//             }
//             field("VATAmountLCYArray[4]"; VATAmountLCYArray[4])
//             {
//                 ApplicationArea = All;
//                 CaptionClass = GetFieldCaptionOtherCosts(2) + GetVATBracketCaptionClass(4) + VATAmountTxt;
//                 DecimalPlaces = 2 : 2;
//                 Style = Strong;
//                 StyleExpr = TRUE;
//                 Visible = OtherCost2Visible;
//             }
//             label(Control1113400021)
//             {
//                 ApplicationArea = All;
//                 CaptionClass = SeparatorTxt;
//                 ShowCaption = false;
//                 Visible = false;
//             }
//         }
//         addfirst(Group)
//         {
//             field("VATPercentArray[5]"; VATPercentArray[5])
//             {
//                 ApplicationArea = All;
//                 CaptionClass = GetFieldCaptionOtherCosts(3) + VATPercentTxt;
//                 DecimalPlaces = 0 : 2;
//                 Visible = false;
//             }
//             field("VATAmountLCYArray[5]"; VATAmountLCYArray[5])
//             {
//                 ApplicationArea = All;
//                 CaptionClass = GetFieldCaptionOtherCosts(3) + GetVATBracketCaptionClass(5) + VATAmountTxt;
//                 DecimalPlaces = 2 : 2;
//                 Style = Strong;
//                 StyleExpr = TRUE;
//                 Visible = OtherCost3Visible;
//             }
//             label(Control1113400022)
//             {
//                 ApplicationArea = All;
//                 CaptionClass = SeparatorTxt;
//                 ShowCaption = false;
//                 Visible = false;
//             }
//             field("HISAmount (LCY)"; "Amount (LCY)")
//             {
//                 ApplicationArea = All;
//             }
//         }
//         moveafter(Control1113400000; "Line No.")
//         moveafter("VATAmountLCYArray[1]"; "Part Account No.")
//         moveafter("Cost Breakfast"; "Document Filename")
//         moveafter("VATPercentArray[2]"; "Document Extension")
//         moveafter("VATAmountLCYArray[2]"; "Account No.")
//         moveafter(OtherCosts1; "Entry No.")
//     }

//     var
//         CommonHooks: Codeunit "CRK Common Hooks";
//         VATPercentArray: array[5] of Decimal;
//         VATAmountLCYArray: array[5] of Decimal;
//         VATPercentTxt: Label ' VAT %';
//         VATAmountTxt: Label ' VAT Amount (LCY)';
//         SeparatorTxt: Label '======================';
//         TotalVATPercentArray: array[5] of Text;
//         TotalVATAmountLCYArray: array[5] of Decimal;
//         VATCaptionTxt: Label 'VAT %1 %';
//         OtherCost1Visible: Boolean;
//         OtherCost2Visible: Boolean;
//         OtherCost3Visible: Boolean;
//         VATCaptionBracketTxt: Label 'VAT %1 %';
//         BoardingTxt: Label 'Boarding';


//         //Unsupported feature: Code Insertion on "OnAfterGetRecord".

//         //trigger OnAfterGetRecord()
//         //begin
//         /*
//         CalcVAT();
//         */
//         //end;


//         //Unsupported feature: Code Insertion on "OnOpenPage".

//         //trigger OnOpenPage()
//         //begin
//         /*
//         SetActionVisibilities();
//         */
//         //end;

//     local procedure SetActionVisibilities()
//     var
//         lSetup: Record "CRK Setup";
//         lPageMgt: Codeunit "CRK Page Management";
//     begin
//         lSetup.Get;
//         OtherCost1Visible := lSetup.VoucherTypeOtherCosts1 <> '';
//         OtherCost2Visible := lSetup.VoucherTypeOtherCosts2 <> '';
//         OtherCost3Visible := lSetup.VoucherTypeOtherCosts3 <> '';
//     end;

//     local procedure GetFieldCaptionOtherCosts(pCostsNo: Integer) rCaption: Text
//     begin
//         rCaption := CommonHooks.GetFieldCaptionVoucherTypeOtherCosts(pCostsNo);
//     end;

//     local procedure CalcVAT()
//     var
//         lTempPartAccountLine: Record "CRK Part Account Line" temporary;
//         lHotelAndMealsHooks: Codeunit "CRK Hotel and Meals Hooks";
//         i: Integer;
//         j: Integer;
//         lIndexFound: Integer;
//         lNextEmpty: Integer;
//     begin
//         lHotelAndMealsHooks.CalcVATAmounts(Rec, lTempPartAccountLine);
//         Clear(VATPercentArray);
//         Clear(VATAmountLCYArray);
//         for i := 1 to ArrayLen(VATPercentArray) do
//             if lTempPartAccountLine.Get(Rec."Account No", Rec."Part Account No", i) then begin
//                 VATPercentArray[i] := lTempPartAccountLine."VAT %";
//                 VATAmountLCYArray[i] := lTempPartAccountLine."VAT Amount (LCY)";
//             end;

//         Clear(TotalVATPercentArray);
//         Clear(TotalVATAmountLCYArray);
//         for i := 1 to ArrayLen(VATPercentArray) do begin
//             lIndexFound := 999;
//             lNextEmpty := 0;
//             for j := 1 to ArrayLen(TotalVATPercentArray) do begin
//                 if TotalVATPercentArray[j] = '' then
//                     if lNextEmpty = 0 then
//                         lNextEmpty := j;
//                 if TotalVATPercentArray[j] = Format(VATPercentArray[i]) then begin
//                     lIndexFound := j;
//                     j := 999;
//                 end;
//             end;
//             if lIndexFound <> 999 then
//                 TotalVATAmountLCYArray[lIndexFound] += VATAmountLCYArray[i]
//             else
//                 if VATAmountLCYArray[i] <> 0 then begin
//                     TotalVATPercentArray[lNextEmpty] := Format(VATPercentArray[i]);
//                     TotalVATAmountLCYArray[lNextEmpty] := VATAmountLCYArray[i];
//                 end;
//         end;
//         CurrPage.Update(false);
//     end;

//     local procedure GetVATCaptionClass(pVATPercentIndex: Integer): Text
//     begin
//         exit(StrSubstNo(VATCaptionTxt, TotalVATPercentArray[pVATPercentIndex]));
//     end;

//     local procedure GetVATBracketCaptionClass(pVATPercentIndex: Integer): Text
//     begin
//         exit(StrSubstNo(VATCaptionBracketTxt, VATPercentArray[pVATPercentIndex]));
//     end;
// }

