// pageextension 50639 "HISCDC Template Field Card" extends "CDC Template Field Card"
// ToDo : Check if Object still needed
// {
//     // ---------------------------------------------------------------
//     // KUMAVISION
//     // ---------------------------------------------------------------
//     // No. Date        Dev     ToDo         Description
//     // ---------------------------------------------------------------
//     // 001 2021-11-23  stw                  MultiLine Recognition:
//     //                                       Group added: KUMA-DC
//     //                                       Global added: KDCActive
//     //                                       Code added
//     // 002 2022-02-14  psc      HOER46-5    Added Group: KVSCompareValues
//     //                                      Added Fields: "Calendar Week Conversion", "Calendar Week Specification"
//     //                                      Added Globals: CompareHeaderField, CompareLineField, IsLineField, IsOrderConfirmation
//     //                                      Code added
//     layout
//     {
//         addafter("Calculate Date (Date Formula)")
//         {
//             field("HISCalendar Week Conversion"; "Calendar Week Conversion")
//             {
//                 Description = 'KVS';
//                 Editable = IsDate;
//             }
//             field("HISCalendar Week Specification"; "Calendar Week Specification")
//             {
//                 Description = 'KVS';
//                 Editable = IsDate;
//             }
//         }
//         addafter("Transfer Value to...")
//         {
//             group(HISKVSCompareValues)
//             {
//                 Caption = 'Compare Value with...';
//                 Description = 'KVS';
//                 Enabled = IsOrderConfirmation;
//                 Visible = IsOrderConfirmation;
//                 field(HISCompareHeaderField; CompareHeaderField)
//                 {
//                     CaptionClass = GetDestFieldCaption(0);
//                     Description = 'KVS';

//                     trigger OnLookup(var Text: Text): Boolean
//                     var
//                         DocCat: Record "CDC Document Category";
//                         Template: Record "CDC Template";
//                     begin
//                         Template.Get("Template No.");
//                         DocCat.Get(Template."Category Code");
//                         exit(RecIDMgt.LookupField(Text, DocCat."Destination Header Table No.", false));
//                     end;

//                     trigger OnValidate()
//                     var
//                         Template: Record "CDC Template";
//                         DocCat: Record "CDC Document Category";
//                     begin
//                         Template.Get("Template No.");
//                         DocCat.Get(Template."Category Code");
//                         Validate("Compare with Header Field No.", RecIDMgt.GetFieldID(DocCat."Destination Header Table No.", CompareHeaderField));
//                         CurrPage.Update(true);
//                     end;
//                 }
//                 field(HISCompareLineField; CompareLineField)
//                 {
//                     CaptionClass = GetDestFieldCaption(1);
//                     Description = 'KVS';
//                     Editable = ShowXMLShowField;

//                     trigger OnLookup(var Text: Text): Boolean
//                     var
//                         DocCat: Record "CDC Document Category";
//                         Template: Record "CDC Template";
//                     begin
//                         if Type = Type::Header then
//                             exit;

//                         Template.Get("Template No.");
//                         DocCat.Get(Template."Category Code");
//                         exit(RecIDMgt.LookupField(Text, DocCat."Destination Line Table No.", false));
//                     end;

