#pragma implicitwith disable
pageextension 50208 "HISKVSPSAEvaluation Template" extends "KVSPSAEvaluation Template"
{
    // #1..14
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-26  stw     74           Field "Totaling": lookup for new options Commitment, RcvdNotInv, NotInvRess
    //                         1210         new field: 50610 Addition Type (Option)
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS086  2020-05-27  DAKO                 New Field "Show in Job Evaluation"
    layout
    {
        //Unsupported feature: Code Modification on "Totaling(Control 5025862).OnLookup".

        //trigger OnLookup(var Text: Text): Boolean
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if "Totaling Type" = "Totaling Type"::Account then begin
          case "Source Table" of
            "Source Table"::"G/L Entry":
        #4..8
                  Text := GLAccList.GetSelectionFilter;
                exit(true);
              end;
            "Source Table"::"Job Entry","Source Table"::"Job Account Entry":
              begin
                JobAccList.LookupMode(true);
                if not (JobAccList.RunModal = ACTION::LookupOK) then
        #16..30
          end;
        end;
        exit(false);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..11
            "Source Table"::"Job Entry","Source Table"::"Job Account Entry",
            // START KVS001.stw
            "Source Table"::Commitment,"Source Table"::RcvdNotInv,"Source Table"::NotInvRess:
            // STOP KVS001.stw
        #13..33
        */
        //end;
        addafter(PrintDescription)
        {
            field("HISAddition Type"; Rec."HISAddition Type")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
        }
        addafter(Show)
        {
            field("HISShow in Job Evaluation"; Rec."HISShow in Job Evaluation")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
        }
    }
}

#pragma implicitwith restore
