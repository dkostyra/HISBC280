tableextension 50350 HIStableextension50350 extends "CockpitMessage/TM"
{

    //Unsupported feature: Property Modification (Name) on ""CockpitMessage/TM"(Table 5056412)".

    Caption = 'Access Group Line';
    Description = 'GrAccessGroupLine';
    fields
    {
        modify(SenderEmployeeNo)
        {

            //Unsupported feature: Property Modification (Name) on "SenderEmployeeNo(Field 1)".


            //Unsupported feature: Property Modification (Data type) on "SenderEmployeeNo(Field 1)".

            TableRelation = "Access Group/T"."No.";
            Caption = 'Access Group No.';
        }

        //Unsupported feature: Deletion (FieldCollection) on "RecipientEmployeeNo(Field 2)".


        //Unsupported feature: Deletion (FieldCollection) on "LineNo(Field 3)".


        //Unsupported feature: Deletion (FieldCollection) on "SenderProcessingType(Field 5000)".


        //Unsupported feature: Deletion (FieldCollection) on "SenderEmployeeName(Field 5100)".


        //Unsupported feature: Deletion (FieldCollection) on "SenderCreatedDate(Field 5110)".


        //Unsupported feature: Deletion (FieldCollection) on "SenderCreatedTime(Field 5120)".


        //Unsupported feature: Deletion (FieldCollection) on "SenderMessage(Field 5130)".


        //Unsupported feature: Deletion (FieldCollection) on "SenderPriority(Field 5140)".


        //Unsupported feature: Deletion (FieldCollection) on "SenderToFinishToDate(Field 5145)".


        //Unsupported feature: Deletion (FieldCollection) on "SenderToFinishToTime(Field 5146)".


        //Unsupported feature: Deletion (FieldCollection) on "RecipientProcessingType(Field 5500)".


        //Unsupported feature: Deletion (FieldCollection) on "RecipientEmployeeName(Field 5600)".


        //Unsupported feature: Deletion (FieldCollection) on "RecipientRead(Field 5610)".


        //Unsupported feature: Deletion (FieldCollection) on "RecipientReadDate(Field 5620)".


        //Unsupported feature: Deletion (FieldCollection) on "RecipientReadTime(Field 5630)".


        //Unsupported feature: Deletion (FieldCollection) on "RecipientInProcessing(Field 5650)".


        //Unsupported feature: Deletion (FieldCollection) on "RecipientInProcessingDate(Field 5660)".


        //Unsupported feature: Deletion (FieldCollection) on "RecipientInProcessingTime(Field 5670)".


        //Unsupported feature: Deletion (FieldCollection) on "RecipientComment(Field 5700)".


        //Unsupported feature: Deletion (FieldCollection) on "RecipientCommentDate(Field 5710)".


        //Unsupported feature: Deletion (FieldCollection) on "RecipientCommentTime(Field 5720)".


        //Unsupported feature: Deletion (FieldCollection) on "RecipientFinished(Field 5750)".


        //Unsupported feature: Deletion (FieldCollection) on "RecipientFinishedDate(Field 5760)".


        //Unsupported feature: Deletion (FieldCollection) on "RecipientFinishedTime(Field 5770)".


        //Unsupported feature: Deletion (FieldCollection) on "RecipientDeleted(Field 5800)".


        //Unsupported feature: Deletion (FieldCollection) on "RecipientDeletedDate(Field 5810)".


        //Unsupported feature: Deletion (FieldCollection) on "RecipientDeletedTime(Field 5820)".


        //Unsupported feature: Deletion (FieldCollection) on "RecipientDeletedShown(Field 5850)".


        //Unsupported feature: Deletion (FieldCollection) on "RecipientAutoCreateMessage(Field 7000)".


        //Unsupported feature: Deletion (FieldCollection) on "ProcessingEmployeeNo(Field 7010)".


        //Unsupported feature: Deletion (FieldCollection) on "ProcessingEmployeeName(Field 7011)".


        //Unsupported feature: Deletion (FieldCollection) on "EmployeeDateType(Field 7050)".


        //Unsupported feature: Deletion (FieldCollection) on "EmployeePropertyDateCheck(Field 7070)".


        //Unsupported feature: Deletion (FieldCollection) on "EmployeeDateYears(Field 7080)".


        //Unsupported feature: Deletion (FieldCollection) on "EmployeePropertyDateComment(Field 7200)".


        //Unsupported feature: Deletion (FieldCollection) on "CockpitToDoNo(Field 7300)".


        //Unsupported feature: Deletion (FieldCollection) on "CockpitToDoDescr(Field 7302)".


        //Unsupported feature: Deletion (FieldCollection) on "PropertyType(Field 7500)".


        //Unsupported feature: Deletion (FieldCollection) on "PropertySubType(Field 7510)".


        //Unsupported feature: Deletion (FieldCollection) on "PropertyNo(Field 7520)".


        //Unsupported feature: Deletion (FieldCollection) on "PropertyLineNo(Field 7521)".


        //Unsupported feature: Deletion (FieldCollection) on "ShowToday(Field 8500)".


        //Unsupported feature: Deletion (FieldCollection) on "ShowPastInterval3(Field 8510)".


        //Unsupported feature: Deletion (FieldCollection) on "ShowPastInterval2(Field 8520)".


        //Unsupported feature: Deletion (FieldCollection) on "ShowPastInterval1(Field 8530)".


        //Unsupported feature: Deletion (FieldCollection) on "ShowFutureInterval1(Field 8540)".


        //Unsupported feature: Deletion (FieldCollection) on "ShowFutureInterval2(Field 8550)".


        //Unsupported feature: Deletion (FieldCollection) on "ShowFutureInterval3(Field 8560)".

        field(10; "HISTerminal No."; Code[10])
        {
            Caption = 'Terminal No.';
            TableRelation = "Terminal/T"."No.";
        }
        field(11; "HISTerminal Description"; Text[80])
        {
            CalcFormula = Lookup ("Terminal/T".Description WHERE ("No." = FIELD ("Terminal No.")));
            Caption = 'Terminal Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(20; "HISTime Profile No."; Text[2])
        {
            Caption = 'Time Profile No.';
        }
    }
    keys
    {

        //Unsupported feature: Deletion (KeyCollection) on ""RecipientRead,RecipientInProcessing,RecipientFinished,RecipientDeleted,SenderEmployeeNo,RecipientEmployeeNo,LineNo"(Key)".


        //Unsupported feature: Deletion (KeyCollection) on ""SenderProcessingType,SenderEmployeeNo,RecipientEmployeeNo,LineNo"(Key)".


        //Unsupported feature: Deletion (KeyCollection) on ""RecipientProcessingType,SenderEmployeeNo,RecipientEmployeeNo,LineNo"(Key)".

        key(Key1; "Access Group No.", "Terminal No.")
        {
            Clustered = true;
        }
    }
}

