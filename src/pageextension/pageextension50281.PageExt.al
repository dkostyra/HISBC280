// ToDo : Missing Page "Person in Charge Cockpit List"
// pageextension 50281 HISpageextension50281 extends "Person in Charge Cockpit List"
// {
//     // #1..56
//     // 
//     // ---------------------------------------------------------------
//     // KUMAVISION
//     // ECMModule
//     // ---------------------------------------------------------------
//     // No. Date        Dev     ToDo         Description
//     // ---------------------------------------------------------------
//     // 001 2021-12-13  stw     1594         Implemented ECM Back Again
//     layout
//     {
//         addafter(Control5048768)
//         {
//             part(FilePlan; HISFilePlan)
//             {
//                 Caption = 'File Plan';
//                 Description = 'ECM';
//                 Visible = false;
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


//     //Unsupported feature: Code Insertion on "OnAfterGetCurrRecord".

//     //trigger OnAfterGetCurrRecord()
//     //begin
//     /*
//     // START ECM001.stw
//     if FilePlanActive then begin
//       CurrPage.FilePlan.PAGE.InitECMBridge(TableName,GetPosition(false),0,0,true,CurrPage.ObjectId);
//       CurrPage.FilePlan.PAGE.ArchiveActionFileplan();
//     end;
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
//     // Start kfw013.mbr
//     if not UserSetup.Get(UserId) then begin
//       UserSetup.Init;
//     #4..7
//     // start zpe-001.mkl
//     CallsVisible := ModuleMgtZPE.CallsVisible;
//     // stop zpe-001.mkl
//     */
//     //end;
//     //>>>> MODIFIED CODE:
//     //begin
//     /*
//     #1..10

//     // START ECM001.stw
//     FilePlanActive := ECMManagementLoc.ECMActive(DATABASE::Contact,2);
//     // STOP ECM001.stw
//     */
//     //end;
// }

