table 5056449 "HISKey Reference/T"
{
    Caption = 'Key Reference';
    Description = 'GrKeyRef';

    fields
    {
        field(1; "No."; Code[10])
        {
            Caption = 'No.';
            NotBlank = true;
        }
        field(2; Description; Text[80])
        {
            Caption = 'Description';
        }
        field(3; "Description 2"; Text[10])
        {
            Caption = 'Description 2';
        }
        field(100; "If Terminal Key 1"; Option)
        {
            Caption = 'If Terminal Key 1';
            OptionCaption = ' ,Coming (B1),Leaving (B2),Errand (B3),Department (B4),Break (B5),Access (A0),Inquiry (A1),Info (A2),Orderbegin (F1),Orderend (F2),Parallel Begin (PC),Parallel End (QC),13,14,15,Amount (FM),17,Scrap (FO)';
            OptionMembers = " ","Coming (B1)","Leaving (B2)","Errand (B3)","Department (B4)","Break (B5)","Access (A0)","Inquiry (A1)","Info (A2)","Orderbegin (F1)","Orderend (F2)","Parallel Begin (PC)","Parallel End (QC)","13","14","15","Amount (FM)","17","Scrap (FO)","Parallel End + Amount (RC)";
        }
        field(101; "Comp. Operator 1"; Option)
        {
            Caption = 'Comp. Operator 1';
            OptionCaption = ' ,equal,unequal,smaller,smaller/equal,greater,greater/equal';
            OptionMembers = " ",equal,unequal,smaller,"smaller/equal",greater,"greater/equal";
        }
        field(102; "Comp. Clocking 1"; Time)
        {
            Caption = 'Comp. Clocking 1';
        }
        field(103; "Then Reference 1"; Code[1])
        {
            Caption = 'Then Reference 1';
            CharAllowed = 'VVFFvvff';
        }
        field(110; "If Terminal Key 2"; Option)
        {
            Caption = 'If Terminal Key 2';
            OptionCaption = ' ,Coming (B1),Leaving (B2),Errand (B3),Department (B4),Break (B5),Access (A0),Inquiry (A1),Info (A2),Orderbegin (F1),Orderend (F2),Parallel Begin (PC),Parallel End (QC),13,14,15,Amount (FM),17,Scrap (FO)';
            OptionMembers = " ","Coming (B1)","Leaving (B2)","Errand (B3)","Department (B4)","Break (B5)","Access (A0)","Inquiry (A1)","Info (A2)","Orderbegin (F1)","Orderend (F2)","Parallel Begin (PC)","Parallel End (QC)","13","14","15","Amount (FM)","17","Scrap (FO)","Parallel End + Amount (RC)";
        }
        field(111; "Comp. Operator 2"; Option)
        {
            Caption = 'Comp. Operator 2';
            OptionCaption = ' ,equal,unequal,smaller,smaller/equal,greater,greater/equal';
            OptionMembers = " ",equal,unequal,smaller,"smaller/equal",greater,"greater/equal";
        }
        field(112; "Comp. Clocking 2"; Time)
        {
            Caption = 'Comp. Clocking 2';
        }
        field(113; "Then Reference 2"; Code[1])
        {
            Caption = 'Then Reference 2';
            CharAllowed = 'VVFFvvff';
        }
        field(120; "If Terminal Key 3"; Option)
        {
            Caption = 'If Terminal Key 3';
            OptionCaption = ' ,Coming (B1),Leaving (B2),Errand (B3),Department (B4),Break (B5),Access (A0),Inquiry (A1),Info (A2),Orderbegin (F1),Orderend (F2),Parallel Begin (PC),Parallel End (QC),13,14,15,Amount (FM),17,Scrap (FO)';
            OptionMembers = " ","Coming (B1)","Leaving (B2)","Errand (B3)","Department (B4)","Break (B5)","Access (A0)","Inquiry (A1)","Info (A2)","Orderbegin (F1)","Orderend (F2)","Parallel Begin (PC)","Parallel End (QC)","13","14","15","Amount (FM)","17","Scrap (FO)","Parallel End + Amount (RC)";
        }
        field(121; "Comp. Operator 3"; Option)
        {
            Caption = 'Comp. Operator 3';
            OptionCaption = ' ,equal,unequal,smaller,smaller/equal,greater,greater/equal';
            OptionMembers = " ",equal,unequal,smaller,"smaller/equal",greater,"greater/equal";
        }
        field(122; "Comp. Clocking 3"; Time)
        {
            Caption = 'Comp. Clocking 3';
        }
        field(123; "Then Reference 3"; Code[1])
        {
            Caption = 'Then Reference 3';
            CharAllowed = 'VVFFvvff';
        }
        field(130; "If Terminal Key 4"; Option)
        {
            Caption = 'If Terminal Key 4';
            OptionCaption = ' ,Coming (B1),Leaving (B2),Errand (B3),Department (B4),Break (B5),Access (A0),Inquiry (A1),Info (A2),Orderbegin (F1),Orderend (F2),Parallel Begin (PC),Parallel End (QC),13,14,15,Amount (FM),17,Scrap (FO)';
            OptionMembers = " ","Coming (B1)","Leaving (B2)","Errand (B3)","Department (B4)","Break (B5)","Access (A0)","Inquiry (A1)","Info (A2)","Orderbegin (F1)","Orderend (F2)","Parallel Begin (PC)","Parallel End (QC)","13","14","15","Amount (FM)","17","Scrap (FO)","Parallel End + Amount (RC)";
        }
        field(131; "Comp. Operator 4"; Option)
        {
            Caption = 'Comp. Operator 4';
            OptionCaption = ' ,equal,unequal,smaller,smaller/equal,greater,greater/equal';
            OptionMembers = " ",equal,unequal,smaller,"smaller/equal",greater,"greater/equal";
        }
        field(132; "Comp. Clocking 4"; Time)
        {
            Caption = 'Comp. Clocking 4';
        }
        field(133; "Then Reference 4"; Code[1])
        {
            Caption = 'Then Reference 4';
            CharAllowed = 'VVFFvvff';
        }
        field(140; "If Terminal Key 5"; Option)
        {
            Caption = 'If Terminal Key 5';
            OptionCaption = ' ,Coming (B1),Leaving (B2),Errand (B3),Department (B4),Break (B5),Access (A0),Inquiry (A1),Info (A2),Orderbegin (F1),Orderend (F2),Parallel Begin (PC),Parallel End (QC),13,14,15,Amount (FM),17,Scrap (FO)';
            OptionMembers = " ","Coming (B1)","Leaving (B2)","Errand (B3)","Department (B4)","Break (B5)","Access (A0)","Inquiry (A1)","Info (A2)","Orderbegin (F1)","Orderend (F2)","Parallel Begin (PC)","Parallel End (QC)","13","14","15","Amount (FM)","17","Scrap (FO)";
        }
        field(141; "Comp. Operator 5"; Option)
        {
            Caption = 'Comp. Operator 5';
            OptionCaption = ' ,equal,unequal,smaller,smaller/equal,greater,greater/equal';
            OptionMembers = " ",equal,unequal,smaller,"smaller/equal",greater,"greater/equal";
        }
        field(142; "Comp. Clocking 5"; Time)
        {
            Caption = 'Comp. Clocking 5';
        }
        field(143; "Then Reference 5"; Code[1])
        {
            Caption = 'Then Reference 5';
            CharAllowed = 'VVFFvvff';
        }
        field(150; "If Terminal Key 6"; Option)
        {
            Caption = 'If Terminal Key 6';
            OptionCaption = ' ,Kommen (B1),Gehen (B2),Dienstgang (B3),Kostenstelle (B4),Pause (B5),Zugang (A0),Abfrage (A1),Info (A2),Auftragsbeginn (F1),Auftragsende (F2),Parallel Beginn (PC),Parallel Ende (QC),Sammel Beginn (FS),Sammel Ende (FT),Beendet (FZ),Menge (FM),Beendet + Menge (FN/FX/FY),Ausschuss (FO),Parallel Ende + Menge (RC)';
            OptionMembers = " ","Coming (B1)","Leaving (B2)","Errand (B3)","Department (B4)","Break (B5)","Access (A0)","Inquiry (A1)","Info (A2)","Orderbegin (F1)","Orderend (F2)","Parallel Begin (PC)","Parallel End (QC)","Collect Begin (FS)","Collect End (FT)","Finished (FZ)","Quantity (FM)","Finished + Quantity (FN/FX/FY)","Scrap (FO)","Parallel End + Quantity (RC)";
        }
        field(151; "Comp. Operator 6"; Option)
        {
            Caption = 'Comp. Operator 6';
            OptionCaption = ' ,equal,unequal,smaller,smaller/equal,greater,greater/equal';
            OptionMembers = " ",equal,unequal,smaller,"smaller/equal",greater,"greater/equal";
        }
        field(152; "Comp. Clocking 6"; Time)
        {
            Caption = 'Comp. Clocking 6';
        }
        field(153; "Then Reference 6"; Code[1])
        {
            Caption = 'Then Reference 6';
            CharAllowed = 'VVFFvvff';
        }
        field(160; "If Terminal Key 7"; Option)
        {
            Caption = 'If Terminal Key 7';
            OptionCaption = ' ,Kommen (B1),Gehen (B2),Dienstgang (B3),Kostenstelle (B4),Pause (B5),Zugang (A0),Abfrage (A1),Info (A2),Auftragsbeginn (F1),Auftragsende (F2),Parallel Beginn (PC),Parallel Ende (QC),Sammel Beginn (FS),Sammel Ende (FT),Beendet (FZ),Menge (FM),Beendet + Menge (FN/FX/FY),Ausschuss (FO),Parallel Ende + Menge (RC)';
            OptionMembers = " ","Coming (B1)","Leaving (B2)","Errand (B3)","Department (B4)","Break (B5)","Access (A0)","Inquiry (A1)","Info (A2)","Orderbegin (F1)","Orderend (F2)","Parallel Begin (PC)","Parallel End (QC)","Collect Begin (FS)","Collect End (FT)","Finished (FZ)","Quantity (FM)","Finished + Quantity (FN/FX/FY)","Scrap (FO)","Parallel End + Quantity (RC)";
        }
        field(161; "Comp. Operator 7"; Option)
        {
            Caption = 'Comp. Operator 7';
            OptionCaption = ' ,equal,unequal,smaller,smaller/equal,greater,greater/equal';
            OptionMembers = " ",equal,unequal,smaller,"smaller/equal",greater,"greater/equal";
        }
        field(162; "Comp. Clocking 7"; Time)
        {
            Caption = 'Comp. Clocking 7';
        }
        field(163; "Then Reference 7"; Code[1])
        {
            Caption = 'Then Reference 7';
            CharAllowed = 'VVFFvvff';
        }
        field(170; "If Terminal Key 8"; Option)
        {
            Caption = 'If Terminal Key 8';
            OptionCaption = ' ,Kommen (B1),Gehen (B2),Dienstgang (B3),Kostenstelle (B4),Pause (B5),Zugang (A0),Abfrage (A1),Info (A2),Auftragsbeginn (F1),Auftragsende (F2),Parallel Beginn (PC),Parallel Ende (QC),Sammel Beginn (FS),Sammel Ende (FT),Beendet (FZ),Menge (FM),Beendet + Menge (FN/FX/FY),Ausschuss (FO),Parallel Ende + Menge (RC)';
            OptionMembers = " ","Coming (B1)","Leaving (B2)","Errand (B3)","Department (B4)","Break (B5)","Access (A0)","Inquiry (A1)","Info (A2)","Orderbegin (F1)","Orderend (F2)","Parallel Begin (PC)","Parallel End (QC)","Collect Begin (FS)","Collect End (FT)","Finished (FZ)","Quantity (FM)","Finished + Quantity (FN/FX/FY)","Scrap (FO)","Parallel End + Quantity (RC)";
        }
        field(171; "Comp. Operator 8"; Option)
        {
            Caption = 'Comp. Operator 8';
            OptionCaption = ' ,equal,unequal,smaller,smaller/equal,greater,greater/equal';
            OptionMembers = " ",equal,unequal,smaller,"smaller/equal",greater,"greater/equal";
        }
        field(172; "Comp. Clocking 8"; Time)
        {
            Caption = 'Comp. Clocking 8';
        }
        field(173; "Then Reference 8"; Code[1])
        {
            Caption = 'Then Reference 8';
            CharAllowed = 'VVFFvvff';
        }
        field(200; "Com/L.auto.if Com/prev.greater"; Time)
        {
            Caption = 'Com/L.auto.if Com/prev.greater';
        }
        field(205; "Com/Leave auto.Break Distance"; Integer)
        {
            Caption = 'Com/Leave auto.Break Distance';
        }
        field(210; "Le.to Prev.if Com/prev.greater"; Time)
        {
            Caption = 'Le.to Prev.if Com/prev.greater';
        }
        field(215; "Ref. auto. by Day Object"; Boolean)
        {
            Caption = 'Ref. auto. by Day Object';
        }
        field(220; "Ref. auto.Com/L.prev./follow."; Boolean)
        {
            Caption = 'Ref. auto.Com/L.prev./follow.';
        }
        field(225; "Ref. auto. Break Bef./Follow."; Boolean)
        {
            Caption = 'Ref. auto. Break Bef./Follow.';
        }
        field(230; "Ref. Com/Leav.Prev.Day Limit"; Time)
        {
            Caption = 'Ref. Com/Leav.Prev.Day Limit';
        }
        field(235; "Ref. Com/Leav.Follow.Day Limit"; Time)
        {
            Caption = 'Ref. Com/Leav.Follow.Day Limit';
        }
        field(240; "Ref. Break Prev. Day Limit"; Time)
        {
            Caption = 'Ref. Break Prev. Day Limit';
        }
        field(245; "Ref. Break Follow. Day Limit"; Time)
        {
            Caption = 'Ref. Break Follow. Day Limit';
        }
        field(300; "DObj. Com/Day bef.Tolerance"; Integer)
        {
            Caption = 'DObj. Com/Day bef.Tolerance';
        }
        field(305; "DObj. Com/Day foll.Tolerance"; Integer)
        {
            Caption = 'DObj. Com/Day foll.Tolerance';
        }
        field(310; "DObj. Leave/Day bef.Tolerance"; Integer)
        {
            Caption = 'DObj. Leave/Day bef.Tolerance';
        }
        field(315; "DObj. Leave/Day foll.Tolerance"; Integer)
        {
            Caption = 'DObj. Leave/Day foll.Tolerance';
        }
        field(350; "Ref. auto.Dept/L.prev./follow."; Boolean)
        {
            Caption = 'Ref. auto.Dept/L.prev./follow.';
        }
        field(355; "Ref. Dept.Prev.Day Limit"; Time)
        {
            Caption = 'Ref. Dept.Prev.Day Limit';
        }
        field(360; "Ref. Dept.Follow.Day Limit"; Time)
        {
            Caption = 'Ref. Dept.Follow.Day Limit';
        }
        field(365; "Ref. Break Follow. Round/Min"; Integer)
        {
            Caption = 'Ref. Break Follow. Round/Min';
        }
        field(370; "And dist. last Leav. smaller"; Integer)
        {
            Caption = 'And distance last Leaving smaller';
        }
        field(375; "Ref. Coming Day following"; Option)
        {
            Caption = 'Ref. Coming Day following';
            OptionCaption = ' ,always Day following,only Day following if Leaving on Day following';
            OptionMembers = " ","always Day following","only Day following if Leaving on Day following";
        }
        field(380; "Coming-Limit for Nightshift"; Time)
        {
            Caption = 'Coming-Limit for Nightshift';
        }
        field(385; "Ref. auto. Access Bef./Follow."; Boolean)
        {
            Caption = 'Ref. auto. Access Bef./Follow.';
        }
        field(390; "Coming Day before w/o equal"; Boolean)
        {
            Caption = 'Coming Day before w/o equal';
        }
        field(395; "Errand Day before w/o equal"; Boolean)
        {
            Caption = 'Errand Day before w/o equal';
        }
        field(400; "Dept. Day before w/o equal"; Boolean)
        {
            Caption = 'Dept. Day before w/o equal';
        }
        field(405; "Break Day before w/o equal"; Boolean)
        {
            Caption = 'Break Day before w/o equal';
        }
        field(410; "Access Day before w/o equal"; Boolean)
        {
            Caption = 'Access Day before w/o equal';
        }
        field(415; "Info Day before w/o equal"; Boolean)
        {
            Caption = 'Info Day before w/o equal';
        }
        field(420; "Order Day before w/o equal"; Boolean)
        {
            Caption = 'Order Day before w/o equal';
        }
        field(425; "O-PAR Beg.Day before w/o equal"; Boolean)
        {
            Caption = 'O-PAR Beg.Day before w/o equal';
        }
        field(430; "O-PAR End.Day before w/o equal"; Boolean)
        {
            Caption = 'O-PAR End.Day before w/o equal';
        }
        field(9990; RecordDateModify; Date)
        {
            Caption = 'RecordDateModify';
            Editable = false;
        }
        field(9991; RecordTimeModify; Time)
        {
            Caption = 'RecordTimeModify';
            Editable = false;
        }
        field(9992; RecordUserNoModify; Code[50])
        {
            Caption = 'RecordUserNoModify';
            Editable = false;
            TableRelation = "User Line Vol.1/T"."User No.";
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        GrEmployee.Reset;
        GrEmployee.SetRange(GrEmployee."Key Reference No.", Rec."No.");
        if GrEmployee.Find('-') then begin
            Error(TgError001, GrEmployee.TableCaption, GrEmployee."No.");
        end;
        if GrSetup.Get('1') then begin
            if GrSetup."TP/Def. Key Reference No." = Rec."No." then begin
                Error(TgError001, GrEmployee.TableCaption, '1');
            end;
        end;
    end;

    trigger OnInsert()
    begin
        Rec.RecordDateModify := Today;
        Rec.RecordTimeModify := Time;
        Rec.RecordUserNoModify := UpperCase(UserId);
    end;

    trigger OnModify()
    begin
        Rec.RecordDateModify := Today;
        Rec.RecordTimeModify := Time;
        Rec.RecordUserNoModify := UpperCase(UserId);
    end;

    trigger OnRename()
    begin
        Rec.RecordDateModify := Today;
        Rec.RecordTimeModify := Time;
        Rec.RecordUserNoModify := UpperCase(UserId);
    end;

    var
        TgError001: Label 'This record is still allocated to table %1 with key %2 and thus cannot be deleted.';
        GrSetup: Record "TempVision Setup Vol.1/T";
        GrUserLine2: Record "User Line Vol.2/T";
        GrEmployee: Record "Employee/T";
}

