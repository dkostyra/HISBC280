report 50093 "HIS Copy User Metadata"
{
    // HIS
    // --------------------------------------------------------------------------------

    Caption = 'Copy User Metadata';
    ProcessingOnly = true;

    dataset
    {
        dataitem(UserMetadata; "User Metadata")
        {
            CalcFields = "Page Metadata Delta";
            DataItemTableView = SORTING ("User SID", "Page ID", "Personalization ID");

            trigger OnAfterGetRecord()
            var
                ToUserMetadata: Record "User Metadata";
                ToProfileMetadata: Record "Profile Metadata";
            begin
                case ToType of
                    ToType::User:
                        begin
                            ToUserMetadata := UserMetadata;
                            ToUserMetadata."User SID" := ToUser."User Security ID";
                            if ToUserMetadata.Insert then;
                        end;
                    ToType::Profile:
                        begin
                            ToProfileMetadata."Profile ID" := ToProfile."Profile ID";
                            ToProfileMetadata."Page ID" := UserMetadata."Page ID";
                            ToProfileMetadata."Personalization ID" := UserMetadata."Personalization ID";
                            ToProfileMetadata.Date := UserMetadata.Date;
                            ToProfileMetadata.Time := UserMetadata.Time;
                            ToProfileMetadata."Page Metadata Delta" := UserMetadata."Page Metadata Delta";
                            ToProfileMetadata.Description := UserMetadata.Description;
                            if ToProfileMetadata.Insert then;
                        end;
                end;
            end;

            trigger OnPreDataItem()
            begin
                SetRange("User ID", FromUserId);
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                group(Optionen)
                {
                    Caption = 'Options';
                    field(FromUserIdField; FromUserId)
                    {
                        Caption = 'From User ID';

                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            exit(LookupUser(Text));
                        end;
                    }
                    field(ToTypeField; ToType)
                    {
                        Caption = 'To Type';
                        OptionCaption = 'User,Profile';
                    }
                    field(ToIdField; ToId)
                    {
                        Caption = 'To ID';

                        trigger OnLookup(var Text: Text): Boolean
                        begin
                            case ToType of
                                ToType::User:
                                    exit(LookupUser(Text));
                                ToType::Profile:
                                    exit(LookupProfile(Text));
                            end;
                        end;
                    }
                    field(DeleteOldMetaDataField; DeleteOldMetaData)
                    {
                        Caption = 'Delete old metadata';
                    }
                }
            }
        }

        actions
        {
        }

        trigger OnInit()
        begin
            ToType := ToType::User;
        end;
    }

    labels
    {
    }

    trigger OnInitReport()
    begin
        DeleteOldMetaData := false;
    end;

    trigger OnPostReport()
    begin
        Message(Text002);
    end;

    trigger OnPreReport()
    var
        UserMetadata: Record "User Metadata";
        ProfileMetadata: Record "Profile Metadata";
    begin
        if ToId = '' then begin
            Error(Text001);
        end;

        if FromUserId = '' then begin
            Error(Text003);
        end;

        case ToType of
            ToType::User:
                begin
                    ToUser.SetRange("User Name", ToId);
                    ToUser.FindFirst;
                    if DeleteOldMetaData then begin
                        UserMetadata.SetRange("User SID", ToUser."User Security ID");
                        UserMetadata.DeleteAll(true);
                    end;
                end;
            ToType::Profile:
                begin
                    ToProfile.Get(ToId);
                    if DeleteOldMetaData then begin
                        ProfileMetadata.SetRange("Profile ID", ToProfile."Profile ID");
                        ProfileMetadata.DeleteAll(true);
                    end;
                end;
        end;
    end;

    var
        ToUser: Record User;
        ToProfile: Record "Profile";
        ToId: Text[1024];
        Text001: Label 'To ID must not be empty.';
        Text002: Label 'Copied User Metadata successfully.';
        ToType: Option User,"Profile";
        Text003: Label 'From User ID must not be empty.';
        FromUserId: Text[1024];
        DeleteOldMetaData: Boolean;

    [Scope('Internal')]
    procedure LookupUser(var Text: Text[1024]): Boolean
    var
        UserMgt: Codeunit "User Management";
        UserName: Code[50];
        SID: Guid;
    begin
        if UserMgt.LookupUser(UserName, SID) then begin
            Text := UserName;
            exit(true);
        end;

        exit(false);
    end;

    [Scope('Internal')]
    procedure LookupProfile(var Text: Text[1024]): Boolean
    var
        "Profile": Record "Profile";
    begin
        Profile."Profile ID" := Text;
        if PAGE.RunModal(PAGE::"Profile List", Profile) = ACTION::LookupOK then begin
            Text := Profile."Profile ID";
            exit(true);
        end;
        exit(false);
    end;
}

