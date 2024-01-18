tableextension 50435 HIStableextension50435 extends "ES Login"
{
    Caption = 'Login';
    fields
    {
        modify(Type)
        {
            Caption = 'Type';
            OptionCaption = ' ,Database,Windows';
        }
        modify("User ID")
        {
            Caption = 'User ID';
        }
        modify("User Name")
        {
            Caption = 'User Name';
        }
        modify("Login SID")
        {
            Caption = 'User Security ID';
        }
        modify("Full Name")
        {
            Caption = 'Full Name';
        }
        modify(State)
        {
            Caption = 'State';
            OptionCaption = 'Enabled,Disabled';
        }
        modify("License Type")
        {
            Caption = 'License Type';
            OptionCaption = 'Full User,Limited User,Device Only User,Windows Group,External User';
        }
        modify("Permissions as Type")
        {
            Caption = 'Permissions as Type';
            OptionCaption = ' ,Database,Windows';
        }
        modify("Permissions as User ID")
        {
            Caption = 'Permissions as User ID';
        }
        modify("Permissions as User Name")
        {
            Caption = 'Permissions as User Name';
        }
        modify(Roles)
        {
            Caption = 'Permission Sets';
        }
        modify("Role Groups")
        {
            Caption = 'Permission Groups';
        }
        modify("No Permissions")
        {
            Caption = 'No Permissions';
        }
        modify("Deleted Live Login")
        {
            Caption = 'Deleted Live Login';
        }
        modify("Login Updated Date Time")
        {
            Caption = 'Login Updated Date Time';
        }
        modify("Windows Group")
        {
            Caption = 'Windows Group';
        }
        modify("Member of Windows Group")
        {
            Caption = 'Member of Windows Group';
        }
        modify("Windows Access Controls")
        {
            Caption = 'User Access Controls';
        }
        modify("Access Controls")
        {
            Caption = 'Access Controls';
        }
        modify("Access Controls (No Perm.)")
        {
            Caption = 'Access Controls (No Perm.)';
        }
        modify("Summary Permissions")
        {
            Caption = 'Summary Permissions';
        }
        modify("Expiry Date")
        {
            Caption = 'Expiry Date';
        }
        modify("Exported Date Time")
        {
            Caption = 'Exported Date Time';
        }
        modify("Imported Date Time")
        {
            Caption = 'Imported Date Time';
        }
        modify("Summary Results (Access Comp)")
        {
            Caption = 'Summary Results (Access Complete)';
        }
    }

    //Unsupported feature: Property Modification (TextConstString) on "Text001(Variable 1001)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text001 : ENU=Rename not allowed.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text001 : DEU=Umbenennen nicht erlaubt.;ENU=Rename not allowed.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text002(Variable 1002)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text002 : ENU=User %1 is not unique.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text002 : DEU=Benutzer %1 ist nicht eindeuting.;ENU=User %1 is not unique.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text008(Variable 1008)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text008 : ENU=Cannot be set for same Login.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text008 : DEU=Kann nicht für dieselbe Anmeldung angewandt werden.;ENU=Cannot be set for same Login.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text009(Variable 1009)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text009 : ENU=%1 exists for this Login.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text009 : DEU=%1 existiert für diese Anmeldung.;ENU=%1 exists for this Login.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text010(Variable 1010)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text010 : ENU=%1 %2 is already used as Permission as User ID.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text010 : DEU=%1 %2 wird bereits als Zugriffsrecht als Benutzer ID verwendet.;ENU=%1 %2 is already used as Permission as User ID.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text011(Variable 1011)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text011 : ENU=Nothing added.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text011 : DEU=Es wurde nichts hinzugefügt.;ENU=Nothing added.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text012(Variable 1012)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text012 : ENU=Add for all Company Groups?;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text012 : DEU=Für alle Mandantengruppen hinzufügen?;ENU=Add for all Company Groups?;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text013(Variable 1013)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text013 : ENU=Only %1 existing Login Access Controls selected.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text013 : DEU=Nur %1 existierende Anmeldungszugriffssteuerungen ausgewählt.;ENU=Only %1 existing Login Access Controls selected.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text014(Variable 1014)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text014 : ENU=Add %1 Login Access Controls to Login %2 %3?\;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text014 : DEU=%1 Anmeldungszugriffssteuerungen zu Anmeldung %2 %3 hinzufügen?\;ENU=Add %1 Login Access Controls to Login %2 %3?\;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text015(Variable 1015)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text015 : ENU=%4 Login Access Control already exists;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text015 : DEU=%4 Anmeldungszugriffssteuerung existiert bereits;ENU=%4 Login Access Control already exists;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text016(Variable 1016)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text016 : ENU=%1 Login Access Controls added (%2 existing). %3 removed.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text016 : DEU=%1 Anmeldungszugriffssteuerungen wurden hinzugefügt (%2 existieren). %3 wurden entfernt.;ENU=%1 Login Access Controls added (%2 existing). %3 removed.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text017(Variable 1017)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text017 : ENU=%1 Login Access Controls added (%2 existing).;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text017 : DEU=%1 Anmeldungszugriffssteuerungen wurden hinzugefügt (%2 existieren).;ENU=%1 Login Access Controls added (%2 existing).;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text018(Variable 1018)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text018 : ENU=Nothing copied.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text018 : DEU=Es wurde nichts kopiert.;ENU=Nothing copied.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text019(Variable 1019)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text019 : ENU=%1 Login Access Controls added. %2 deleted.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text019 : DEU=%1 Anmeldungszugriffssteuerungen wurden hinzugefügt (%2 wurden gelöscht).;ENU=%1 Login Access Controls added. %2 deleted.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text020(Variable 1020)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text020 : ENU=Get New Logins;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text020 : DEU=Neue Anmeldungen holen;ENU=Get New Logins;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text021(Variable 1021)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text021 : ENU=Update All Logins;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text021 : DEU=Alle Anmeldungen aktualisieren;ENU=Update All Logins;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text003(Variable 1003)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text003 : ENU=%1 %2 %3 is already using %4 %5 and cannot be assigned to %6 %7.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text003 : DEU=%1 %2 %3 benutzt bereits %4 %5 und kann nicht %6 %7 zugewiesen werden.;ENU=%1 %2 %3 is already using %4 %5 and cannot be assigned to %6 %7.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text004(Variable 1004)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text004 : ENU=Add Permission Groups?;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text004 : DEU=Zugriffsrechtgruppen hinzufügen?;ENU=Add Permission Groups?;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text005(Variable 1005)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text005 : ENU=Replace existing Access Controls (set No Permissions in existing)?;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text005 : DEU=Bestehende Zugriffsteuerungen ersetzen (keine Zugriffsrechte auf Bestehende setzen)?;ENU=Replace existing Access Controls (set No Permissions in existing)?;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text006(Variable 1006)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text006 : ENU=Add %1 Access Controls? %2 already exists.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text006 : DEU=%1 Zugriffssteuerungen hinzufügen? %2 bestehen bereits.;ENU=Add %1 Access Controls? %2 already exists.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text007(Variable 1007)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text007 : ENU=" (%3 set with No Permissions)";
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text007 : DEU=(%3 ohne Zugriffsrechte gesetzt);ENU=" (%3 set with No Permissions)";
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text023(Variable 1240520002)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text023 : ENU=Added %1 Access Controls %2 already existed.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text023 : DEU=%1 Zugriffssteuerungen wurden hinzugefügt %2 existierten bereits.;ENU=Added %1 Access Controls %2 already existed.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text024(Variable 1024)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text024 : ENU=Nothing has been exported.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text024 : DEU=Es wurde nichts exportiert.;ENU=Nothing has been exported.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text025(Variable 1025)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text025 : ENU=File %1 already exists, overwrite?;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text025 : DEU=Datei %1 existiert bereits. Möchten Sie überschreiben?;ENU=File %1 already exists, overwrite?;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text026(Variable 1026)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text026 : ENU=%1 %2 exported to %3 with %4 records.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text026 : DEU=%1 %2 wurde mit %4 Datensätzen zu %3 exportiert.;ENU=%1 %2 exported to %3 with %4 records.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text027(Variable 1027)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text027 : ENU=Exporting %1 to file\;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text027 : DEU=%1 wird zur Datei exportiert\;ENU=Exporting %1 to file\;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text028(Variable 1028)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text028 : ENU=Process #1################################################;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text028 : DEU=Prozess #1################################################;ENU=Process #1################################################;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text029(Variable 1029)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text029 : ENU=Updating Version;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text029 : DEU=Version wird aktualisiert;ENU=Updating Version;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text030(Variable 1030)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text030 : ENU=Creating File;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text030 : DEU=Datei wird erstellt;ENU=Creating File;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text031(Variable 1031)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text031 : ENU=Closing File;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text031 : DEU=Datei schließen;ENU=Closing File;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text032(Variable 1032)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text032 : ENU=Login %1 exported to %2 with %3 records.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text032 : DEU=Anmeldungen %1 nach exportiert %2 mit %3 Datensätzen.;ENU=Login %1 exported to %2 with %3 records.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text033(Variable 1033)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text033 : ENU=Nothing imported.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text033 : DEU=Es wurde nichts importiert.;ENU=Nothing imported.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text034(Variable 1034)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text034 : ENU=File Name must be entered.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text034 : DEU=Dateiname muss eingegeben werden.;ENU=File Name must be entered.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text035(Variable 1035)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text035 : ENU=Importing %1 from file\;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text035 : DEU=%1 aus Datei wird importiert\;ENU=Importing %1 from file\;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text036(Variable 1036)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text036 : ENU=Process #1################################################\;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text036 : DEU=Prozess #1################################################\;ENU=Process #1################################################\;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text037(Variable 1037)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text037 : ENU=Opening file;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text037 : DEU=Datei wird geöffnet;ENU=Opening file;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text038(Variable 1038)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text038 : ENU=%1 is not valid content for this filetype.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text038 : DEU=%1 ist kein gültiger Inhalt für diesen Dateityp.;ENU=%1 is not valid content for this filetype.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text039(Variable 1039)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text039 : ENU=%1 records have been imported from %2.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text039 : DEU=%1 Datensätze wurden von %2 importiert.;ENU=%1 records have been imported from %2.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text022(Variable 1022)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text022 : ENU=Imported %1 %2;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text022 : DEU=Importiert %1 %2;ENU=Imported %1 %2;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text040(Variable 1023)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text040 : ENU=Inserted %1 %2;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text040 : DEU=%1 %2 wurde eingefügt;ENU=Inserted %1 %2;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text041(Variable 1040)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text041 : ENU=Modified %1 %2;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text041 : DEU=%1 %2 wurde geändert;ENU=Modified %1 %2;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text042(Variable 1041)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text042 : ENU=Deleted %1 %2;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text042 : DEU=%1 %2 wurde gelöscht;ENU=Deleted %1 %2;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text043(Variable 1042)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text043 : ENU=Updated in Live with Direct Integration.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text043 : DEU=Wurden im Live mit der direkten Integration aktualisiert.;ENU=Updated in Live with Direct Integration.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text044(Variable 1043)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text044 : ENU=Update Login?;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text044 : DEU=Anmeldung aktualisieren?;ENU=Update Login?;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text045(Variable 1044)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text045 : ENU=Deleted %1 Duplicate %2;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text045 : DEU=%1 wurde gelöscht Dubletten %2.;ENU=Deleted %1 Duplicate %2;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text046(Variable 1045)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text046 : ENU=Get New Data from Live;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text046 : DEU=Neue Daten vom Live übernehmen;ENU=Get New Data from Live;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text101(Variable 1100)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text101 : ENU=Downloading File.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text101 : DEU=Datei wird heruntergeladen.;ENU=Downloading File.;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "Text102(Variable 1123)".

    //var
    //>>>> ORIGINAL VALUE:
    //Text102 : ENU=Uploading file.;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //Text102 : DEU=Datei wird hochgeladen.;ENU=Uploading file.;
    //Variable type has not been exported.
}

