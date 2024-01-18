tableextension 50325 HIStableextension50325 extends "Org-Form/T"
{
    fields
    {

        //Unsupported feature: Property Modification (Data type) on ""Terminal Key"(Field 8014)".

        modify("If Terminal Key 1")
        {
            OptionCaption = ' ,Coming (B1),Leaving (B2),Errand (B3),Department (B4),Break (B5),Access (A0),Inquiry (A1),Info (A2),Orderbegin (F1),Orderend (F2),Parallel Begin (PC),Parallel End (QC),Collect Begin (FS),Collect End (FT),Finished (FZ),Quantity (FM),Finished + Quantity (FN/FX/FY),Scrap (FO),Parallel End + Quantity (RC)';

            //Unsupported feature: Property Modification (OptionString) on ""If Terminal Key 1"(Field 9010)".

        }
        modify("If Terminal Key 2")
        {
            OptionCaption = ' ,Coming (B1),Leaving (B2),Errand (B3),Department (B4),Break (B5),Access (A0),Inquiry (A1),Info (A2),Orderbegin (F1),Orderend (F2),Parallel Begin (PC),Parallel End (QC),Collect Begin (FS),Collect End (FT),Finished (FZ),Quantity (FM),Finished + Quantity (FN/FX/FY),Scrap (FO),Parallel End + Quantity (RC)';

            //Unsupported feature: Property Modification (OptionString) on ""If Terminal Key 2"(Field 9014)".

        }
        modify("If Terminal Key 3")
        {
            OptionCaption = ' ,Coming (B1),Leaving (B2),Errand (B3),Department (B4),Break (B5),Access (A0),Inquiry (A1),Info (A2),Orderbegin (F1),Orderend (F2),Parallel Begin (PC),Parallel End (QC),Collect Begin (FS),Collect End (FT),Finished (FZ),Quantity (FM),Finished + Quantity (FN/FX/FY),Scrap (FO),Parallel End + Quantity (RC)';

            //Unsupported feature: Property Modification (OptionString) on ""If Terminal Key 3"(Field 9018)".

        }
        modify("If Terminal Key 4")
        {
            OptionCaption = ' ,Coming (B1),Leaving (B2),Errand (B3),Department (B4),Break (B5),Access (A0),Inquiry (A1),Info (A2),Orderbegin (F1),Orderend (F2),Parallel Begin (PC),Parallel End (QC),Collect Begin (FS),Collect End (FT),Finished (FZ),Quantity (FM),Finished + Quantity (FN/FX/FY),Scrap (FO),Parallel End + Quantity (RC)';

            //Unsupported feature: Property Modification (OptionString) on ""If Terminal Key 4"(Field 9022)".

        }
        modify("If Terminal Key 5")
        {
            OptionCaption = ' ,Coming (B1),Leaving (B2),Errand (B3),Department (B4),Break (B5),Access (A0),Inquiry (A1),Info (A2),Orderbegin (F1),Orderend (F2),Parallel Begin (PC),Parallel End (QC),Collect Begin (FS),Collect End (FT),Finished (FZ),Quantity (FM),Finished + Quantity (FN/FX/FY),Scrap (FO),Parallel End + Quantity (RC)';

            //Unsupported feature: Property Modification (OptionString) on ""If Terminal Key 5"(Field 9026)".

        }
        field(9030; "HISIf Terminal Key 6"; Option)
        {
            Caption = 'If Terminal Key 6';
            OptionCaption = ' ,Coming (B1),Leaving (B2),Errand (B3),Department (B4),Break (B5),Access (A0),Inquiry (A1),Info (A2),Orderbegin (F1),Orderend (F2),Parallel Begin (PC),Parallel End (QC),Collect Begin (FS),Collect End (FT),Finished (FZ),Quantity (FM),Finished + Quantity (FN/FX/FY),Scrap (FO),Parallel End + Quantity (RC)';
            OptionMembers = " ","Coming (B1)","Leaving (B2)","Errand (B3)","Department (B4)","Break (B5)","Access (A0)","Inquiry (A1)","Info (A2)","Orderbegin (F1)","Orderend (F2)","Parallel Begin (PC)","Parallel End (QC)","Collect Begin (FS)","Collect End (FT)","Finished (FZ)","Quantity (FM)","Finished + Quantity (FN/FX/FY)","Scrap (FO)","Parallel End + Quantity (RC)";
        }
        field(9031; "HISComp. Operator 6"; Option)
        {
            Caption = 'Comp. Operator 6';
            OptionCaption = ' ,equal,unequal,smaller,smaller/equal,greater,greater/equal';
            OptionMembers = " ",equal,unequal,smaller,"smaller/equal",greater,"greater/equal";
        }
        field(9032; "HISComp. Clocking 6"; Time)
        {
            Caption = 'Comp. Clocking 6';
        }
        field(9033; "HISThen Reference 6"; Code[1])
        {
            Caption = 'Then Reference 6';
            CharAllowed = 'VVFFvvff';
        }
        field(9034; "HISIf Terminal Key 7"; Option)
        {
            Caption = 'If Terminal Key 7';
            OptionCaption = ' ,Coming (B1),Leaving (B2),Errand (B3),Department (B4),Break (B5),Access (A0),Inquiry (A1),Info (A2),Orderbegin (F1),Orderend (F2),Parallel Begin (PC),Parallel End (QC),Collect Begin (FS),Collect End (FT),Finished (FZ),Quantity (FM),Finished + Quantity (FN/FX/FY),Scrap (FO),Parallel End + Quantity (RC)';
            OptionMembers = " ","Coming (B1)","Leaving (B2)","Errand (B3)","Department (B4)","Break (B5)","Access (A0)","Inquiry (A1)","Info (A2)","Orderbegin (F1)","Orderend (F2)","Parallel Begin (PC)","Parallel End (QC)","Collect Begin (FS)","Collect End (FT)","Finished (FZ)","Quantity (FM)","Finished + Quantity (FN/FX/FY)","Scrap (FO)","Parallel End + Quantity (RC)";
        }
        field(9035; "HISComp. Operator 7"; Option)
        {
            Caption = 'Comp. Operator 7';
            OptionCaption = ' ,equal,unequal,smaller,smaller/equal,greater,greater/equal';
            OptionMembers = " ",equal,unequal,smaller,"smaller/equal",greater,"greater/equal";
        }
        field(9036; "HISComp. Clocking 7"; Time)
        {
            Caption = 'Comp. Clocking 7';
        }
        field(9037; "HISThen Reference 7"; Code[1])
        {
            Caption = 'Then Reference 7';
            CharAllowed = 'VVFFvvff';
        }
        field(9038; "HISIf Terminal Key 8"; Option)
        {
            Caption = 'If Terminal Key 8';
            OptionCaption = ' ,Coming (B1),Leaving (B2),Errand (B3),Department (B4),Break (B5),Access (A0),Inquiry (A1),Info (A2),Orderbegin (F1),Orderend (F2),Parallel Begin (PC),Parallel End (QC),Collect Begin (FS),Collect End (FT),Finished (FZ),Quantity (FM),Finished + Quantity (FN/FX/FY),Scrap (FO),Parallel End + Quantity (RC)';
            OptionMembers = " ","Coming (B1)","Leaving (B2)","Errand (B3)","Department (B4)","Break (B5)","Access (A0)","Inquiry (A1)","Info (A2)","Orderbegin (F1)","Orderend (F2)","Parallel Begin (PC)","Parallel End (QC)","Collect Begin (FS)","Collect End (FT)","Finished (FZ)","Quantity (FM)","Finished + Quantity (FN/FX/FY)","Scrap (FO)","Parallel End + Quantity (RC)";
        }
        field(9039; "HISComp. Operator 8"; Option)
        {
            Caption = 'Comp. Operator 8';
            OptionCaption = ' ,equal,unequal,smaller,smaller/equal,greater,greater/equal';
            OptionMembers = " ",equal,unequal,smaller,"smaller/equal",greater,"greater/equal";
        }
        field(9040; "HISComp. Clocking 8"; Time)
        {
            Caption = 'Comp. Clocking 8';
        }
        field(9041; "HISThen Reference 8"; Code[1])
        {
            Caption = 'Then Reference 8';
            CharAllowed = 'VVFFvvff';
        }
    }


    //Unsupported feature: Code Modification on "OnDelete".

    //trigger OnDelete()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    case Rec."Org-Form Type" of
      0:
        begin
    #4..168
          if GrEmployee.Find('-') then begin
            Error(TgError001,GrEmployee.TableCaption,GrEmployee."No.");
          end;
          GrAccessGroupLine.Reset;
          GrAccessGroupLine.SetRange(GrAccessGroupLine."Access Group No.",Rec."Org-Form Code");
          if GrAccessGroupLine.Find('-') then begin
            Error(TgError001,GrAccessGroupLine.TableCaption,GrAccessGroupLine."Access Group No.");
          end;
        end;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..171
          GrAccessGroupLineOF.Reset;
          GrAccessGroupLineOF.SetRange(GrAccessGroupLineOF."Access Group No.",Rec."Org-Form Code");
          if GrAccessGroupLineOF.Find('-') then begin
            Error(TgError001,GrAccessGroupLineOF.TableCaption,GrAccessGroupLineOF."Access Group No.");
    #176..178
    */
    //end;

    var
        GrAccessGroupLineOF: Record "Access Group Line Org-Form/T";
}

