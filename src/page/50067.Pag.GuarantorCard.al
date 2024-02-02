#pragma implicitwith disable
page 50067 "HISGuarantor Card"
{
    Caption = 'Guarantor Card';
    PageType = Card;
    SourceTable = HISGuarantor;

    layout
    {
        area(content)
        {
            group(General)
            {
                field("No."; Rec."No.")
                {

                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(xRec) then
                            CurrPage.Update;
                    end;
                }
                field(Name; Rec.Name) { }
                field("Insurance No."; Rec."Insurance No.") { }
                field("Credit Line"; Rec."Credit Line") { }
                field("Possible Types of Guarantee"; Rec."Possible Types of Guarantee") { }
                field(Conditions; Rec.Conditions) { }
                field("Request by"; Rec."Request by") { }
                field("Online Url"; Rec."Online Url") { }
                field("E-Mail"; Rec."E-Mail") { }
            }
            // part(QueryPart; HISHitlistByPart)
            // {
            //     Caption = 'Hitlist';
            //     Visible = QueryActive;
            // }
        }
        area(factboxes)
        {
            // ToDo :ECM File Plan Integration
            // part(FilePlan; HISFilePlan)
            // {
            //     Caption = 'File Plan';
            //     Description = 'KVS Visible TRUE';
            //     Visible = true;
            // }
            systempart(Control50014; Links)
            {
                Visible = false;
            }
            systempart(Control50013; Notes)
            {
            }
        }
    }

    actions
    {
    }

    // trigger OnAfterGetRecord()
    // begin
    //     if FilePlanActive then
    //         CurrPage.FilePlan.PAGE.InitECMBridge(Rec.TableName, Rec.GetPosition(false), 0, 0, false, CurrPage.ObjectId);
    //     // Start KVS002
    //     if QueryActive then
    //         CurrPage.QueryPart.PAGE.InitECMBridge(Rec.TableName, Rec.GetPosition(false), 0, CurrPage.ObjectId);
    //     // Stop KVS002
    // end;

    // trigger OnModifyRecord(): Boolean
    // begin
    //     // Start KVS002
    //     if QueryActive then begin
    //         CurrPage.QueryPart.PAGE.InitECMBridge(Rec.TableName, Rec.GetPosition(false), 0, CurrPage.ObjectId);
    //         CurrPage.QueryPart.PAGE.QueryAction;
    //     end;
    //     // Stop KVS002
    // end;

    // trigger OnNextRecord(Steps: Integer): Integer
    // begin
    //     Rec.Next(Steps);
    //     if FilePlanActive then begin
    //         CurrPage.FilePlan.PAGE.InitECMBridge(Rec.TableName, Rec.GetPosition(false), 0, 0, true, CurrPage.ObjectId);
    //         CurrPage.FilePlan.PAGE.ArchiveActionFileplan();
    //     end;
    //     // Start KVS002
    //     if QueryActive then begin
    //         CurrPage.QueryPart.PAGE.InitECMBridge(Rec.TableName, Rec.GetPosition(false), 0, CurrPage.ObjectId);
    //         CurrPage.QueryPart.PAGE.QueryAction();
    //     end;
    //     // Stop KVS002
    //     exit(Steps);
    // end;

    // trigger OnOpenPage()
    // var
    //     ECMManagementLoc: Codeunit "HISECM Management";
    // begin
    //     FilePlanActive := ECMManagementLoc.ECMActive(DATABASE::HISGuarantor, 2);
    //     QueryActive := ECMManagementLoc.ECMActive(DATABASE::HISGuarantor, 1);
    // end;

    var
        FilePlanActive: Boolean;
        QueryActive: Boolean;
}

#pragma implicitwith restore

