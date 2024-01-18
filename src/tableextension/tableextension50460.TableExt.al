tableextension 50460 HIStableextension50460 extends "ES Recording Permission"
{
    Caption = 'Recording Permission';
    fields
    {
        modify("Recording Code")
        {
            Caption = 'Recording Code';
        }
        modify("Object Type")
        {
            Caption = 'Object Type';
            OptionCaption = 'TableData,Table,,Report,,Codeunit,XMLport,MenuSuite,Page,Query,System';
        }
        modify("Object ID")
        {
            Caption = 'Object ID';
        }
        modify("Object Caption")
        {
            Caption = 'Object Caption';
        }
        modify("Read Required")
        {
            Caption = 'Read Required';
        }
        modify("Insert Required")
        {
            Caption = 'Insert Required';
        }
        modify("Modify Required")
        {
            Caption = 'Modify Required';
        }
        modify("Delete Required")
        {
            Caption = 'Delete Required';
        }
        modify("Execute Required")
        {
            Caption = 'Execute Required';
        }
        modify(Origin)
        {
            Caption = 'Origin';
            OptionCaption = ' ,Recorded,Additional,Object Information,Relation,Copied,History Table,Security Table';
        }
        modify("Do not include Additional")
        {
            Caption = 'Do not include Additional';
        }
        modify("Source/DataItem Table ID")
        {
            Caption = 'Source/DataItem Table ID';
        }
        modify("Limited Access Object")
        {
            Caption = 'Limited Access Object';
        }
        modify("Limited License Object")
        {
            Caption = 'Limited License Object';
        }
        modify("Created By User")
        {
            Caption = 'Created By User';
        }
        modify("Created Date Time")
        {
            Caption = 'Created Date Time';
        }
        modify("Free Access Object")
        {
            Caption = 'Free Access Object';
        }
        modify("Calculate Flowfield Required")
        {
            Caption = 'Calculate Flowfield Required';
        }
        modify("Object Information Exists")
        {
            Caption = 'Object Information Exists';
        }
        modify("Security Filter Object")
        {
            Caption = 'Security Filter Object';
        }
        modify("Limited User Included Object")
        {
            Caption = 'Limited User Included Object';
        }
    }

    //Unsupported feature: Property Modification (TextConstString) on "Text001(Variable 1001)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text001 : ENU=Insert Permission for 0?;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text001 : DEU=Zugriffsrecht für 0 einfügen?;ENU=Insert Permission for 0?;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text002(Variable 1002)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text002 : ENU=%1 must be entered;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text002 : DEU=%1 muss eingegeben werden;ENU=%1 must be entered;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text003(Variable 1003)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text003 : ENU=Rename not allowed.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text003 : DEU=Umbenennen nicht erlaubt.;ENU=Rename not allowed.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text004(Variable 1240520009)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text004 : ENU=Permissions;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text004 : DEU=Zugriffsrechte;ENU=Permissions;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text005(Variable 1240520010)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text005 : ENU=R;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text005 : DEU=L;ENU=R;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text006(Variable 1240520011)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text006 : ENU=r;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text006 : DEU=l;ENU=r;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text007(Variable 1240520012)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text007 : ENU=I;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text007 : DEU=E;ENU=I;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text008(Variable 1240520013)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text008 : ENU=M;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text008 : DEU=M;ENU=M;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text009(Variable 1240520014)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text009 : ENU=D;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text009 : DEU=L;ENU=D;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text010(Variable 1240520015)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text010 : ENU=E;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text010 : DEU=A;ENU=E;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text011(Variable 1004)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text011 : ENU=%1 objects inserted.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text011 : DEU=%1 Objekte wurden eingefügt.;ENU=%1 objects inserted.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text012(Variable 1005)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text012 : ENU=Inserted %1 %2 %3;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text012 : DEU=%1 %2 %3 wurde eingefügt;ENU=Inserted %1 %2 %3;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text013(Variable 1006)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text013 : ENU=Modified %1 %2 %3;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text013 : DEU=%1 %2 %3 wurde geändert;ENU=Modified %1 %2 %3;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text014(Variable 1007)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text014 : ENU=Deleted %1 %2 %3;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text014 : DEU=%1 %2 %3 wurde gelöscht;ENU=Deleted %1 %2 %3;
    //Variable type has not been exported.
}

