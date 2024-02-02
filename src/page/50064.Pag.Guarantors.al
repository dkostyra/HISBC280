#pragma implicitwith disable
page 50064 HISGuarantors
{
    Caption = 'Guarantors';
    CardPageID = "HISGuarantor Card";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = HISGuarantor;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.") { }
                field(Name; Rec.Name) { }
                field("Insurance No."; Rec."Insurance No.") { }
                field("Credit Line"; Rec."Credit Line") { }
                field("Possible Types of Guarantee"; Rec."Possible Types of Guarantee") { }
                field(Conditions; Rec.Conditions) { }
                field("Request by"; Rec."Request by") { }
                field("E-Mail"; Rec."E-Mail") { }
                field("Online Url"; Rec."Online Url") { }
            }
        }
        // ToDo : ECM File Plan Integration
        // area(factboxes)
        // {
        //     part(FilePlan; HISFilePlan)
        //     {
        //         Caption = 'File Plan';
        //         Description = 'KVS Visible TRUE';
        //         Visible = FilePlanActive;
        //     }
        //     systempart(Control50012; Notes)
        //     {
        //     }
        // }
    }

    actions
    {
    }

    // trigger OnAfterGetCurrRecord()
    // begin
    //     // Start KVS001
    //     if FilePlanActive then begin
    //         CurrPage.FilePlan.PAGE.InitECMBridge(Rec.TableName, Rec.GetPosition(false), 0, 0, true, CurrPage.ObjectId);
    //         CurrPage.FilePlan.PAGE.ArchiveActionFileplan();
    //     end;
    //     // Stop KVS001
    // end;

    trigger OnOpenPage()
    begin
        // Start KVS001
        //FilePlanActive := GeneralLib.ECMActive(ECMBridge.GetTableID(Rec.TableName), 2);
        // QueryActive := GeneralLib.ECMActive(ECMBridge.GetTableID(TABLENAME,1);
        // Stopp KVS001
    end;

    var
        _ECM_: Integer;
        //GeneralLib: Codeunit "ECM Management";
        FilePlanActive: Boolean;
        QueryActive: Boolean;
    //ECMBridge: Codeunit HISECMBridge;
}

#pragma implicitwith restore

