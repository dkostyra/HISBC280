// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-01-22  AnMa    200174764   Process revisions and new features (Save Request to Database)

table 50210 "HISSanction Data Protocol"
{
    Caption = 'Sanction Data Protocol';
    DataClassification = CustomerContent;
    DrillDownPageId = "HISSanction Data Protocol";
    LookupPageId = "HISSanction Data Protocol";

    fields
    {
        field(2; "Transaction No."; Code[20])
        {
            Caption = 'Transaction No.';
            Editable = false;
        }
        field(10; "Date/Time"; DateTime)
        {
            Caption = 'Date/Time';
        }
        field(11; Type; Option)
        {
            Caption = 'Type';
            OptionCaption = ',Customer,Vendor,Contact,Shipment Address,Manual';
            OptionMembers = ,Customer,Vendor,Contact,"Shipment Address",Manual;
        }
        field(12; "No."; Code[20])
        {
            Caption = 'No.';
            TableRelation = if (Type = const(Customer)) Customer
            else
            if (Type = const(Vendor)) Vendor
            else
            if (Type = const(Contact)) Contact;
            ValidateTableRelation = false;
        }
        field(13; "Out. Action"; Option)
        {
            Caption = 'Out. Action';
            OptionCaption = 'New,Delete,Update';
            OptionMembers = New,Delete,Update;
        }
        field(14; "Out. Name"; Text[100])
        {
            Caption = 'Out. Name';
        }
        field(15; "Out. City"; Text[50])
        {
            Caption = 'Out. City';
        }
        field(16; "Out. Country Code"; Code[10])
        {
            Caption = 'Out. Country Code';
        }
        field(17; "Out. Address"; Text[100])
        {
            Caption = 'Out. Address';
        }
        field(18; "Inc. Response"; Option)
        {
            Caption = 'Inc. Response';
            OptionCaption = ' ,Block,Don''t Block';
            OptionMembers = " ",Block,"Don't Block";
        }
        field(19; "Duration"; Duration)
        {
            Caption = 'Duration';
        }
        field(20; "Sanction Check Response"; Blob)
        {
            Caption = 'Sanction Check Response';

            trigger OnLookup()
            begin
                DownloadResponse(Rec);
            end;
        }
        field(21; "Release Reason"; Text[100])
        {
            Caption = 'Release Reason';
            TableRelation = "HISRelease Reason".Description;
            ValidateTableRelation = false;
        }
        field(22; "Position of the audit log ID"; Text[10])
        {
            Caption = 'Position of the audit log ID';
            Description = 'AUDITPOS';
        }
        field(23; "Date of the check in Zerberus"; Date)
        {
            Caption = 'Date of the check in Zerberus';
            Description = 'AEDAT';
        }
        field(24; "Time of testing in Zerberus"; Time)
        {
            Caption = 'Time of testing in Zerberus';
            Description = 'AEZET';
        }
        field(25; "SAP User ID"; Code[12])
        {
            Caption = 'SAP User ID';
            Description = 'AENAM';
        }
        field(26; "Status Address Check Zerberus"; Option)
        {
            Caption = 'Status Address Check Zerberus';
            Description = 'CHECKSTATUS';
            OptionCaption = ' ,OKAY,SUSPECT';
            OptionMembers = " ",OKAY,SUSPECT;

            trigger OnValidate()
            begin
                case "Status Address Check Zerberus" of
                    "Status Address Check Zerberus"::OKAY:

                        "Inc. Response" := "Inc. Response"::"Don't Block";
                    "Status Address Check Zerberus"::SUSPECT:

                        "Inc. Response" := "Inc. Response"::Block;
                    else
                        "Inc. Response" := "Inc. Response"::" ";
                end;
            end;
        }
        field(27; "Version No. of Sanc. List"; Text[16])
        {
            Caption = 'Version No. of Sanction List';
            Description = 'DPLVERSION';
        }
        field(28; "ID of the audit log"; Text[10])
        {
            Caption = 'ID of the audit log';
            Description = 'E_AUDITID';
        }
        field(29; Status; Option)
        {
            Caption = 'Status';
            OptionCaption = 'Open,Complete';
            OptionMembers = Open,Complete;
        }
        field(30; "Entry No. of suspect enties"; Text[6])
        {
            Caption = 'Entry No. of suspect enties';
            Description = 'HITID';
        }
        field(31; "Type of suspected case"; Option)
        {
            Caption = 'Type of suspected case';
            Description = 'HITTYPE';
            OptionCaption = ' ,BLE,EMBARGO';
            OptionMembers = " ",BLE,EMBARGO;
        }
        field(32; "ID of list entry"; Text[30])
        {
            Caption = 'ID of list entry';
            Description = 'DPLPOS';
        }
        field(33; "Percentage value of matching"; Decimal)
        {
            Caption = 'Percentage value of matching';
            DecimalPlaces = 1 : 5;
            Description = 'PERC';
        }
        field(34; "Rank of List Entries by pct."; Integer)
        {
            Caption = 'Rank of List Entries by percentage';
            Description = 'RANKING';
        }
        field(35; "Release given"; Boolean)
        {
            Caption = 'Release given';

            trigger OnValidate()
            var
                usersetuploc: Record "User Setup";
                ZerberusSanctionCheckMgt: Codeunit "HISZerberusSanctionCheckMgt";
                ReleaseCurrRecQst: Label 'Do you want to release the current record?';
            begin
                TestField("Release Reason");
                if not "Release given" and xRec."Release given" then
                    Error(CannotChangeReleaseCodeErr, FieldCaption("Release given"));
                if Confirm(ReleaseCurrRecQst, false) then begin
                    usersetuploc.Get(UserId);
                    usersetuploc.TestField("HISCompliance Officer", true);
                    ZerberusSanctionCheckMgt.ReleaseRecordFromLog(Rec);
#pragma warning disable AA0139        
                    "Release given by" := UserId;
#pragma warning restore AA0139                    
                    "Release given on/at" := CurrentDateTime;
                end;
            end;
        }
        field(36; "Release given by"; Code[50])
        {
            Caption = 'Release given by';
            TableRelation = User."User Name";
            ValidateTableRelation = false;
            Editable = false;
            DataClassification = EndUserIdentifiableInformation;
        }
        field(37; "Release given on/at"; DateTime)
        {
            Caption = 'Release given on/at';
        }
        field(40; "Legal Basis"; Text[50])
        {
            Caption = 'Legal Basis';
            Description = 'DPLVERORDNUNG';
        }
        field(41; "Link to orig. Entry"; Text[100])
        {
            Caption = 'Link to orig. Entry';
            Description = 'DPLPDF';
        }
        field(42; "Date of Deletion"; Date)
        {
            Caption = 'Date of Deletion';
            Description = 'DPLDELDATUM';
        }
        field(43; "Entry Symbol"; Text[20])
        {
            Caption = 'Entry Symbol';
            Description = 'DPLART';
        }
        field(44; "Entry Type"; Text[30])
        {
            Caption = 'Entry Type';
            Description = 'DPLTYPE';
        }
        field(45; "Alias Entry No."; Text[30])
        {
            Caption = 'Alias Entry No.';
            Description = 'DPLUPOS';
        }
        field(46; Name; Text[100])
        {
            Caption = 'Name';
            Description = 'NAME';
        }
        field(47; Gender; Text[20])
        {
            Caption = 'Gender';
            Description = 'GENDER';
        }
        field(48; Title; Text[30])
        {
            Caption = 'Title';
            Description = 'TITLE';
        }
        field(49; Function; Text[50])
        {
            Caption = 'Function';
            Description = 'FUNCTION';
        }
        field(50; Country; Text[50])
        {
            Caption = 'Country';
            Description = 'LAND';
        }
        field(51; Street; Text[50])
        {
            Caption = 'Street';
            Description = 'STRASSE';
        }
        field(52; City; Text[50])
        {
            Caption = 'City';
            Description = 'ORT';
        }
        field(53; "Origin Full Check"; Boolean)
        {
            Caption = 'Origin Full Check';
            Description = 'Origin Full Check';
        }
        field(54; "API Check Status"; Option)
        {
            Caption = 'API Check Status';
            Description = 'API Check Status';
            Editable = false;
            OptionMembers = Pending,Success,Error;
            OptionCaption = 'Pending,Success,Error';
            DataClassification = ToBeClassified;
        }
        field(55; "API Error Message"; Text[250])
        {
            Caption = 'API Error Message';
            Editable = false;
            DataClassification = ToBeClassified;
        }
        // Start HIS Ticket#200174764
        field(56; "Sanction Check Request"; Blob)
        {
            Caption = 'Sanction Check Request';
            trigger OnLookup()
            begin
                DownloadRequest(Rec);
            end;
        }
        // Stop HIS Ticket#200174764
    }
    keys
    {
        key(Key1; "Transaction No.", Type, "No.")
        {
            Clustered = true;
        }
    }

    trigger OnInsert()
    var
        SAPInterfaceSetupLoc: Record "HISSAP Interface Setup";
        NoSeries: Codeunit "No. Series";
    begin
        SAPInterfaceSetupLoc.Get();
        SAPInterfaceSetupLoc.TestField("Sanction check active");
        "Date/Time" := CurrentDateTime;

        if GuiAllowed and
           ("Transaction No." = '')
        then begin
            Rec.Type := Rec.Type::Manual;
            Rec."Transaction No." := NoSeries.GetNextNo(SAPInterfaceSetupLoc."Transation Nos.", Today);
            Rec."No." := Rec."Transaction No.";
        end;
    end;

    trigger OnModify()
    begin
        if GuiAllowed and
          (Type <> Type::Manual) and
          (("Out. Address" <> xRec."Out. Address") or
           ("Out. City" <> xRec."Out. City") or
           ("Out. Country Code" <> xRec."Out. Country Code") or
           ("Out. Name" <> xRec."Out. Name"))
        then
            Error(CannotChangeManualErr, Type::Manual);
    end;

    var
        CannotChangeManualErr: Label 'You can only manually change data records with type %1 as long as they have not yet been checked.';
        CannotChangeReleaseCodeErr: Label 'You cannot change %1 if it has already been released.';

    // Start HIS Ticket#200174764
    //local procedure DownloadResponse()
    // Start HIS Ticket#200174764
    local procedure DownloadResponse(SanctionDataProtocol: Record "HISSanction Data Protocol")
    var
        //SanctionDataProtocol: Record "HISSanction Data Protocol";
        FileManagement: Codeunit "File Management";
        SanctionCheckResponseInStram: InStream;
    begin
        // Start HIS Ticket#200174764
        //SanctionDataProtocol.SetRange("Transaction No.", Rec."Transaction No.");
        //if SanctionDataProtocol.FindLast() then begin
        // Stop HIS Ticket#200174764
        SanctionDataProtocol.CalcFields("Sanction Check Response");
        SanctionDataProtocol."Sanction Check Response".CreateInStream(SanctionCheckResponseInStram);
        FileManagement.DownloadFromStreamHandler(SanctionCheckResponseInStram, 'Sanction Response', '', FileManagement.GetToFilterText('', 'Response.xml'), 'Response.xml');
        //end;
    end;

    // Start HIS Ticket#200174764
    local procedure DownloadRequest(SanctionDataProtocol: Record "HISSanction Data Protocol")
    var
        FileManagement: Codeunit "File Management";
        SanctionCheckResponseInStram: InStream;
    begin
        SanctionDataProtocol.CalcFields("Sanction Check Response");
        SanctionDataProtocol."Sanction Check Response".CreateInStream(SanctionCheckResponseInStram);
        FileManagement.DownloadFromStreamHandler(SanctionCheckResponseInStram, 'Sanction Response', '', FileManagement.GetToFilterText('', 'Response.xml'), 'Response.xml');
    end;
    // Stop HIS Ticket#200174764
}