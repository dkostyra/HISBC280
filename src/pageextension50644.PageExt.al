// pageextension 50644 "HISCDC Purch. Invoice With Image" extends "CDC Purch. Invoice With Image"
// ToDo : Check if Object still needed
// {
//     // ---------------------------------------------------------------
//     // KUMAVISION
//     // ---------------------------------------------------------------
//     // No. Date        Dev     ToDo         Description
//     // ---------------------------------------------------------------
//     // 001 2021-11-23  stw     0255         Fields added:
//     //                                       - "Job No."
//     //                                       - HISFinishEntry
//     //                         0279         Field added: "Purchase Order Type"
//     //                         284          Add Workflow SubPage + Code to Load.
//     //                         552          Add FilePlan
//     //                         594          Notes added
//     //                         772          Field "Posting Description" Visible True
//     //                         991          Refresh fileplan after change "Buy-from Vendor No."
//     //
//     // ---------------------------------------------------------------
//     // KUMAVISION
//     // (ECMModule)
//     // ---------------------------------------------------------------
//     // No. Date        Dev     ToDo         Description
//     // ---------------------------------------------------------------
//     // 001 2021-12-13  stw     1594         Implemented ECM Back Again
//     // 002 2023-10-13  stw     HOER99-1763  Add some Advance Fields and "Get Entry"Function
//     // 003 2023-10-19  stw     HOER99-1763  Open Posted Page based on (adv.) Doc Type
//     // 004 2023-10-24  stw     HOER99-1763  Add "Post ClosingInvoice"
//     //
//     // ---------------------------------------------------------------
//     // HÖRMANN INFORMATIONSSYSTEME GmbH
//     // ---------------------------------------------------------------
//     // No. Update  Date        Dev     ToDo         Description
//     // ---------------------------------------------------------------
//     // 001 HIS087  2020-05-27  DAKO    100054960    New Field "Remaining Pmt. Disc. possible"
//     // 002 HIS145  2020-10-28  DAKO    100054357    New Fields "aWF Status Code", "aWF Status Name"
//     // 003 HIS187  2021-01-21  DAKO    200042493    All aWF Fields inserted.
//     // 004 HIS174  2021-01-22  DAKO    200043145    New Field "Gen. Bus. Posting Group"
//     // 005 HIS267  2021-05-25  DAKO    200050745    New Field "Payment Bank Code"
//     // 006 HIS     2021-11-10  DAKO    (stw 552)    Add FilePlan
//     // 006 HIS375  2022-01-27  DAKO    HIS375       New page Actions HISFinishEntry, "Edit", Action Group "Approval" Visible=FALSE
//     // 007 HIS390  2022-02-10  DAKO    200066614    New Page Action "Equipment"
//     // 008 HIS     2023-02-14  DAKO    200090812    New Page Action Carry out Position Numbering
//     layout
//     {
//         modify("Posting Description")
//         {
//             Visible = true;
//             Description = 'KVS Visible TRUE';
//         }

//         //Unsupported feature: Code Modification on ""Buy-from Vendor No."(Control 64).OnValidate".

//         //trigger "(Control 64)()
//         //Parameters and return type have not been exported.
//         //>>>> ORIGINAL CODE:
//         //begin
//         /*
//         OnAfterValidateBuyFromVendorNo(Rec,xRec);
//         CurrPage.Update;
//         */
//         //end;
//         //>>>> MODIFIED CODE:
//         //begin
//         /*
//         OnAfterValidateBuyFromVendorNo(Rec,xRec);
//         CurrPage.Update;

