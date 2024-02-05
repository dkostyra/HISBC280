#pragma implicitwith disable
pageextension 50019 HISpageextension50019 extends "General Journal"
{
    // #1..42
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-08  stw     207          Action added: HR Works
    //                         1304         Action added: CSV Import
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS153  2020-11-19  DAKO    HIS153       New Action for HRWorks Import HLG
    // 002 HIS200  2021-02-04  DAKO    HIS200       New Action for X2Excel Import/Export
    actions
    {
        addafter("Insert Conv. LCY Rndg. Lines")
        {
            action(HISCSVImport)
            {
                ApplicationArea = All;
                Caption = 'CSV Import';
                Description = 'KVS New';
                Image = Import;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;

                trigger OnAction()
                var
                    OPPCSVPortLoc: Record "OPP CSV Port";
                begin
                    // START KVS001.stw
                    OPPCSVPortLoc.SetRange("Table Caption", Rec.TableCaption);
                    Page.Run(Page::"OPP CSV Port List", OPPCSVPortLoc);
                    // STOP KVS001.stw
                end;
            }
        }
        addafter(ImportPayrollTransactions)
        {
            action("HISExcel Export/Import")
            {
                ApplicationArea = All;
                Caption = 'Excel Import/Export';
                Image = Excel;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    irExcelMapHeader: Record "HISExcel Mapping Header";
                    iExcelMapList: Page "HISExcel Mapping List";
                    TextErrExcelMap: Label 'No Excel Import/Export Definition found';
                begin
                    // HIS200.DAKO++
                    irExcelMapHeader.FilterGroup(2);
                    irExcelMapHeader.SetRange("Page ID", Page::"General Journal");
                    irExcelMapHeader.SetRange(Status, irExcelMapHeader.Status::Released);
                    irExcelMapHeader.FilterGroup(0);
                    if not irExcelMapHeader.FindFirst() then
                        Error(TextErrExcelMap);
                    iExcelMapList.SetTableView(irExcelMapHeader);
                    iExcelMapList.RunModal();
                    // HIS200.DAKO--
                end;
            }
            action("HISHR Works Import")
            {
                ApplicationArea = All;
                Caption = 'HR Works Import';
                Image = Import;

                trigger OnAction()
                var
                    ImportTEAccountingLoc: XmlPort "HISImport TE Accounting";
                begin
                    // START KVS001.stw
                    ImportTEAccountingLoc.SetGenJnlLineInfo(Rec."Journal Template Name", Rec."Journal Batch Name");
                    ImportTEAccountingLoc.Run();
                    // STOP KVS001.stw
                end;
            }
            action("HISHR Works Import HLG")
            {
                ApplicationArea = All;
                Caption = 'HR Works Import HLG';
                Image = Import;

                trigger OnAction()
                var
                    ImportTEAccountingHLGLoc: XmlPort "HISImport TE Accounting HLG";
                begin
                    // HIS153.DAKO++
                    ImportTEAccountingHLGLoc.SetGenJnlLineInfo(Rec."Journal Template Name", Rec."Journal Batch Name");
                    ImportTEAccountingHLGLoc.Run();
                    // HIS153.DAKO--
                end;
            }
        }
        addafter("Page")
        {
            group("HISCash Pool")
            {
                Caption = 'Cash Pool';
                action("HISCash Pool Account Mapping")
                {
                    ApplicationArea = All;
                    Caption = 'Cash Pool Account Mapping';
                    Image = MapAccounts;
                    RunObject = page "CashPool G/L Account Mapping";
                }
                action("HISCalculate Cash Pool")
                {
                    ApplicationArea = All;
                    Caption = 'Calculate Cash Pool';
                    Image = CalculateBalanceAccount;

                    trigger OnAction()
                    var
                        rpCashPool: Report "HISCalculate CashPool";
                    begin
                        rpCashPool.SetJnlTemplateBatch(Rec."Journal Template Name", Rec."Journal Batch Name");
                        rpCashPool.RunModal();
                    end;
                }
            }
        }
    }
}

#pragma implicitwith restore
