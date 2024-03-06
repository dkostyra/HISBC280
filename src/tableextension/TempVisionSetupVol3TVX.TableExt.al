tableextension 50379 "HISTempVisionSetupVol3TVX" extends TempVisionSetupVol3TVX
{
    // DS01 09.01.2019 Neues Feld für die Aktivierung Agiles
    // DS02 30.10.2020 Neues Feld "Agiles Vertreter"
    // DS03 16.08.2021 Neue Felder für Datev-Schnittstelle
    fields
    {
        /*
        field(60; "HISCC/Link Data Protection"; Text[250])
        {
            Caption = 'CC/Link Data Protection';
        }
        field(100; "HISCC/Datafox Filesend Prefix"; Code[10])
        {
            Caption = 'CC/Datafox Filesend Prefix';
            DataClassification = ToBeClassified;
        }
        field(1000; "HISCC/Path/CloudConnect"; Text[80])
        {
            Caption = 'CC/Path/CloudConnect';
        }
        field(1001; "HISCC/Path/CloudKey"; Text[80])
        {
            Caption = 'CC/Path/CloudKey';
        }
        field(1002; "HISCC/CloudConnect UserName"; Text[80])
        {
            Caption = 'CC/CloudConnect UserName';
        }
        field(1003; "HISCC/CloudConnect Password"; Text[80])
        {
            Caption = 'CC/CloudConnect Password';
        }
        field(1100; "HISCC/Path/Terminal Interface 1"; Option)
        {
            Caption = 'CC/Path/Terminal Interface 1';
            OptionMembers = " ",TempVision,"KABA-Benzing",Hengstler,Adicom,SAP,"TempVision variable",PCS,Acticon,Rexroth,Viisage,"Timelink XML",Navision,KK1,"MS-Project",Vectron,Datafox,"Tour Planning","FDC-Clocking Type","Vectron 2",Kakom,"Licence Check";
        }
        field(1101; "HISCC/Path/Terminal Interface 2"; Option)
        {
            Caption = 'CC/Path/Terminal Interface 2';
            OptionMembers = " ",TempVision,"KABA-Benzing",Hengstler,Adicom,SAP,"TempVision variable",PCS,Acticon,Rexroth,Viisage,"Timelink XML",Navision,KK1,"MS-Project",Vectron,Datafox,"Tour Planning","FDC-Clocking Type","Vectron 2",Kakom,"Licence Check";
        }
        field(1102; "HISCC/Path/Terminal Interface 3"; Option)
        {
            Caption = 'CC/Path/Terminal Interface 3';
            OptionMembers = " ",TempVision,"KABA-Benzing",Hengstler,Adicom,SAP,"TempVision variable",PCS,Acticon,Rexroth,Viisage,"Timelink XML",Navision,KK1,"MS-Project",Vectron,Datafox,"Tour Planning","FDC-Clocking Type","Vectron 2",Kakom,"Licence Check";
        }
        field(1201; "HISCC/Path/Filesend Interface 1"; Option)
        {
            Caption = 'CC/Path/Filesend Interface 1';
            OptionMembers = " ",TempVision,"KABA-Benzing",Hengstler,Adicom,SAP,"TempVision variable",PCS,Acticon,Rexroth,Viisage,"Timelink XML",Navision,KK1,"MS-Project",Vectron,Datafox,"Tour Planning","Datafox (advanced)","Licence Check";
        }
        field(1202; "HISCC/Path/Filesend Interface 2"; Option)
        {
            Caption = 'CC/Path/Filesend Interface 2';
            OptionMembers = " ",TempVision,"KABA-Benzing",Hengstler,Adicom,SAP,"TempVision variable",PCS,Acticon,Rexroth,Viisage,"Timelink XML",Navision,KK1,"MS-Project",Vectron,Datafox,"Tour Planning","Datafox (advanced)","Licence Check";
        }
        field(1203; "HISCC/Path/Filesend Interface 3"; Option)
        {
            Caption = 'CC/Path/Filesend Interface 3';
            OptionMembers = " ",TempVision,"KABA-Benzing",Hengstler,Adicom,SAP,"TempVision variable",PCS,Acticon,Rexroth,Viisage,"Timelink XML",Navision,KK1,"MS-Project",Vectron,Datafox,"Tour Planning","Datafox (advanced)","Licence Check";
        }
        field(1204; "HISCC/Path/Filesend Interface 4"; Option)
        {
            Caption = 'CC/Path/Filesend Interface 4';
            OptionMembers = " ",TempVision,"KABA-Benzing",Hengstler,Adicom,SAP,"TempVision variable",PCS,Acticon,Rexroth,Viisage,"Timelink XML",Navision,KK1,"MS-Project",Vectron,Datafox,"Tour Planning","Datafox (advanced)","Licence Check";
        }
        field(2100; "HISTP/Output FDC-Entries Inactive"; Boolean)
        {
            Caption = 'TP/Output FDC-Entries Inactive';
        }
        field(2110; "HISTP/Coming Orig. VarPos"; Integer)
        {
            BlankZero = true;
            Caption = 'TP/Coming Orig. VarPos';
        }
        field(2111; "HISTP/Coming Act. VarPos"; Integer)
        {
            BlankZero = true;
            Caption = 'TP/Coming Act. VarPos';
        }
        field(2112; "HISTP/Coming Targ. VarPos"; Integer)
        {
            BlankZero = true;
            Caption = 'TP/Coming Targ. VarPos';
        }
        field(2115; "HISTP/Leaving Orig. VarPos"; Integer)
        {
            BlankZero = true;
            Caption = 'TP/Leaving Orig. VarPos';
        }
        field(2116; "HISTP/Leaving Act. VarPos"; Integer)
        {
            BlankZero = true;
            Caption = 'TP/Leaving Act. VarPos';
        }
        field(2117; "HISTP/Leaving Targ. VarPos"; Integer)
        {
            BlankZero = true;
            Caption = 'TP/Leaving Targ. VarPos';
        }
        field(2120; "HISTP/Errand Orig. VarPos"; Integer)
        {
            BlankZero = true;
            Caption = 'TP/Errand Orig. VarPos';
        }
        field(2125; "HISTP/Department Orig. VarPos"; Integer)
        {
            BlankZero = true;
            Caption = 'TP/Department Orig. VarPos';
        }
        field(2130; "HISTP/Break Orig. VarPos"; Integer)
        {
            BlankZero = true;
            Caption = 'TP/Break Orig. VarPos';
        }
        field(2131; "HISTP/Break Act. VarPos"; Integer)
        {
            BlankZero = true;
            Caption = 'TP/Break Act. VarPos';
        }
        field(2135; "HISTP/Access Orig. VarPos"; Integer)
        {
            BlankZero = true;
            Caption = 'TP/Access Orig. VarPos';
        }
        field(2140; "HISTP/Info Orig. VarPos"; Integer)
        {
            BlankZero = true;
            Caption = 'TP/Info Orig. VarPos';
        }
        field(2150; "HISTP/Order Beg.Orig. VarPos"; Integer)
        {
            BlankZero = true;
            Caption = 'TP/Order Beg.Orig. VarPos';
        }
        field(2170; "HISTP/Order Beg. Orig. PAR VarPos"; Integer)
        {
            BlankZero = true;
            Caption = 'TP/Order Beg. Orig. PAR VarPos';
        }
        field(2180; "HISTP/Order End Orig. PAR VarPos"; Integer)
        {
            BlankZero = true;
            Caption = 'TP/Order End Orig. PAR VarPos';
        }
        field(2190; "HISTP/Order Beg. Orig. COL VarPos"; Integer)
        {
            BlankZero = true;
            Caption = 'TP/Order Beg. Orig. COL VarPos';
        }
        field(2200; "HISTP/Order End Orig. COL VarPos"; Integer)
        {
            BlankZero = true;
            Caption = 'TP/Order End Orig. COL VarPos';
        }
        field(2210; "HISTP/Quantity Header VarPos"; Integer)
        {
            BlankZero = true;
            Caption = 'TP/Quantity Header VarPos';
        }
        field(2220; "HISTP/Quantity AddInfo VarPos"; Integer)
        {
            BlankZero = true;
            Caption = 'TP/Quantity AddInfo VarPos';
        }
        field(2230; "HISTP/Split Dept Parallel VarPos"; Integer)
        {
            BlankZero = true;
            Caption = 'TP/Split Dept Parallel VarPos';
        }
        field(3000; "HISWF/Level-Messaging"; Option)
        {
            Caption = 'WF/Level-Messaging';
            OptionCaption = ' ,Cascading,All';
            OptionMembers = " ",Cascading,All;
        }
        field(3500; "HISWF/Monday Working Day"; Boolean)
        {
            Caption = 'WF/Monday Working Day';
            InitValue = true;
        }
        field(3501; "HISWF/Tuesday Working Day"; Boolean)
        {
            Caption = 'WF/Tuesday Working Day';
            InitValue = true;
        }
        field(3502; "HISWF/Wednesday Working Day"; Boolean)
        {
            Caption = 'WF/Wednesday Working Day';
            InitValue = true;
        }
        field(3503; "HISWF/Thursday Working Day"; Boolean)
        {
            Caption = 'WF/Thursday Working Day';
            InitValue = true;
        }
        field(3504; "HISWF/Friday Working Day"; Boolean)
        {
            Caption = 'WF/Friday Working Day';
            InitValue = true;
        }
        field(3505; "HISWF/Saturday Working Day"; Boolean)
        {
            Caption = 'WF/Saturday Working Day';
        }
        field(3506; "HISWF/Sunday Working Day"; Boolean)
        {
            Caption = 'WF/Sunday Working Day';
        }
        field(3600; "HISWF/Timeout Management active"; Boolean)
        {
            Caption = 'WF/Timeout Management active';
        }
        field(3610; "HISWF/Timeout Num. Working Days"; Integer)
        {
            Caption = 'WF/Timeout Num. Working Days';
        }
        field(3620; "HISWF/Timeout Num. Calender Days"; Integer)
        {
            Caption = 'WF/Timeout Num. Calender Days';
        }
        field(3630; "HISWF/Timeout Time Ending Time"; Time)
        {
            Caption = 'WF/Timeout Time Ending Time';
        }
        field(3640; "HISWF/Timeout Result"; Option)
        {
            Caption = 'WF/Timeout Result';
            OptionCaption = ' ,Approval,Rejection,Neutral';
            OptionMembers = " ",Approval,Rejection,Neutral;
        }
        field(3700; "HISWF/Escalation Method"; Option)
        {
            Caption = 'WF/Escalation Method';
            OptionCaption = ' ,All approvers at once,All approvers per workflow at once,All approvers per level at once,All approvers per level in queue of employee group';
            OptionMembers = " ","All approvers at once","All approvers per workflow at once","All approvers per level at once","All approvers per level in queue of employee group";
        }
        field(5000; "HISXU/Trial Period Start"; Date)
        {
            Caption = 'XU/Trial Period Start';
        }
        field(5001; "HISXU/Wizard Finished"; Boolean)
        {
            Caption = 'XU/Wizard Finished';
        }
        field(6000; "HISGE/Dimension Code Sequence 1"; Code[20])
        {
            Caption = 'GE/Dimension Code Sequence 1';
            TableRelation = "DimensionCode/TM"."No.";
        }
        field(6010; "HISGE/Dimension Code Sequence 2"; Code[20])
        {
            Caption = 'GE/Dimension Code Sequence 2';
            TableRelation = "DimensionCode/TM"."No.";
        }
        field(6020; "HISGE/Dimension Code Sequence 3"; Code[20])
        {
            Caption = 'GE/Dimension Code Sequence 3';
            TableRelation = "DimensionCode/TM"."No.";
        }
        field(6030; "HISGE/Dimension Code Sequence 4"; Code[20])
        {
            Caption = 'GE/Dimension Code Sequence 4';
            TableRelation = "DimensionCode/TM"."No.";
        }
        field(6040; "HISGE/Dimension Code Sequence 5"; Code[20])
        {
            Caption = 'GE/Dimension Code Sequence 5';
            TableRelation = "DimensionCode/TM"."No.";
        }
        field(6050; "HISGE/Dimension Code Sequence 6"; Code[20])
        {
            Caption = 'GE/Dimension Code Sequence 6';
            TableRelation = "DimensionCode/TM"."No.";
        }
        field(6060; "HISGE/Dimension Code Sequence 7"; Code[20])
        {
            Caption = 'GE/Dimension Code Sequence 7';
            TableRelation = "DimensionCode/TM"."No.";
        }
        field(6070; "HISGE/Dimension Code Sequence 8"; Code[20])
        {
            Caption = 'GE/Dimension Code Sequence 8';
            TableRelation = "DimensionCode/TM"."No.";
        }
        field(6080; "HISGE/Dimension Code Sequence 9"; Code[20])
        {
            Caption = 'GE/Dimension Code Sequence 9';
            TableRelation = "DimensionCode/TM"."No.";
        }
        field(6090; "HISGE/Dimension Code Sequence 10"; Code[20])
        {
            Caption = 'GE/Dimension Code Sequence 10';
            TableRelation = "DimensionCode/TM"."No.";
        }
        field(6100; "HISGE/Dimension Code Sequence 11"; Code[20])
        {
            Caption = 'GE/Dimension Code Sequence 11';
            TableRelation = "DimensionCode/TM"."No.";
        }
        field(6110; "HISGE/Dimension Code Sequence 12"; Code[20])
        {
            Caption = 'GE/Dimension Code Sequence 12';
            TableRelation = "DimensionCode/TM"."No.";
        }
        field(6120; "HISGE/Dimension Code Sequence 13"; Code[20])
        {
            Caption = 'GE/Dimension Code Sequence 13';
            TableRelation = "DimensionCode/TM"."No.";
        }
        field(6130; "HISGE/Dimension Code Sequence 14"; Code[20])
        {
            Caption = 'GE/Dimension Code Sequence 14';
            TableRelation = "DimensionCode/TM"."No.";
        }
        field(6140; "HISGE/Dimension Code Sequence 15"; Code[20])
        {
            Caption = 'GE/Dimension Code Sequence 15';
            TableRelation = "DimensionCode/TM"."No.";
        }
        field(6150; "HISGE/Dimension Code Sequence 16"; Code[20])
        {
            Caption = 'GE/Dimension Code Sequence 16';
            TableRelation = "DimensionCode/TM"."No.";
        }
        field(6160; "HISGE/Dimension Code Sequence 17"; Code[20])
        {
            Caption = 'GE/Dimension Code Sequence 17';
            TableRelation = "DimensionCode/TM"."No.";
        }
        field(6170; "HISGE/Dimension Code Sequence 18"; Code[20])
        {
            Caption = 'GE/Dimension Code Sequence 18';
            TableRelation = "DimensionCode/TM"."No.";
        }
        field(6180; "HISGE/Dimension Code Sequence 19"; Code[20])
        {
            Caption = 'GE/Dimension Code Sequence 19';
            TableRelation = "DimensionCode/TM"."No.";
        }
        field(6190; "HISGE/Dimension Code Sequence 20"; Code[20])
        {
            Caption = 'GE/Dimension Code Sequence 20';
            TableRelation = "DimensionCode/TM"."No.";
        }
        */
        field(50000; "HÖR/DATEVConsultantNo"; Code[20])
        {
            Caption = 'HÖR/DATEV Consultant No.';
            DataClassification = CustomerContent;
            Description = 'DS03';
        }
        field(50001; "HÖR/DATEVCompanyNo"; Code[20])
        {
            Caption = 'HÖR/DATEV Company No.';
            DataClassification = CustomerContent;
            Description = 'DS03';
        }
        field(50010; "HÖR/PubHolApproval"; Boolean)
        {
            Caption = 'HÖR/Pub. Hol. Approval';
            DataClassification = CustomerContent;
            Description = 'DS03';
        }
        field(50011; "HÖR/TAClassIndividual"; Option)
        {
            Caption = 'HÖR/TA Class (Individual)';
            DataClassification = CustomerContent;
            Description = 'DS03';
            OptionCaption = ' ,Time Account 1,Time Account 2,Time Account 3,Time Account 4,Time Account 5,Time Account 6,Time Account 7,Time Account 8,Time Account 9,Time Account 10';
            OptionMembers = " ","Time Account 1","Time Account 2","Time Account 3","Time Account 4","Time Account 5","Time Account 6","Time Account 7","Time Account 8","Time Account 9","Time Account 10";
        }
        field(50020; "HISGE/Export Agiles"; Boolean)
        {
            Caption = 'GE/Export Agiles';
            DataClassification = CustomerContent;
            Description = 'DS01';
        }
        field(50021; "HISGE/Agiles Superior"; Boolean)
        {
            Caption = 'GE/Agiles Superior';
            DataClassification = CustomerContent;
            Description = 'DS02';
        }
    }
}
