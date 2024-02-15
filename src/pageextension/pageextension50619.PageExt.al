// ToDo : Not allowed by License
#pragma implicitwith disable
// pageextension 50619 HISpageextension50619 extends "aWF - To-do Template Card"
// {
//     // #1..18
//     // 
//     // ---------------------------------------------------------------
//     // KUMAVISION
//     // ---------------------------------------------------------------
//     // No. Date        Dev     ToDo         Description
//     // ---------------------------------------------------------------
//     // 001 2021-11-23  stw     1428         New Field: "E-Mail Subject"
//     //                                      Added Global Text Constant C_KVS_SubjectOptionsMsg
//     //                         1466         New Fields: ShowInNotes1, ShowInNotes2
//     //                                      New Group: ManualCompletion
//     layout
//     {
//         addafter("Update Keywords Automatically")
//         {
//             field("HISE-Mail Subject"; Rec."HISE-Mail Subject")
//             {
//                 Description = 'KVS New';

//                 trigger OnAssistEdit()
//                 begin
//                     // START KVS001.stw
//                     Message(C_KVS_SubjectOptionsMsg);
//                     // STOP KVS001.stw
//                 end;
//             }
//         }
//         addafter("Condition Description")
//         {
//             field(HISShowInNotes1; Rec."HISShow in Notes")
//             {
//                 Description = 'KVS New';
//             }
//             group("HISManual Completion")
//             {
//                 Caption = 'Manual Completion';
//                 Description = 'KVS New';
//                 Visible = ShowManualCompletionFields;
//                 field(HISShowInNotes2; Rec."HISShow in Notes")
//                 {
//                     Description = 'KVS New';
//                 }
//             }
//         }
//     }

//     var
//         C_KVS_SubjectOptionsMsg: Label 'The following placeholders can be used in the email subject:\%1 = Workflow Code\%2 = Document Type\%3 = Document No.';
//         _KVSV_: Boolean;
//         ShowManualCompletionFields: Boolean;


//     //Unsupported feature: Code Modification on "SetVisibleElements(PROCEDURE 1118100002)".

//     //procedure SetVisibleElements();
//     //Parameters and return type have not been exported.
//     //>>>> ORIGINAL CODE:
//     //begin
//     /*
//     FrameDateMonitoringVisible := (Type = Type::"Date Monitoring");
//     FrameFieldExaminationVisible := (Type = Type::"Field Examination");
//     if Rec."Condition Code" <> '' then begin
//     #4..6
//     end;
//     FrameDocumentStorageVisible := (Type = Type::"Document Storage");
//     FrameDecisionVisible := (Type = Type::Decision);
//     */
//     //end;
//     //>>>> MODIFIED CODE:
//     //begin
//     /*
//     #1..9

//     // START KVS001.stw
//     ShowManualCompletionFields := Type = Type::"Manual Completion";
//     // STOP KVS001.stw
//     */
//     //end;
// }

#pragma implicitwith restore