//         // START ECM001.stw
//         if FilePlanActive then begin
//           CurrPage.FilePlan.PAGE.InitECMBridge(TableName,GetPosition(false),0,0,true,CurrPage.ObjectId);
//           CurrPage.FilePlan.PAGE.ArchiveActionFileplan();
//         end;
//         // STOP ECM001.stw
//         */
//         //end;
//         addafter(Status)
//         {
//             field("HISJob No."; "Job No.")
//             {
//                 Description = 'KVS New';
//             }
//             field(HISControl50014; HISFinishEntry)
//             {
//                 Description = 'KVS New';
//             }
//             field("HISPurchase Order Type"; "Purchase Order Type")
//             {
//                 Description = 'KVS New';
//             }
//             field("HISAdv. Source Type"; "Adv. Source Type")
//             {
//                 Editable = Advance;
//                 Enabled = Advance;
//             }
//             field("HISAdv. Source No."; "Adv. Source No.")
//             {
//                 Editable = Advance;
//                 Enabled = Advance;
//             }
//             field("HISPost ClosingInvoice"; "Post ClosingInvoice")
//             {
//             }
//         }
//         addafter(ApprovalComments)
//         {
//             group(HISWorkflow)
//             {
//                 Caption = 'Workflow';
//                 Description = 'HIS';
//                 field("HISaWF - Project No."; "HISaWF - Project No.")
//                 {
//                     Description = 'HIS';
//                     Editable = false;
//                 }
//                 field("HISaWF - Responsibility Center"; "HISaWF - Responsibility Center")
//                 {
//                     Editable = false;
//                 }
//                 field("HISaWF Amount"; "HISaWF Amount") { }
//                 field("HISaWF Status Code"; "HISaWF Status Code") { }
//                 field("HISaWF Status Name"; "HISaWF Status Name") { }
//                 field("HISaWF Work Package Code"; "HISaWF Work Package Code") { }
//                 field("HISaWF Part Project Leader"; "HISaWF Part Project Leader") { }
//             }
//         }
//         addafter("Prices Including VAT")
//         {
//             field("HISGen. Bus. Posting Group"; "Gen. Bus. Posting Group")
//             {
//                 Description = 'HIS New';
//             }
//         }
//         addafter("Payment Terms Code")
//         {
//             field("HISOPP Payment Bank Code"; "OPP Payment Bank Code")
//             {
//                 Description = 'HIs New';
//             }
//         }
//         addafter("Pmt. Discount Date")
//         {
//             field("HISRemainingPmt Disc. Possible"; "Remaining Pmt. Disc. Possible")
//             {
//                 Description = 'HIS NEw';
//             }
//         }
//         addafter("Foreign Trade")
//         {
//             part(TodoGrpExpandedViewSubf; "aWF - To-do Grp. X. View Subf")
//             {
//                 Caption = 'Workflow Tasks';
//                 Enabled = ToDoGrpEnabled;
//                 SubPageView = WHERE("Show Record" = CONST(true));
//                 Visible = ToDoGrpEnabled;
//             }
//         }
//         addafter("Attached Documents")
//         {
//             part(FilePlan; HISFilePlan)
//             {
//                 Caption = 'File Plan';
//                 Description = 'ECM';
//             }
//             systempart(Control50018; Notes)
//             {
//                 Description = 'HIS New';
//             }
//         }
//     }
//     actions
//     {
//         //Unsupported feature: Code Modification on "GetOrderLines(Action 6085575).OnAction".

//         //trigger OnAction()
//         //Parameters and return type have not been exported.
//         //>>>> ORIGINAL CODE:
//         //begin
//         /*
//         CODEUNIT.Run(CODEUNIT::"CDC Purch.-Get Order",Rec);
//         */
//         //end;
//         //>>>> MODIFIED CODE:
//         //begin
//         /*
//         // START KVS001.stw
//         Rec.TestField(Advance,false);
//         // STOP KVS001.stw
//         CODEUNIT.Run(CODEUNIT::"CDC Purch.-Get Order",Rec);
//         */
//         //end;
//         addafter(Release)
//         {
//             group(HISEditGroup)
//             {
//                 Caption = 'edit';
//                 action("HISFinish Entry")
//                 {
//                     Caption = 'Finish Entry';
//                     Enabled = bFinishEntry;
//                     Image = Register;
//                     Promoted = true;
//                     PromotedCategory = New;
//                     Visible = bFinishEntry;

