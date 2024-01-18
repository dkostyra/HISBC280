report 50069 "HISGet Double Object Names"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-11  stw     1593         Checks existing Object four double captions, to prevent jet reports using the wrong table when using names only.
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/GetDoubleObjectNames.rdlc';


    dataset
    {
        dataitem("Integer"; "Integer")
        {
            DataItemTableView = SORTING(Number) WHERE(Number = FILTER(1 ..));
            MaxIteration = 2;
            column(Language; CurrReport.Language)
            {
            }
            column(LanguageDescription; Language."Windows Language Name")
            {
            }
            dataitem(AllObjWithCaption; AllObjWithCaption)
            {
                RequestFilterFields = "Object Type", "Object ID";
                column(Type; "Object Type")
                {
                    IncludeCaption = true;
                }
                column(ID; "Object ID")
                {
                    IncludeCaption = true;
                }
                column(Name; "Object Name")
                {
                    IncludeCaption = true;
                }
                column(Caption; "Object Caption")
                {
                    IncludeCaption = true;
                }

                trigger OnAfterGetRecord()
                var
                    DoubleAllObjWithCaptionLoc: Record AllObjWithCaption;
                begin
                    DoubleAllObjWithCaptionLoc.Reset;
                    DoubleAllObjWithCaptionLoc.SetRange("Object Type", AllObjWithCaption."Object Type");
                    DoubleAllObjWithCaptionLoc.SetRange("Object Caption", AllObjWithCaption."Object Caption");
                    if DoubleAllObjWithCaptionLoc.Count = 1 then begin
                        CurrReport.Skip;
                    end;
                end;
            }

            trigger OnAfterGetRecord()
            begin
                if Integer.Number = 1 then begin
                    CurrReport.Language := 1031;
                end else begin
                    CurrReport.Language := 1033;
                end;
                Language.SetRange("Windows Language ID", CurrReport.Language);
                Language.FindFirst;
            end;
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

    labels
    {
    }

    var
        Language: Record Language;
}

