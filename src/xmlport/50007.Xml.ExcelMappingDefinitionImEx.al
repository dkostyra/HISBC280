xmlport 50007 "Excel Mapping Definition ImEx"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS105  2020-08-10  DAKO                 New Object
    // 002 HIS105  2020-08-17  DAKO                 No Validation Source Field No.
    // 002         2020-12-16  DAKO                 New Fields added

    Caption = 'Excel Mapping Definition ImEx';

    schema
    {
        textelement(Root)
        {
            tableelement("Excel Mapping Header"; "Excel Mapping Header")
            {
                XmlName = 'ExMapHeader';
                fieldelement(No; "Excel Mapping Header"."Nr.")
                {
                }
                fieldelement(Description; "Excel Mapping Header".Description)
                {
                }
                fieldelement(MainTableNo; "Excel Mapping Header"."Main Table No.")
                {
                }
                fieldelement(MainFieldNo; "Excel Mapping Header"."Main Field No.")
                {
                }
                fieldelement(KeyIndex; "Excel Mapping Header"."Key Index")
                {
                }
                fieldelement("Key"; "Excel Mapping Header"."Key")
                {
                }
                fieldelement(ViewFormula; "Excel Mapping Header"."View Formula")
                {
                }
                fieldelement(DateFilter; "Excel Mapping Header"."Date Filter")
                {
                }
                fieldelement(DateFilterFieldNo; "Excel Mapping Header"."Date Filter Field No.")
                {
                }
                fieldelement(MainField2No; "Excel Mapping Header"."Main Field 2 No.")
                {
                }
                fieldelement(MainField3No; "Excel Mapping Header"."Main Field 3 No.")
                {
                }
                fieldelement(MainField4No; "Excel Mapping Header"."Main Field 4 No.")
                {
                }
                fieldelement(MainField5No; "Excel Mapping Header"."Main Field 5 No.")
                {
                }
                fieldelement(MainField6No; "Excel Mapping Header"."Main Field 6 No.")
                {
                }
                fieldelement(MainField7No; "Excel Mapping Header"."Main Field 7 No.")
                {
                }
                fieldelement(ParameterFieldNo; "Excel Mapping Header"."Parameter Field No.")
                {
                }
                fieldelement(ParameterFieldValue; "Excel Mapping Header"."Parameter Field Value")
                {
                }
                fieldelement(PeriodFilter; "Excel Mapping Header"."Period Filter")
                {
                }
                fieldelement(NewTabPerrecord; "Excel Mapping Header"."New Tab per Record")
                {
                }
                fieldelement(NewTabMainFieldRef; "Excel Mapping Header"."New Tab Main Field Ref.")
                {
                }
                fieldelement(DetailTableNo; "Excel Mapping Header"."Detail Table No.")
                {
                }
                fieldelement(Status; "Excel Mapping Header".Status)
                {
                }
                fieldelement(PageID; "Excel Mapping Header"."Page ID")
                {
                }
                fieldelement(ImportOnly; "Excel Mapping Header"."Import Only")
                {
                }
                fieldelement(RunInsertTrigger; "Excel Mapping Header"."Run Insert Trigger")
                {
                }
                fieldelement(PreProcessingCU; "Excel Mapping Header"."Pre-Processing Codeunit")
                {
                }
                fieldelement(PostProcessingCU; "Excel Mapping Header"."Post-Processing Codeunit")
                {
                }
                fieldelement(NoHeaderInfo; "Excel Mapping Header"."No Header Info")
                {
                }
                fieldelement(FirstDataRow; "Excel Mapping Header"."First Data Row")
                {
                }
                fieldelement(ImpRefColumnNo; "Excel Mapping Header"."Import Reference Column No.")
                {
                }
                tableelement("Excel Mapping"; "Excel Mapping")
                {
                    LinkFields = "Report No." = FIELD ("Nr.");
                    LinkTable = "Excel Mapping Header";
                    XmlName = 'ExMapLine';
                    fieldelement(ReportNo; "Excel Mapping"."Report No.")
                    {
                    }
                    fieldelement(Position; "Excel Mapping".Position)
                    {
                    }
                    fieldelement(Headline; "Excel Mapping".Headline)
                    {
                    }
                    fieldelement(FieldType; "Excel Mapping"."Field Type")
                    {
                    }
                    fieldelement(Formula; "Excel Mapping".Formula)
                    {
                    }
                    fieldelement(Bold; "Excel Mapping".Bold)
                    {
                    }
                    fieldelement(Itallci; "Excel Mapping".Itallic)
                    {
                    }
                    fieldelement(Underline; "Excel Mapping".Underline)
                    {
                    }
                    fieldelement(ChangeSign; "Excel Mapping"."Change Sign")
                    {
                    }
                    fieldelement(AddTotals; "Excel Mapping"."Add Totals")
                    {
                    }
                    fieldelement(HideColumn; "Excel Mapping"."Hide Column")
                    {
                    }
                    fieldelement(SourceTableNo; "Excel Mapping"."Source Table No.")
                    {
                    }
                    fieldelement(SourceFieldNo; "Excel Mapping"."Source Field No.")
                    {
                        FieldValidate = no;
                    }
                    fieldelement(DestTableNo; "Excel Mapping"."Destination Table No.")
                    {
                    }
                    fieldelement(SestFieldNo; "Excel Mapping"."Destination Field No.")
                    {
                    }
                    fieldelement(Validation; "Excel Mapping".Validation)
                    {
                    }
                    fieldelement(DetailTotal; "Excel Mapping"."Detail Total")
                    {
                    }
                    fieldelement(LineViewFormula; "Excel Mapping"."View Formula")
                    {
                    }
                    fieldelement(TelToPos; "Excel Mapping"."Related to Position")
                    {
                    }
                    fieldelement(RelToField; "Excel Mapping"."Related to Field No.")
                    {
                    }
                    fieldelement(RelToField2; "Excel Mapping"."Related to Field No. 2")
                    {
                    }
                    fieldelement(RelToField3; "Excel Mapping"."Related to Field No. 3")
                    {
                    }
                    fieldelement(RelToField4; "Excel Mapping"."Related to Field No. 4")
                    {
                    }
                    fieldelement(RelToField5; "Excel Mapping"."Related to Field No. 5")
                    {
                    }
                    fieldelement(RelToField6; "Excel Mapping"."Related to Field No. 6")
                    {
                    }
                    fieldelement(RelToField7; "Excel Mapping"."Related to Field No. 7")
                    {
                    }
                    fieldelement(ImportOrder; "Excel Mapping"."Import Order")
                    {
                    }
                    fieldelement(ImportDeletion; "Excel Mapping"."Import Deletion")
                    {
                    }
                    fieldelement(ImportNoSeries; "Excel Mapping"."Import No. Series Code")
                    {
                    }
                    fieldelement(Count; "Excel Mapping".Count)
                    {
                    }
                    fieldelement(FindFirstRec; "Excel Mapping"."Find first Record")
                    {
                    }
                    fieldelement(FindLastRec; "Excel Mapping"."Find last Record")
                    {
                    }
                    fieldelement(RelToTableNo; "Excel Mapping"."Related to Table No.")
                    {
                    }
                    fieldelement(Indent; "Excel Mapping".Indent)
                    {
                    }
                }
            }
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }
}

