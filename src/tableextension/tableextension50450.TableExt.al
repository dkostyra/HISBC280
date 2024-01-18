tableextension 50450 HIStableextension50450 extends "ES Summary Calculation Line"
{
    Caption = 'Summary Calculation Line';
    fields
    {
        modify("Summary Calculation Type")
        {
            Caption = 'Summary Calculation Type';
            OptionCaption = ' ,Violation,Ability';
        }
        modify("Summary Calculation Code")
        {
            Caption = 'Summary Calculation Code';
        }
        modify("Line No.")
        {
            Caption = 'Line No.';
        }
        modify(Description)
        {
            Caption = 'Description';
        }
        modify("Object Access Filter")
        {
            Caption = 'Object Access Filter';
        }
        modify("Object Type")
        {
            Caption = 'Object Type';
            OptionCaption = 'TableData,Table,Form,Report,Dataport,Codeunit,XMLport,MenuSuite,Page,Query,System,,,,,,,,,,Ability';
        }
        modify("Object ID")
        {
            Caption = 'Object ID';
        }
        modify("Access Type")
        {
            Caption = 'Access Type';
            OptionCaption = ' ,Read,Insert,Modify,Delete,Insert or Modify,Modify or Delete,Insert and Modify,Insert and Delete,Modify and Delete,Insert and Modify and Delete';
        }
        modify("Ability Summ. Calculation Code")
        {
            Caption = 'Ability Summary Calculation Code';
        }
        modify("Object Caption")
        {
            Caption = 'Object Caption';
        }
    }

    //Unsupported feature: Property Modification (TextConstString) on "Text001(Variable 1001)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text001 : ENU=%1 %2 %3 inserted.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text001 : DEU=%1 %2 %3 wurde eingefügt.;ENU=%1 %2 %3 inserted.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text002(Variable 1002)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text002 : ENU=%1 %2 %3 updated.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text002 : DEU=%1 %2 %3 wurde aktualisiert.;ENU=%1 %2 %3 updated.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text003(Variable 1003)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text003 : ENU=Wrong use of |;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text003 : DEU=Falscher Gebrauch von |;ENU=Wrong use of |;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text004(Variable 1004)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text004 : ENU=Wrong filter %1;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text004 : DEU=Falscher Filter %1;ENU=Wrong filter %1;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text005(Variable 1005)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text005 : ENU="Must contain  ";
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text005 : DEU=Muss enthalten;ENU="Must contain  ";
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text006(Variable 1006)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text006 : ENU=Wrong Read filter %1;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text006 : DEU=Falsches Filter lesen %1;ENU=Wrong Read filter %1;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text007(Variable 1007)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text007 : ENU=Wrong Insert filter %1;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text007 : DEU=Falsches Filter einfügen %1;ENU=Wrong Insert filter %1;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text008(Variable 1008)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text008 : ENU=Wrong Modify filter %1;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text008 : DEU=Falsches Filter ändern %1;ENU=Wrong Modify filter %1;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text009(Variable 1009)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text009 : ENU=Wrong Delete filter %1;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text009 : DEU=Falsches Filter löschen %1;ENU=Wrong Delete filter %1;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text010(Variable 1010)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text010 : ENU=Wrong Execute filter %1;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text010 : DEU=Falsches Filter ausführen %1;ENU=Wrong Execute filter %1;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text011(Variable 1011)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text011 : ENU=Wrong object type %1;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text011 : DEU=Falscher Objekttyp %1;ENU=Wrong object type %1;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text012(Variable 1012)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text012 : ENU=Wrong character in object ID %1;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text012 : DEU=Falsches Zeichen in Objekt-ID %1;ENU=Wrong character in object ID %1;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text013(Variable 1013)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text013 : ENU=Wrong object ID %1;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text013 : DEU=Falsche Objekt-ID %1;ENU=Wrong object ID %1;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text014(Variable 1014)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text014 : ENU=%1 %2 %3 does not exist.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text014 : DEU=%1 %2 %3 existiert nicht.;ENU=%1 %2 %3 does not exist.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text015(Variable 1240520003)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text015 : ENU=Inserted %1 %2 %3;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text015 : DEU=%1 %2 %3 wurde eingefügt;ENU=Inserted %1 %2 %3;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text016(Variable 1240520002)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text016 : ENU=Modified %1 %2 %3;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text016 : DEU=%1 %2 %3 wurde geändert;ENU=Modified %1 %2 %3;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text017(Variable 1240520001)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text017 : ENU=Deleted %1 %2 %3;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text017 : DEU=%1 %2 %3 wurde gelöscht;ENU=Deleted %1 %2 %3;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text018(Variable 1015)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text018 : ENU=%1 cannot be specified when %2 is %3.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text018 : DEU=%1 kann nicht angegeben werden, wenn %2 gleich %3 ist.;ENU=%1 cannot be specified when %2 is %3.;
    //Variable type has not been exported.
}