//                     trigger OnValidate()
//                     var
//                         Template: Record "CDC Template";
//                         DocCat: Record "CDC Document Category";
//                     begin
//                         Template.Get("Template No.");
//                         DocCat.Get(Template."Category Code");
//                         Validate("Compare with Line Field No.", RecIDMgt.GetFieldID(DocCat."Destination Line Table No.", CompareLineField));
//                         CurrPage.Update(true);
//                     end;
//                 }
//                 field("HISToleranceallowedAbsolute"; "Tolerance allowed - Absolute")
//                 {
//                     Description = 'KVS';
//                     Editable = IsNumber;
//                 }
//                 field("HISToleranceallowedPercentage"; "Tolerance allowed - Percentage")
//                 {
//                     Description = 'KVS';
//                     Editable = IsNumber;
//                 }
//                 field("HISToleranceAllowedDateForw."; "Tolerance allowed - Date forw.")
//                 {
//                     Description = 'KVS';
//                     Editable = IsDate;
//                 }
//                 field("HISToleranceallowedDateback"; "Tolerance allowed - Date back.")
//                 {
//                     Description = 'KVS';
//                     Editable = IsDate;
//                 }
//             }
//         }
//         addafter(Purchase)
//         {
//             group("HISKUMA-DC")
//             {
//                 Caption = 'KUMA-DC';
//                 Description = 'KVS New';
//                 Enabled = KDCActive;
//                 Visible = KDCActive;
//                 field("HISMultiline Field"; "Multiline Field")
//                 {
//                     Description = 'KVS New';
//                 }
//                 field("HISMultiline Reference Field"; "Multiline Reference Field")
//                 {
//                     Description = 'KVS New';
//                     Editable = "Multiline Field";
//                 }
//                 field("HISMultiline Offset Left"; "Multiline Offset Left")
//                 {
//                     Description = 'KVS New';
//                     Editable = "Multiline Field";
//                     Importance = Additional;
//                 }
//                 field("HISMultiline Offset Right"; "Multiline Offset Right")
//                 {
//                     Description = 'KVS New';
//                     Editable = "Multiline Field";
//                     Importance = Additional;
//                 }
//                 field("HISMultiline Offset Top"; "Multiline Offset Top")
//                 {
//                     Description = 'KVS New';
//                     Editable = "Multiline Field";
//                     Importance = Additional;
//                 }
//                 field("HISMultiline Offset Bottom"; "Multiline Offset Bottom")
//                 {
//                     Description = 'KVS New';
//                     Editable = "Multiline Field";
//                     Importance = Additional;
//                 }
//                 field("HISMultiline Variable Height"; "Multiline Variable Height")
//                 {
//                     Description = 'KVS New';
//                     Editable = "Multiline Field";
//                 }
//                 field("HISMultiline across Positions"; "Multiline across Positions")
//                 {
//                     Description = 'KVS New';
//                     Editable = "Multiline Field" AND ("Multiline Variable Height" <> 0);
//                 }
//                 field("HISMultilineHasSeparateCaption"; "Multiline has separate Caption")
//                 {
//                     Description = 'KVS New';
//                     Editable = "Multiline Field" AND ("Multiline Variable Height" <> 0);
//                     Importance = Additional;
//                 }
//                 field("HISMultilineCaptionOffsetLeft"; "Multiline Caption Offset Left")
//                 {
//                     Description = 'KVS New';
//                     Editable = "Multiline Field" AND ("Multiline Variable Height" <> 0) AND "Multiline has separate Caption";
//                     Importance = Additional;
//                 }
//                 field("HISMultilineCaptionOffsetRight"; "Multiline Caption Offset Right")
//                 {
//                     Description = 'KVS New';
//                     Editable = "Multiline Field" AND ("Multiline Variable Height" <> 0) AND "Multiline has separate Caption";
//                     Importance = Additional;
//                 }
//                 field("HISMultilineCaptionOffsetTop"; "Multiline Caption Offset Top")
//                 {
//                     Description = 'KVS New';
//                     Editable = "Multiline Field" AND ("Multiline Variable Height" <> 0) AND "Multiline has separate Caption";
//                     Importance = Additional;
//                 }
//                 field("HISMultilineCaptionOffsetBotm"; "Multiline Caption Offset Botm.")
//                 {
//                     Description = 'KVS New';
//                     Editable = "Multiline Field" AND ("Multiline Variable Height" <> 0) AND "Multiline has separate Caption";
//                     Importance = Additional;
//                 }
//             }
//         }
//     }

//     var
//         __KVSLoc_: Boolean;
//         KDCMultilineRecognitionLibLoc: Codeunit "KDC Multiline Recognition Lib";

//     var
//         _KVSV_: Boolean;
//         [InDataSet]
//         KDCActive: Boolean;
//         CompareHeaderField: Text[250];
//         CompareLineField: Text[250];
//         IsOrderConfirmation: Boolean;

//         //Unsupported feature: Code Modification on "OnAfterGetRecord".

//         //trigger OnAfterGetRecord()
//         //>>>> ORIGINAL CODE:
//         //begin
//         /*
//         UpdateControls;

//         Template.Get("Template No.");
//         #4..21
//           if FormulaTxt <> '' then
//             FormulaTxt := '''' + FormulaTxt + '''';
//         end;
//         */
//         //end;
//         //>>>> MODIFIED CODE:
//         //begin
//         /*
//         #1..24

//         // Start KVS002.psc
//         CompareHeaderField := RecIDMgt.GetFieldCaption(DocCat."Destination Header Table No.","Compare with Header Field No.");
//         CompareLineField := RecIDMgt.GetFieldCaption(DocCat."Destination Line Table No.","Compare with Line Field No.");
//         IsOrderConfirmation := DocCat."Document Type" = DocCat."Document Type"::"Order Confirmation";
//         // Stop KVS002.psc
//         */
//         //end;

//         //Unsupported feature: Code Modification on "OnNewRecord".

//         //trigger OnNewRecord(BelowxRec: Boolean)
//         //>>>> ORIGINAL CODE:
//         //begin
//         /*
//         FilterGroup(4);
//         SetRange(Type);
//         SetRange(Code);
//         #4..17

//         DestHeaderField := '';
//         DestLineField := '';
//         */
//         //end;
//         //>>>> MODIFIED CODE:
//         //begin
//         /*
//         #1..20

//         // Start KVS002.psc
//         CompareHeaderField := '';
//         CompareLineField := '';
//         // Stop KVS002.psc
//         */
//         //end;

//         //Unsupported feature: Code Insertion (VariableCollection) on "OnOpenPage".

//         //trigger (Variable: __KVSLoc_)()
//         //Parameters and return type have not been exported.
//         //begin
//         /*
//         */
//         //end;

//         //Unsupported feature: Code Modification on "OnOpenPage".

//         //trigger OnOpenPage()
//         //>>>> ORIGINAL CODE:
//         //begin
//         /*
//         UpdateControls;
//         */
//         //end;
//         //>>>> MODIFIED CODE:
//         //begin
//         /*
//         UpdateControls;

//         // START KVS001.stw
//         KDCActive := KDCMultilineRecognitionLibLoc.MultilineRecognitionIsActive;
//         // STOP KVS001.stw
//         */
//         //end;
// }