//                     trigger OnAction()
//                     begin
//                         // HIS.DAKO++
//                         if bFinishEntry then begin
//                             Validate(HISFinishEntry, true);
//                             Modify;
//                         end;
//                         // HIS.DAKO--
//                     end;
//                 }
//                 action("HISEdit Document")
//                 {
//                     Caption = 'Edit Document';
//                     Enabled = bFinishEntry;
//                     Image = EditLines;
//                     Promoted = true;
//                     Visible = bFinishEntry;

//                     trigger OnAction()
//                     begin
//                         // HIS.DAKO++
//                         if bFinishEntry then begin
//                             TestField(Status, Status::Open);
//                             if not CurrPage.Editable then
//                                 Error(HIS_EditModeFirstErr);
//                             Validate(HISFinishEntry, false);
//                         end;
//                         // HIS.DAKO--
//                     end;
//                 }
//             }
//         }
//         addafter(GetOrderLines)
//         {
//             action("HISGet Planning Entry")
//             {
//                 ApplicationArea = KVSAZBase;
//                 Caption = 'Get Planning Entry';
//                 Image = GetEntries;
//                 Promoted = true;
//                 PromotedCategory = Process;
//                 PromotedIsBig = true;

//                 trigger OnAction()
//                 var
//                     _KVSLoc_: Boolean;
//                     AdvancePlanEntry: Record "KVSADVAdvance Planning Entry";
//                     ChooseAdvancePlanEntry: Page "Purch. Advance Planning Entr.";
//                 begin
//                     // START KVS001.stw
//                     Rec.TestField(Advance, true);
//                     Rec.TestField("Adv. Source No.");

//                     if (Advance) and
//                       ("Advance Document Type" = "Advance Document Type"::AdvInvoice) and
//                       ("Adv. Source No." <> '')
//                     then begin
//                         AdvancePlanEntry.Reset;
//                         AdvancePlanEntry.SetCurrentKey("Source Type", "Source No.", "Source Line No.", "Planing Type");
//                         case "Adv. Source Type" of
//                             "Adv. Source Type"::Purchase:
//                                 begin
//                                     AdvancePlanEntry.SetRange("Source Type", AdvancePlanEntry."Source Type"::Purchase);
//                                 end;
//                         end;
//                         AdvancePlanEntry.SetRange("Source No.", "Adv. Source No.");
//                         if AdvancePlanEntry.FindFirst then begin
//                             Clear(ChooseAdvancePlanEntry);
//                             ChooseAdvancePlanEntry.SetTableView(AdvancePlanEntry);
//                             ChooseAdvancePlanEntry.DefPurchHeader(Rec);
//                             ChooseAdvancePlanEntry.LookupMode(true);
//                             ChooseAdvancePlanEntry.RunModal;
//                         end;
//                     end;
//                     // STOP KVS002.stw
//                 end;
//             }
//             action(HISGetReceiptLines)
//             {
//                 AccessByPermission = TableData "Purch. Rcpt. Header" = R;
//                 Caption = '&Get Receipt Lines';
//                 Description = 'HIS New';
//                 Ellipsis = true;
//                 Image = Receipt;

//                 trigger OnAction()
//                 var
//                     TEMPPurchaseLineLoc: Record "Purchase Line";
//                 begin
//                     // DAKO++
//                     TEMPPurchaseLineLoc.Init;
//                     TEMPPurchaseLineLoc."Document Type" := "Document Type";
//                     TEMPPurchaseLineLoc."Document No." := "No.";
//                     CODEUNIT.Run(CODEUNIT::"Purch.-Get Receipt", TEMPPurchaseLineLoc);
//                     // DAKO--
//                 end;
//             }
//         }
//         addafter(Action136)
//         {
//             action("HISCarry Out Po&sition Numbering")
//             {
//                 ApplicationArea = KVSBasic;
//                 Caption = 'Carry Out Po&sition Numbering';
//                 Image = Indent;
//                 Promoted = true;
//                 PromotedCategory = Process;

