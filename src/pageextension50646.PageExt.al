// pageextension 50646 "HISCDC Purchase Invoices" extends "CDC Purchase Invoices"
// ToDo : Check if Object still needed
// {
//     // ---------------------------------------------------------------
//     // KUMAVISION
//     // ---------------------------------------------------------------
//     // No. Date        Dev     ToDo         Description
//     // ---------------------------------------------------------------
//     // 001 2021-11-23  stw     286          New Field HISFinishEntry
//     //
//     // ---------------------------------------------------------------
//     // HÖRMANN INFORMATIONSSYSTEME GmbH
//     // ---------------------------------------------------------------
//     // No. Update  Date        Dev     ToDo         Description
//     // ---------------------------------------------------------------
//     // 001 HIS050  2020-01-24  DAKO    100048064    Button Preview and Function SetControlAppearance implemented
//     // 002 HIS080  2020-05-11  DAKO    100054386    New Field "Purchase Order Type"
//     // 003 HIS145  2020-10-28  DAKO    100054357    New Field "aWF Status Name"
//     // 003 HIS166  2021-01-07  DAKO    HIS166       New Function "New Audit", New Field "Audit mandatory"
//     // 004 HIS324  2021-08-05  DAKO    200054560    New Field "Pmt. Discount Date"
//     //                                              Action Equipment
//     // 005 HIS     2023-12-07  DAKO                 New Field "Calc. Order No."
//     layout
//     {
//         modify(DocumentFiles)
//         {
//             Description = 'HIS';
//         }

//         //Unsupported feature: Property Deletion (ShowFilter) on "DocumentFiles(Control 6085574)".

//         addafter("Posting Date")
//         {
//             field("HISPosting Description"; "Posting Description")
//             {
//                 Description = 'KVS NEw';
//             }
//         }
//         addafter("Location Code")
//         {
//             field("HISPurchase Order Type"; "Purchase Order Type")
//             {
//                 Description = 'HIS New';
//             }
//         }
//         addafter(Status)
//         {
//             field("HISaWF Status Name"; "HISaWF Status Name")
//             {
//                 Description = 'HIS NEw';
//             }
//             field("HISAudit mandatory"; "Audit mandatory")
//             {
//                 Description = 'HIS New';
//                 Importance = Additional;
//             }
//         }
//         addafter("Vendor Invoice No.")
//         {
//             field("HISCalc. Order No."; "Calc. Order No.")
//             {
//             }
//         }
//         addafter("Due Date")
//         {
//             field("HISPmt. Discount Date"; "Pmt. Discount Date")
//             {
//                 Description = 'HIS New';
//             }
//         }
//         addafter("Requested Receipt Date")
//         {
//             field("HISFinish Entry"; HISFinishEntry)
//             {
//                 Description = 'KVS New';
//             }
//         }
//     }
//     actions
//     {
//         addafter("Change Imported Amounts")
//         {
//             action("HISNew Audit")
//             {
//                 Caption = 'New Audit';
//                 Image = Answers;

//                 trigger OnAction()
//                 var
//                     HISManagement: Codeunit "HIS Management";
//                 begin
//                     // HIS140.DAKO++
//                     HISManagement.CreateAudit(1 /*"Vendor*/, "Buy-from Vendor No.", 2 /*Purchase Invoice*/, "No.", '');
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
//                     irPurchLineRel: Record "CDC Purchase Line Relationship";
//                     ifEQ: Page "HISEquipment List";
//                 begin
//                     // HIS.DAKO++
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
//                     ifEQ.SetTableView(irEq);
//                     ifEQ.RunModal;
//                     // HIS.DAKO--
//                 end;
//             }
//         }
//         addafter(RemoveFromJobQueue)
//         {
//             action(HISPreview)
//             {
//                 Caption = 'Preview Posting';
//                 Description = 'HIS';
//                 Enabled = PreviewPostingEnabled;
//                 Image = ViewPostedOrder;

//                 trigger OnAction()
//                 var
//                     PurchPostYesNo: Codeunit "Purch.-Post (Yes/No)";
//                     PurchDocLineRelMgt: Codeunit "CDC Purch. - Line Rel. Mgt.";
//                 begin
//                     PurchDocLineRelMgt.PurchDocMatchedToPreviewError(Rec);
//                     PurchPostYesNo.Preview(Rec);
//                 end;
//             }
//         }
//     }

//     var
//         _HIS_: Boolean;
//         [InDataSet]
//         PreviewPostingEnabled: Boolean;

//     //Unsupported feature: Code Modification on "OnAfterGetCurrRecord".

//     //trigger OnAfterGetCurrRecord()
//     //>>>> ORIGINAL CODE:
//     //begin
//     /*
//     EnableFields;
//     */
//     //end;
//     //>>>> MODIFIED CODE:
//     //begin
//     /*
//     // HIS050.dako++
//     SetControlAppearance;
//     // HIS050.dako--
//     */
//     //end;

//     local procedure SetControlAppearance()
//     var
//         PurchLineRel: Record "CDC Purchase Line Relationship";
//     begin
//         // HIS050.dako++
//         PurchLineRel.SetRange("Document Type", "Document Type");
//         PurchLineRel.SetRange("Document No.", "No.");
//         PreviewPostingEnabled := PurchLineRel.IsEmpty;
//         // HIS050.dako--
//     end;
// }
