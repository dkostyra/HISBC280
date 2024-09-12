pageextension 50019 "HISGeneral Journal" extends "General Journal"
{
    actions
    {
        addafter("Insert Conv. LCY Rndg. Lines")
        {
            action(HISCSVImport)
            {
                ApplicationArea = All;
                Caption = 'CSV Import';
                Image = Import;

                trigger OnAction()
                var
                    OPPCSVPortLoc: Record "OPP CSV Port";
                begin
                    OPPCSVPortLoc.SetRange("Table Caption", Rec.TableCaption);
                    Page.Run(Page::"OPP CSV Port List", OPPCSVPortLoc);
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

                trigger OnAction()
                var
                    ExcelMappingHeader: Record "HISExcel Mapping Header";
                begin
                    ExcelMappingHeader.RunExcelDefinition(Page::"General Journal");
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
                    ImportTEAccountingLoc.SetGenJnlLineInfo(Rec."Journal Template Name", Rec."Journal Batch Name");
                    ImportTEAccountingLoc.Run();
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
                    ImportTEAccountingHLGLoc.SetGenJnlLineInfo(Rec."Journal Template Name", Rec."Journal Batch Name");
                    ImportTEAccountingHLGLoc.Run();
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
        addfirst(Category_Process)
        {
            actionref("HISExcel Export/Import_Promoted"; "HISExcel Export/Import")
            {
            }
        }
        addlast(Category_Process)
        {
            actionref(HISCSVImport_Promoted; HISCSVImport)
            {
            }
        }
    }
}