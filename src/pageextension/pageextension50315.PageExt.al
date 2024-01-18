pageextension 50315 HISpageextension50315 extends "CRK Splittings"
{
    var
        NewRecordForbiddenForPostedAccountsTxt: Label 'No new splittings can be entered for a posted account.';


        //Unsupported feature: Code Modification on "OnNewRecord".

        //trigger OnNewRecord(BelowxRec: Boolean)
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //Initialisieren
        if TELine.Get("Account No.","Part Account No.","Line No.") then begin
          "Job No./Customer" := TELine."Job No./Customer";
          "Job Task" := TELine."Job Task Code";
          "Shortcut Dimension 1 Code" := TELine."Shortcut Dimension 1 Code";
          "Shortcut Dimension 2 Code" := TELine."Shortcut Dimension 2 Code";
          "G/L Account" := TELine."G/L Account";
          "Post Type" := TELine."Post Type";
          "Gen. Business Posting Group" := TELine."Business Posting Group";
          "VAT Business Posting Group" := TELine."VAT Business Posting Group";
          "Gen. Product Posting Group" := TELine."Product Posting Group";
          "VAT Product Posting Group" := TELine."VAT Product Posting Group";
          //Dimensionen 3-8
          TEDim.GetDimByNumber(3,Dimension3,"Table No.","Account No.","Part Account No.","Line No.");
          TEDim.GetDimByNumber(4,Dimension4,"Table No.","Account No.","Part Account No.","Line No.");
          TEDim.GetDimByNumber(5,Dimension5,"Table No.","Account No.","Part Account No.","Line No.");
          TEDim.GetDimByNumber(6,Dimension6,"Table No.","Account No.","Part Account No.","Line No.");
          TEDim.GetDimByNumber(7,Dimension7,"Table No.","Account No.","Part Account No.","Line No.");
          TEDim.GetDimByNumber(8,Dimension8,"Table No.","Account No.","Part Account No.","Line No.");
        end else begin
          if TEPartAccount.Get("Account No.","Part Account No.") then begin
            "Job No./Customer" := TEPartAccount."Job No./Customer";
            "Job Task" := TEPartAccount."Job Task Code";
            "Shortcut Dimension 1 Code" := TEPartAccount."Shortcut Dimension 1 Code";
            "Shortcut Dimension 2 Code" := TEPartAccount."Shortcut Dimension 2 Code";
            //Dimensionen 3-8
            TEDim.GetDimByNumber(3,Dimension3,"Table No.","Account No.","Part Account No.",0);
            TEDim.GetDimByNumber(4,Dimension4,"Table No.","Account No.","Part Account No.",0);
            TEDim.GetDimByNumber(5,Dimension5,"Table No.","Account No.","Part Account No.",0);
            TEDim.GetDimByNumber(6,Dimension6,"Table No.","Account No.","Part Account No.",0);
            TEDim.GetDimByNumber(7,Dimension7,"Table No.","Account No.","Part Account No.",0);
            TEDim.GetDimByNumber(8,Dimension8,"Table No.","Account No.","Part Account No.",0);
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if GetFilter("Table No.") in ['5050264','5050265','5050266'] then begin
          Message(NewRecordForbiddenForPostedAccountsTxt);
          exit;
        end;

        #1..4
        #7..12

          "Dimension Set ID" := TELine."Dimension Set ID";
          "Shortcut Dimension 1 Code" := TELine."Shortcut Dimension 1 Code";
          "Shortcut Dimension 2 Code" := TELine."Shortcut Dimension 2 Code";
          Rec.ShowShortcutDimCode(ShortcutDimCode);
          Dimension3 := ShortcutDimCode[3];
          Dimension4 := ShortcutDimCode[4];
          Dimension5 := ShortcutDimCode[5];
          Dimension6 := ShortcutDimCode[6];
          Dimension7 := ShortcutDimCode[7];
          Dimension8 := ShortcutDimCode[8];
        #20..23

            "Dimension Set ID" := TEPartAccount."Dimension Set ID";
            "Shortcut Dimension 1 Code" := TEPartAccount."Shortcut Dimension 1 Code";
            "Shortcut Dimension 2 Code" := TEPartAccount."Shortcut Dimension 2 Code";
            Rec.ShowShortcutDimCode(ShortcutDimCode);
            Dimension3 := ShortcutDimCode[3];
            Dimension4 := ShortcutDimCode[4];
            Dimension5 := ShortcutDimCode[5];
            Dimension6 := ShortcutDimCode[6];
            Dimension7 := ShortcutDimCode[7];
            Dimension8 := ShortcutDimCode[8];
          end;
        end;
        */
        //end;
}

