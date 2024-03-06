// pageextension 50645 "HISCDC Purch. Cr. Memo With Image" extends "CDC Purch. Cr. Memo With Image"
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
//     //                         284          Add Workflow SubPage + Code to Load.
//     //                         552          Add FilePlan
//     //                         613          New Field: "Purchase Order Type"
//     //                         991          Refresh fileplan after change "Buy-from Vendor No."
//     //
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
//     //
//     // ---------------------------------------------------------------
//     // HÖRMANN INFORMATIONSSYSTEME GmbH
//     // ---------------------------------------------------------------
//     // No. Update  Date        Dev     ToDo         Description
//     // ---------------------------------------------------------------
//     // 001 HIS006  2019-09-26  DAKO                 New Fields added:
//     //                                              - 50010 aWF - Project No.
//     //                                              - 50011 aWF - Responsibility Center
//     // 002 HIS047  2020-01-21  DAKO   100048260     System Part Notes inserted
//     // 003 HIS187  2021-01-21  DAKO   200042493     All aWF Fields inserted.
//     // 004 HIS     2021-11-10  DAKO   (stw 552)     Add FilePlan
//     layout
//     {
//         modify("Posting Description")
//         {
//             Visible = true;
//             Description = 'KVS Visible TRUE';
//         }

//         //Unsupported feature: Code Modification on ""Buy-from Vendor No."(Control 22).OnValidate".

//         //trigger "(Control 22)()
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
//           CurrPage.FilePlan.PAGE.ArchiveActionFileplan;
//         end;
//         // STOP ECM001.stw
//         */
//         //end;
//         addafter(Documents)
//         {
//             field("HISJob No."; "Job No.")
//             {
//             }
//             field("HISFinish Entry"; HISFinishEntry)
//             {
//             }
//             field("HISPurchase Order Type"; "Purchase Order Type")
//             {
//             }
//             field("HISAdv. Source Type"; "Adv. Source Type")
//             {
//                 Editable = Advance;
//                 Enabled = Advance;
//             }
//             field("HISAdv. Source No."; "Adv. Source No.")
//             {
//             }
//         }
//         addafter(ApprovalComments)
//         {
//             group(HISWorkflow)
//             {
//                 Caption = 'Workflow';
//                 field("HISaWF - Project No."; "HISaWF - Project No.")
//                 {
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
//         addafter(Application)
//         {
//             part(TodoGrpExpandedViewSubf; "aWF - To-do Grp. X. View Subf")
//             {
//                 Caption = 'Workflow Tasks';
//                 Description = 'KVS NEw';
//                 Enabled = ToDoGrpEnabled;
//                 SubPageView = WHERE("Show Record" = CONST(true));
//                 Visible = ToDoGrpEnabled;
//             }
//         }
//         addafter(CaptureUI)
//         {
//             part(FilePlan; HISFilePlan)
//             {
//                 Caption = 'File Plan';
//                 Description = 'ECM';
//             }
//             systempart(Control50008; Notes)
//             {
//                 Description = 'HIS New';
//             }
//         }
//     }

//     var
//         _ECMLoc_: Boolean;
//         ECMManagementLoc: Codeunit "ECM Management";

//     var
//         _ECM_: Integer;
//         [InDataSet]
//         FilePlanActive: Boolean;
//         _KVSV_: Boolean;
//         PurchSetup: Record "Purchases & Payables Setup";
//         [InDataSet]
//         ToDoGrpEnabled: Boolean;
//         LastEntryNoBuffer: Integer;

//     //Unsupported feature: Code Modification on "OnAfterGetRecord".

//     //trigger OnAfterGetRecord()
//     //>>>> ORIGINAL CODE:
//     //begin
//     /*
//     CalculateCurrentShippingOption;
//     ApprovalFlowCode := PurchHeaderDCInfo.GetApprovalFlowCode(Rec);
//     ApprovalFlowCodeEditable := CurrPage.Editable;
//     UpdateAmounts;
//     EnableFields;
//     */
//     //end;
//     //>>>> MODIFIED CODE:
//     //begin
//     /*
//     #1..5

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

//     //Unsupported feature: Code Insertion on "OnNextRecord".

