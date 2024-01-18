xmlport 50011 HISEPLAN
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 ?       ?           DAKO    ?            ?

    Direction = Export;
    Encoding = UTF8;
    FormatEvaluate = Xml;
    Namespaces = xa = 'No', xb = 'Name';

    schema
    {
        textelement(Parts)
        {
            tableelement(Item; Item)
            {
                XmlName = 'Part';
                textelement(Properties)
                {
                    fieldattribute(PartProperty; Item."No.")
                    {
                    }
                    fieldattribute(PartProperty; Item.Description)
                    {
                    }
                }

                trigger OnAfterGetRecord()
                begin
                    tPropIndex := '0';
                end;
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

    trigger OnInitXmlPort()
    begin
        tPropIndex := '0';
    end;

    var
        tPropIndex: Text[4];
}