//                 trigger OnAction()
//                 var
//                     PurchaseLib: Codeunit KVSKBAPurchaseLib;
//                 begin
//                     // HIS.DAKO++
//                     // start kfw04.ajy
//                     PurchaseLib.EvaluatePurchaseLine(Rec, true);
//                     // stop kfw04.ajy
//                     // HIS.DAKO--
//                 end;
//             }
//         }
//         addafter(MoveNegativeLines)
//         {
//             action("HISNew Audit")
//             {
//                 Caption = 'New Audit';
//                 Description = 'HIS';
//                 Image = Answers;

//                 trigger OnAction()
//                 var
//                     AuditMgt: Codeunit "HISNew Audit Management";
//                 begin
//                     // HIS140.DAKO++
//                     AuditMgt.CreateAudit(1 /*Vendor*/, "Buy-from Vendor No.", 2 /*Purchase Invoice*/, "No.", '', 0D, "Job No.");
//                     // HIS140.DAKO--

//                 end;
//             }
//             action(HISEquipment)
//             {
//                 Caption = 'Equipment';
//                 Image = MaintenanceRegistrations;

//                 trigger OnAction()
//                 var
//                     irEq: Record HISEquipment;
//                     ifEq: Page "HISEquipment List";
//                     irPurchLine: Record "Purchase Line";
//                     irPurchLineRel: Record "CDC Purchase Line Relationship";
//                 begin
//                     irPurchLineRel.SetRange("Document Type", irPurchLineRel."Document Type"::Invoice);
//                     irPurchLineRel.SetRange("Document No.", "No.");
//                     irPurchLineRel.SetRange("Related Document Type", irPurchLineRel."Related Document Type"::Order);
//                     if irPurchLineRel.FindSet then
//                         repeat
//                             irEq.SetRange("Order No.", irPurchLineRel."Related Document No.");
//                             irEq.SetRange("Order Line No.", irPurchLineRel."Related Line No.");
//                             if irEq.FindSet then
//                                 repeat
//                                     irEq.Mark(true);
//                                 until irEq.Next = 0;
//                         until irPurchLineRel.Next = 0;
//                     irEq.SetRange("Order Line No.");
//                     irEq.MarkedOnly(true);
//                     ifEq.SetTableView(irEq);
//                     ifEq.RunModal;
//                 end;
//             }
//         }
//     }

//     var
//         _ECMLoc_: Boolean;
//         ECMManagementLoc: Codeunit "ECM Management";
//         _KVSLoc_: Boolean;
//         PurchasesPayablesSetupLoc: Record "Purchases & Payables Setup";

//     var
//         _KVSECM_: Integer;
//         GeneralLib: ."HISUse Agiles WorkfloCodeunit KVSKBAGeneralLibw";
//         [InDataSet]
//         FilePlanActive: Boolean;
//         _KVSV_: Boolean;
//         [InDataSet]
//         ToDoGrpEnabled: Boolean;
//         LastEntryNoBuffer: Integer;
//         _HISV_: Boolean;
//         [InDataSet]
//         bFinishEntry: Boolean;
//         HIS_EditModeFirstErr: Label 'Please switch to Edit Mode first.';

//     //Unsupported feature: Code Modification on "OnAfterGetRecord".

//     //trigger OnAfterGetRecord()
//     //>>>> ORIGINAL CODE:
//     //begin
//     /*
//     CalculateCurrentShippingAndPayToOption;

