report 50069 "HISGet Double Object Names"
{
    ApplicationArea = All;
    Caption = 'HISGet Double Object Names';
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
            DataItemTableView = sorting(Number) where(Number = filter(1 ..));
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
                column(Caption; "Object Caption")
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
                column(Type; "Object Type")
                {
                    IncludeCaption = true;
                }

                trigger OnAfterGetRecord()
                var
                    DoubleAllObjWithCaptionLoc: Record AllObjWithCaption;
                begin
                    DoubleAllObjWithCaptionLoc.Reset();
                    DoubleAllObjWithCaptionLoc.SetRange("Object Type", AllObjWithCaption."Object Type");
                    DoubleAllObjWithCaptionLoc.SetRange("Object Caption", AllObjWithCaption."Object Caption");
                    if DoubleAllObjWithCaptionLoc.Count = 1 then
                        CurrReport.Skip();
                end;
            }

            trigger OnAfterGetRecord()
            begin
                if Integer.Number = 1 then
                    CurrReport.Language := 1031
                else
                    CurrReport.Language := 1033;
                Language.SetRange("Windows Language ID", CurrReport.Language);
                Language.FindFirst();
            end;
        }
    }

    labels
    {
    }

    var
        Language: Record Language;
}
