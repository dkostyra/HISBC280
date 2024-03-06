#pragma implicitwith disable
pageextension 50636 "HISCDC Document Capture Setup" extends "CDC Document Capture Setup"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-23  stw                  MultiLine Recognition:
    //                                       Group added: KUMA-DC
    //                                       Action added: ImportMultilineExamples
    // 002 2022-02-21  TEN     1622         Fields added:
    //                                       - 50000 "Fieldmapping Guar. Cust."
    //                                       - 50001 "Fieldmapping Guar. Vend."
    layout
    {
        addafter(Numbering)
        {
            group("HISKUMA-DC")
            {
                Caption = 'KUMA-DC';
                Description = 'KVS New';
                field("HISMulti-Line Recognition Mode"; Rec."HISMulti-Line Recognition Mode")
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                }
                field("HISFieldmapping Guar. Cust."; Rec."HISFieldmapping Guar. Cust.")
                {
                    ApplicationArea = All;
                    Description = 'KVS';
                }
                field("HISFieldmapping Guar. Vend."; Rec."HISFieldmapping Guar. Vend.")
                {
                    ApplicationArea = All;
                    Description = 'KVS';
                }
            }
        }
    }
    // actions
    // {
    //     addafter(ImportClientAddIns)
    //     {
    //         action(HISImportMultilineExample)
    //         {
    //             Caption = 'Import Examples for multiline recognition';
    //             Description = 'KVS New';
    //             Image = ImportCodes;

    //             trigger OnAction()
    //             var
    //                 KDCMultilineRecognitionLibLoc: Codeunit "KDC Multiline Recognition Lib";
    //             begin
    //                 // START KVS001.stw
    //                 KDCMultilineRecognitionLibLoc.ImportWizardExamplesForDCSetup(Rec);
    //                 // STOP KVS001.stw
    //             end;
    //         }
    //     }
    // }
}

#pragma implicitwith restore