//     ApprovalFlowCode := PurchHeaderDCInfo.GetApprovalFlowCode(Rec);
//     ApprovalFlowCodeEditable := CurrPage.Editable;
//     UpdateAmounts;
//     EnableFields;
//     */
//     //end;
//     //>>>> MODIFIED CODE:
//     //begin
//     /*
//     #1..6
//     // START KVS001.stw
//     LoadExpandedView;
//     // STOP KVS001.stw

//     // START ECM001.stw
//     if FilePlanActive then begin
//       CurrPage.FilePlan.PAGE.InitECMBridge(TableName,GetPosition(false),0,0,false,CurrPage.ObjectId);
//     end;
//     // STOP ECM001.stw
//     */
//     //end;

//     //Unsupported feature: Code Modification on "OnInit".

//     //trigger OnInit()
//     //Parameters and return type have not been exported.
//     //>>>> ORIGINAL CODE:
//     //begin
//     /*
//     JobQueuesUsed := PurchasesPayablesSetup.JobQueueActive;
//     SetExtDocNoMandatoryCondition;
//     ShowShippingOptionsWithLocation := ApplicationAreaMgmtFacade.IsLocationEnabled or ApplicationAreaMgmtFacade.IsAllDisabled;
//     */
//     //end;
//     //>>>> MODIFIED CODE:
//     //begin
//     /*
//     #1..3

//     // HIS375.DAKO++
//     PurchasesPayablesSetup.Get();
//     bFinishEntry := PurchasesPayablesSetup."Use Finish Entry";
//     // HIS375.DAKO--
//     */
//     //end;

//     //Unsupported feature: Code Insertion on "OnNextRecord".

//     //trigger OnNextRecord()
//     //Parameters and return type have not been exported.
//     //begin
//     /*
//     // START ECM001.stw
//     Next(Steps);
//     if FilePlanActive then begin
//       CurrPage.FilePlan.PAGE.InitECMBridge(TableName,GetPosition(false),0,0,true,CurrPage.ObjectId);
//       CurrPage.FilePlan.PAGE.ArchiveActionFileplan();
//     end;
//     exit(Steps);
//     // STOP ECM001.stw
//     */
//     //end;

//     //Unsupported feature: Code Insertion (VariableCollection) on "OnOpenPage".

//     //trigger (Variable: _ECMLoc_)()
//     //Parameters and return type have not been exported.
//     //begin
//     /*
//     */
//     //end;

//     //Unsupported feature: Code Modification on "OnOpenPage".

//     //trigger OnOpenPage()
//     //>>>> ORIGINAL CODE:
//     //begin
//     /*
//     SetDocNoVisible;

//     if not DCSetup.Get then
//     #4..18

//     ShowApproval := DCApprovalsBridge.IsPurchApprovalEnabledDocType("Document Type");
//     ActivateFields;
//     */
//     //end;
//     //>>>> MODIFIED CODE:
//     //begin
//     /*
//     #1..21

//     // START KVS001.stw
//     PurchasesPayablesSetupLoc.Get;
//     ToDoGrpEnabled := PurchasesPayablesSetupLoc."Show Workflows Invoice";
//     // STOP KVS001.stw

//     // START ECM001.stw
//     FilePlanActive := ECMManagementLoc.ECMActive(DATABASE::"Purchase Header",2);
//     // STOP ECM001.stw
//     */
//     //end;

//     //Unsupported feature: Code Modification on "Post(PROCEDURE 4)".

//     //procedure Post();
//     //Parameters and return type have not been exported.
//     //>>>> ORIGINAL CODE:
//     //begin
//     /*
//     if ApplicationAreaMgmtFacade.IsFoundationEnabled then
//       LinesInstructionMgt.PurchaseCheckAllLinesHaveQuantityAssigned(Rec);