//     //trigger OnNextRecord()
//     //Parameters and return type have not been exported.
//     //begin
//     /*
//     // START ECM001.stw
//     Next(Steps);
//     if FilePlanActive then begin
//       CurrPage.FilePlan.PAGE.InitECMBridge(TableName,GetPosition(false),0,0,true,CurrPage.ObjectId);
//       CurrPage.FilePlan.PAGE.ArchiveActionFileplan;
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
//     IsOfficeAddin := OfficeMgt.IsAvailable;
//     IsSaaS := PermissionManager.SoftwareAsAService;
//     #4..15

//     ActivateFields;
//     ShowApproval := DCApprovalsBridge.IsPurchApprovalEnabledDocType("Document Type");
//     */
//     //end;
//     //>>>> MODIFIED CODE:
//     //begin
//     /*
//     #1..18

//     // START KVS001.stw
//     PurchSetup.Get;
//     ToDoGrpEnabled := PurchSetup."Show Workflows Credit Memo";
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

//     #4..15
//     if IsOfficeAddin then begin
//       PurchCrMemoHdr.SetRange("Pre-Assigned No.","No.");
//       if PurchCrMemoHdr.FindFirst then
//         PAGE.Run(PAGE::"Posted Purchase Credit Memo",PurchCrMemoHdr);
//     end else
//       if InstructionMgt.IsEnabled(InstructionMgt.ShowPostedConfirmationMessageCode) then
//         ShowPostedConfirmationMessage;
//     */
//     //end;
//     //>>>> MODIFIED CODE:
//     //begin
//     /*
//     #1..18
//         // START KVS003.stw
//         OpenPostedPage(PurchCrMemoHdr);
//         // PAGE.RUN(PAGE::"Posted Purchase Credit Memo",PurchCrMemoHdr);
//         // STOP KVS003.stw
//     #20..22
//     */
//     //end;

//     //Unsupported feature: Code Modification on "ShowPostedConfirmationMessage(PROCEDURE 13)".

//     //procedure ShowPostedConfirmationMessage();
//     //Parameters and return type have not been exported.
//     //>>>> ORIGINAL CODE:
//     //begin
//     /*
//     PurchCrMemoHdr.SetRange("Pre-Assigned No.","No.");
//     if PurchCrMemoHdr.FindFirst then
//       if InstructionMgt.ShowConfirm(StrSubstNo(OpenPostedPurchCrMemoQst,PurchCrMemoHdr."No."),
//            InstructionMgt.ShowPostedConfirmationMessageCode)
//       then
//         PAGE.Run(PAGE::"Posted Purchase Credit Memo",PurchCrMemoHdr);
//     */
//     //end;
//     //>>>> MODIFIED CODE:
//     //begin
//     /*
//     #1..5
//         // START KVS003.stw
//         // PAGE.RUN(PAGE::"Posted Purchase Credit Memo",PurchCrMemoHdr);
//         OpenPostedPage(PurchCrMemoHdr);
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
//            (LastEntryNoBuffer <> EntryNoLoc)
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

//     local procedure OpenPostedPage(var PurchCrMemoHdr: Record "Purch. Cr. Memo Hdr.")
//     var
//         C_KVS_UnknownAdvDocTypeMsg: Label 'Advance document type %1 is not implemented.';
//     begin
//         // START KVS003.stw
//         if not PurchCrMemoHdr.Advance then begin
//             PAGE.Run(PAGE::"Posted Purchase Credit Memo", PurchCrMemoHdr);
//         end else begin
//             case PurchCrMemoHdr."Advance Document Type" of
//                 PurchCrMemoHdr."Advance Document Type"::"AdvCredit Memo":
//                     PAGE.Run(PAGE::"Posted Purchase Adv.Cr.Memo", PurchCrMemoHdr);
//                 PurchCrMemoHdr."Advance Document Type"::"AdvClos. Credit Memo":
//                     PAGE.Run(PAGE::"Posted Purch. Adv.CLCr.Memo", PurchCrMemoHdr);
//                 else
//                     Message(C_KVS_UnknownAdvDocTypeMsg, PurchCrMemoHdr."Advance Document Type");
//             end;
//         end;
//         // STOP KVS003.stw
//     end;
// }
