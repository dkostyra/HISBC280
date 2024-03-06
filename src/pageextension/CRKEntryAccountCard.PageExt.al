pageextension 50305 "HISCRK Entry Account Card" extends "CRK Entry Account Card"
{
    // ToDo : ECM FilePlan Integration
    //     // #1..28
    //     // ---------------------------------------------------------------
    //     // KUMAVISION AG  KVS
    //     // ---------------------------------------------------------------
    //     // No. Update  Date        Dev     ToDo         Description
    //     // ---------------------------------------------------------------
    //     // 001         2021-12-10  HHX24   1425         Add ECMBridge
    //     //
    //     // 000         2022-07-14  HHX24                Merged from NAV2016
    //     layout
    //     {
    //         addfirst(FactBoxes)
    //         {
    //             part(FilePlan; FilePlan)
    //             {
    //                 Caption = 'File Plan';
    //                 Description = 'KVS002 Visible TRUE';
    //                 Visible = true;
    //             }
    //         }
    //     }

    //     var
    //         "_ECM Global_": Boolean;
    //         GeneralLib: Codeunit "ECM Management";
    //         FilePlanActive: Boolean;
    //         QueryActive: Boolean;
    //         ECMBridge: Codeunit ECMBridge;

    //     //Unsupported feature: Code Modification on "OnAfterGetRecord".

    //     //trigger OnAfterGetRecord()
    //     //>>>> ORIGINAL CODE:
    //     //begin
    //     /*
    //     CalcFields("Account Group Authorization");
    //     CalcFields("Employee Authorization");
    //     CalcFields("Permission Group Authorization");
    //     ShowShortcutDimCode(Shortcutdimcode);
    //     */
    //     //end;
    //     //>>>> MODIFIED CODE:
    //     //begin
    //     /*
    //     #1..4

    //     //Start KVS001
    //     if FilePlanActive then
    //       CurrPage.FilePlan.PAGE.InitECMBridge(TableName,GetPosition(false),0,0,false,CurrPage.ObjectId);
    //     // Stop KVS001
    //     */
    //     //end;

    //     //Unsupported feature: Code Insertion on "OnNextRecord".

    //     //trigger OnNextRecord()
    //     //Parameters and return type have not been exported.
    //     //begin
    //     /*
    //     // Start KVS001
    //     Next(Steps);
    //     if FilePlanActive then begin
    //       CurrPage.FilePlan.PAGE.InitECMBridge(TableName,GetPosition(false),0,0,true,CurrPage.ObjectId);
    //       CurrPage.FilePlan.PAGE.ArchiveActionFileplan();
    //     end;
    //     exit(Steps);
    //     // Stop KVS001
    //     */
    //     //end;

    //     //Unsupported feature: Code Modification on "OnOpenPage".

    //     //trigger OnOpenPage()
    //     //>>>> ORIGINAL CODE:
    //     //begin
    //     /*
    //     //Returncode Warranty
    //     //1 no filter
    //     //2 Employee
    //     #4..36

    //     if Proof then
    //       if Rec.Get(TravelNo) then;
    //     */
    //     //end;
    //     //>>>> MODIFIED CODE:
    //     //begin
    //     /*
    //     #1..39

    //     // Start KVS001
    //     FilePlanActive := GeneralLib.ECMActive(ECMBridge.GetTableID(TableName),2);
    //     // Stopp KVS001
    //     */
    //     //end;
}