//     #4..16
//       PurchInvHeader.SetRange("Pre-Assigned No.","No.");
//       PurchInvHeader.SetRange("Order No.",'');
//       if PurchInvHeader.FindFirst then
//         PAGE.Run(PAGE::"Posted Purchase Invoice",PurchInvHeader);
//     end else
//       if InstructionMgt.IsEnabled(InstructionMgt.ShowPostedConfirmationMessageCode) then
//         ShowPostedConfirmationMessage;
//     */
//     //end;
//     //>>>> MODIFIED CODE:
//     //begin
//     /*
//     #1..19
//         // START KVS003.stw
//         // PAGE.RUN(PAGE::"Posted Purchase Invoice",PurchInvHeader);
//         OpenPostedPurchInvoice(PurchInvHeader);
//         // STOP KVS003.stw
//     #21..23
//     */
//     //end;

//     //Unsupported feature: Code Modification on "ShowPostedConfirmationMessage(PROCEDURE 13)".

//     //procedure ShowPostedConfirmationMessage();
//     //Parameters and return type have not been exported.
//     //>>>> ORIGINAL CODE:
//     //begin
//     /*
//     PurchInvHeader.SetRange("Pre-Assigned No.","No.");
//     PurchInvHeader.SetRange("Order No.",'');
//     if PurchInvHeader.FindFirst then
//       if InstructionMgt.ShowConfirm(StrSubstNo(OpenPostedPurchaseInvQst,PurchInvHeader."No."),
//            InstructionMgt.ShowPostedConfirmationMessageCode)
//       then
//         PAGE.Run(PAGE::"Posted Purchase Invoice",PurchInvHeader);
//     */
//     //end;
//     //>>>> MODIFIED CODE:
//     //begin
//     /*
//     #1..6
//         // START KVS003.stw
//         // PAGE.RUN(PAGE::"Posted Purchase Invoice",PurchInvHeader);
//         OpenPostedPurchInvoice(PurchInvHeader);
//         // STOP KVS003.stw
//     */
//     //end;

//     local procedure _KVSF_()
//     begin
//     end;

//     local procedure LoadExpandedView()
//     var
//         aWFAssignedtoRecordIDRelLoc: Record "aWF - Assigned to RecordID Rel";
//         TableIDLoc: Integer;
//         EntryNoLoc: Integer;
//     begin
//         // START KVS001.stw
//         if not ToDoGrpEnabled then begin
//             exit;
//         end;
//         TableIDLoc := 0;
//         EntryNoLoc := 0;
//         if aWFAssignedtoRecordIDRelLoc.Get(DATABASE::"Purchase Header", Rec.RecordId) then begin
//             TableIDLoc := aWFAssignedtoRecordIDRelLoc."Table ID";
//             EntryNoLoc := aWFAssignedtoRecordIDRelLoc."Entry No.";
//         end;
//         if (EntryNoLoc <> 0) or
//             (LastEntryNoBuffer <> EntryNoLoc)
//         then begin
//             CurrPage.TodoGrpExpandedViewSubf.PAGE.LoadRec(
//               EntryNoLoc,
//               TableIDLoc,
//               true, false);
//             LastEntryNoBuffer := EntryNoLoc;
//         end;
//         CurrPage.TodoGrpExpandedViewSubf.PAGE.DummyOnTimer;
//         // STOP KVS001.stw
//     end;

//     local procedure OpenPostedPurchInvoice(var PurchInvHeader: Record "Purch. Inv. Header")
//     var
//         C_KVS_UnknownAdvDocTypeMsg: Label 'Advance document type %1 is not implemented.';
//     begin
//         // START KVS003.stw
//         if not PurchInvHeader.Advance then begin
//             PAGE.Run(PAGE::"Posted Purchase Invoice", PurchInvHeader);
//         end else begin
//             if PurchInvHeader."Advance Document Type" = PurchInvHeader."Advance Document Type"::AdvInvoice then
//                 PAGE.Run(PAGE::"Posted Purchase Adv. Invoice", PurchInvHeader)
//             else
//                 Message(C_KVS_UnknownAdvDocTypeMsg, PurchInvHeader."Advance Document Type");
//         end;
//         // STOP KVS003.stw
//     end;
// }
