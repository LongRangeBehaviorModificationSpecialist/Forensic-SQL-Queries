/*
[DLU]
    25-Nov-2026
[DATABASE]

[NOTES]
    Modified from original query copied from:
    https://github.com/ScottKjr3347/iOS_Local_PL_Photos.sqlite_Queries
*/


SELECT

    /* Add a row number at the beggining of each row */
    ROW_NUMBER() OVER ( ORDER BY ParentzGenAlbum.ZCREATIONDATE ) AS RowNumber,

    ParentzGenAlbum.Z_PK AS ParentGenAlbumZPK,
    ParentzGenAlbum.ZUUID AS ParentGenAlbumUuid,
    ParentzGenAlbum.ZCLOUDGUID AS ParentGenAlbumCloudGuid,

    CASE ParentzGenAlbum.ZKIND
        WHEN 2 THEN 'Local Device iCloud Photos Album'
        WHEN 1505 THEN 'Shared Album'
        WHEN 1506 THEN 'Import Session AssetsImportedAtSameTime'
        WHEN 1508 THEN 'My_Projects_Album_CalendarCardEct_RT'
        WHEN 1510 THEN 'Duplicate Album Pending Merge'
        WHEN 3571 THEN 'Progress-Sync'
        WHEN 3572 THEN 'Progress-OTA-Restore'
        WHEN 3573 THEN 'Progress-FS-Import'
        WHEN 3998 THEN 'Project Root Folder'
        WHEN 3999 THEN 'Parent_Folder_for_Generic_Album'
        WHEN 4000 THEN 'Parent_is_Folder_on_Local_Device'
        ELSE 'Type : [' || ParentzGenAlbum.ZKIND || ']'
    END AS ParentGenAlbumKind,

    CASE ParentzGenAlbum.ZCLOUDLOCALSTATE
        WHEN 0 THEN 'iCloud Photos ON=Asset_In_Shared/Other_Album/iCloud Photos-OFF=Generic_Album'
        WHEN 1 THEN 'iCloud Photos ON=Asset_In_Generic_Album'
        ELSE 'Type : [' || ParentzGenAlbum.ZCLOUDLOCALSTATE || ']'
    END AS ParentGenAlbumCloudLocalState,

    ParentzGenAlbum.ZTITLE AS ParentGenAlbumTitle,

    strftime (
        '%F_%H:%M:%f',
        ParentzGenAlbum.ZCREATIONDATE + 978307200,
        'unixepoch'
    ) AS ParentGenAlbumCreationDateUtc,

    ParentzGenAlbum.ZPENDINGITEMSCOUNT AS ParentGenAlbumPendingItemsCount,

    CASE ParentzGenAlbum.ZPENDINGITEMSTYPE
        WHEN 1 THEN 'No'
        WHEN 24 THEN 'Still Testing'
        ELSE 'Type : [' || ParentzGenAlbum.ZPENDINGITEMSTYPE || ']'
    END AS ParentGenAlbumPendingItemsType,

    ParentzGenAlbum.ZSYNCEVENTORDERKEY AS ParentGenAlbumSyncEventOrderKey,

    CASE ParentzGenAlbum.ZISPINNED
        WHEN 0 THEN 'Not Pinned'
        WHEN 1 THEN 'Pinned'
        ELSE 'Type: [' || ParentzGenAlbum.ZISPINNED || ']'
    END AS ParentGenAlbumIsPinned,

    CASE ParentzGenAlbum.ZCUSTOMSORTKEY
        WHEN 0 THEN 'Sorted_Manually'
        WHEN 1 THEN 'CusSrtAsc0=Sorted_Newest_First/CusSrtAsc1=Sorted_Oldest_First'
        WHEN 5 THEN 'Sorted_by_Title'
        ELSE 'Type: [' || ParentzGenAlbum.ZCUSTOMSORTKEY || ']'
    END AS ParentGenAlbumCustomSortKey,

    CASE ParentzGenAlbum.ZCUSTOMSORTASCENDING
        WHEN 0 THEN 'Sorted_Newest_First'
        WHEN 1 THEN 'Sorted_Oldest_First'
        ELSE 'Type: [' || ParentzGenAlbum.ZCUSTOMSORTASCENDING || ']'
    END AS ParentGenAlbumCustomSortAscending,

    CASE ParentzGenAlbum.ZISPROTOTYPE
        WHEN 0 THEN 'Not Prototype'
        WHEN 1 THEN 'Prototype'
        ELSE 'Type: [' || ParentzGenAlbum.ZISPROTOTYPE || ']'
    END AS ParentGenAlbumIsProtoType,

    CASE ParentzGenAlbum.ZTRASHEDSTATE
        WHEN 0 THEN 'Not In Trash'
        WHEN 1 THEN 'Album In Trash'
        ELSE 'Type: [' || ParentzGenAlbum.ZTRASHEDSTATE || ']'
    END AS ParentGenAlbumTrashedState,

    strftime (
        '%F_%H:%M:%f',
        ParentzGenAlbum.ZTRASHEDDATE + 978307200,
        'unixepoch'
    ) AS ParentGenAlbumTrashedDate,

    CASE ParentzGenAlbum.ZCLOUDDELETESTATE
        WHEN 0 THEN 'Cloud Not Deleted'
        WHEN 1 THEN 'Cloud Album Deleted'
        ELSE 'Type: [' || ParentzGenAlbum.ZCLOUDDELETESTATE || ']'
    END AS ParentGenAlbumCloudDeleteState,

    -- zGenAlbum.ZCLOUDGUID = store.cloudphotodb
    zGenAlbum.ZCLOUDGUID AS GenAlbumCloudGuid,

    -- z28AlbumLists.Z_28ALBUMS=zGenAlbum-zPK
    z28AlbumLists.Z_28ALBUMS AS 28AlbumLists28Albums,

    -- zGenAlbum.Z_PK=26AlbumLists=26Albums
    zGenAlbum.Z_PK AS GenAlbumPk,

    zGenAlbum.Z_ENT AS GenAlbumEnt,
    zGenAlbum.Z_OPT AS GenAlbumOpt,
    zGenAlbum.ZSYNDICATE AS GenAlbumSyndicate,

    -- zGenAlbum.ZPARENTFOLDER=zGenAlbum.Z_PK
    zGenAlbum.ZPARENTFOLDER AS GenAlbumParentFolder,

    zGenAlbum.Z_FOK_PARENTFOLDER AS GenAlbumFokParentFolder,
    zGenAlbum.ZIMPORTSESSIONID AS GenAlbumImportSessionId,
    zCldShareAlbumInvRec.ZUUID AS CldShareAlbumInvRecUuid,

    CASE zGenAlbum.ZKIND
        WHEN 2 THEN 'Local Device-iCloud Photos Album'
        WHEN 1505 THEN 'Shared Album'
        WHEN 1506 THEN 'Import_Session_AssetsImportedatSameTime'
        WHEN 1508 THEN 'My_Projects_Album_CalendarCardEct_RT'
        WHEN 1510 THEN 'Duplicate Album Pending Merge'
        WHEN 3571 THEN 'Progress-Sync'
        WHEN 3572 THEN 'Progress-OTA-Restore'
        WHEN 3573 THEN 'Progress-FS-Import'
        WHEN 3998 THEN 'Project Root Folder'
        WHEN 3999 THEN 'Parent_is_Root_containing_Generic_Album_on_Local_Device'
        WHEN 4000 THEN 'Parent_is_Sub-Folder_containing_Generic_Album_on_Local_Device'
        ELSE 'Type : [' || zGenAlbum.ZKIND || ']'
    END AS GenAlbumKind,

    CASE zGenAlbum.ZCLOUDLOCALSTATE
        WHEN 0 THEN 'iCloud Photos-ON=Asset_In_Shared/Other-Album/iCloud Photos-OFF=Generic_Album'
        WHEN 1 THEN 'iCloud Photos-ON=Asset_In_Generic_Album'
        ELSE 'Type : [' || zGenAlbum.ZCLOUDLOCALSTATE || ']'
    END AS GenAlbumCloudLocalState,

    zGenAlbum.ZIMPORTEDBYBUNDLEIDENTIFIER AS GenAlbumImportedByBundleIdentifier,
    zGenAlbum.ZTITLE AS GenAlbumTitle,

    strftime (
        '%F_%H:%M:%f',
        zGenAlbum.ZCREATIONDATE + 978307200,
        'unixepoch'
    ) AS GenAlbumCreationDateUtc,

    strftime (
        '%F_%H:%M:%f',
        zGenAlbum.ZCLOUDCREATIONDATE + 978307200,
        'unixepoch'
    ) AS GenAlbumCloudCreationDateUtc,

    strftime (
        '%F_%H:%M:%f',
        zGenAlbum.ZSTARTDATE + 978307200,
        'unixepoch'
    ) AS GenAlbumStartDateUtc,

    strftime (
        '%F_%H:%M:%f',
        zGenAlbum.ZENDDATE + 978307200,
        'unixepoch'
    ) AS GenAlbumEndDateUtc,

    strftime (
        '%F_%H:%M:%f',
        zGenAlbum.ZCLOUDSUBSCRIPTIONDATE + 978307200,
        'unixepoch'
    ) AS GenAlbumCloudSubscriptionDateUtc,


    hex ( zGenAlbum.ZCLOUDMETADATA ) AS GenAlbumCloudMetadataHexNSKeyedPlist,
    zGenAlbum.ZPENDINGITEMSCOUNT AS GenAlbumPendingItemsCount,

    CASE zGenAlbum.ZPENDINGITEMSTYPE
        WHEN 1 THEN 'No'
        ELSE 'Type: [' || zGenAlbum.ZPENDINGITEMSTYPE || ']'
    END AS GenAlbumPendingItemsType,

    zGenAlbum.ZCACHEDPHOTOSCOUNT AS GenAlbumCachedPhotoCount,
    zGenAlbum.ZCACHEDVIDEOSCOUNT AS GenAlbumCachedVideoCount,
    zGenAlbum.ZCACHEDCOUNT AS GenAlbumCachedCount,
    zGenAlbum.ZUUID AS GenAlbumUuid,
    zGenAlbum.ZCLOUDGUID AS GenAlbumCloudGuid,
    zCldShareAlbumInvRec.ZALBUMGUID AS CldShareAlbumInvRecAlbumGuid,
    zCldShareAlbumInvRec.ZCLOUDGUID AS CldShareAlbumInvRecCloudGuid,
    zGenAlbum.ZPROJECTRENDERUUID AS GenAlbumProjectRenderUuid,
    zGenAlbum.ZSYNCEVENTORDERKEY AS GenAlbumSyncEventOrderKey,

    CASE zGenAlbum.ZHASUNSEENCONTENT
        WHEN 0 THEN 'Has No Unseen Content'
        WHEN 1 THEN 'Has Unseen Content'
        ELSE 'Type: [' || zGenAlbum.ZHASUNSEENCONTENT || ']'
    END AS GenAlbumHasUnseenContent,

    zGenAlbum.ZUNSEENASSETSCOUNT AS GenAlbumUnseenAssetCount,

    CASE zGenAlbum.ZISOWNED
        WHEN 0 THEN 'Not Owned by Device Apple Account'
        WHEN 1 THEN 'Owned by Device Apple Account'
        ELSE 'Type: [' || zGenAlbum.ZISOWNED || ']'
    END AS GenAlbumIsOwned,

    CASE zGenAlbum.ZCLOUDRELATIONSHIPSTATE
        WHEN 0 THEN 'Cloud Album Owned by Device Apple Acnt'
        WHEN 2 THEN 'Cloud Album Not Owned by Device Apple Acnt'
        ELSE 'Type: [' || zGenAlbum.ZCLOUDRELATIONSHIPSTATE || ']'
    END AS GenAlbumCloudRelationshipState,

    CASE zGenAlbum.ZCLOUDRELATIONSHIPSTATELOCAL
        WHEN 0 THEN 'Shared Album Accessible Local Device'
        ELSE 'Type: [' || zGenAlbum.ZCLOUDRELATIONSHIPSTATELOCAL || ']'
    END AS GenAlbumCloudRelationshipStateLocal,

    zGenAlbum.ZCLOUDOWNEREMAILKEY AS GenAlbumCloudOwnerMailKey,
    zGenAlbum.ZCLOUDOWNERFIRSTNAME AS GenAlbumCloudOwnerFirstName,
    zGenAlbum.ZCLOUDOWNERLASTNAME AS GenAlbumCloudOwnerLastName,
    zGenAlbum.ZCLOUDOWNERFULLNAME AS GenAlbumCloudOwnerFullName,
    zGenAlbum.ZCLOUDPERSONID AS GenAlbumCloudPersonId,
    zGenAlbum.ZCLOUDOWNERHASHEDPERSONID AS GenAlbumCloudOwberHashedPersonId,

    CASE zGenAlbum.ZCLOUDMULTIPLECONTRIBUTORSENABLEDLOCAL
        WHEN 0 THEN 'Local Cloud Single Contributor Enabled'
        WHEN 1 THEN 'Local Cloud Multi-Contributors Enabled'
        ELSE 'Type: [' || zGenAlbum.ZCLOUDMULTIPLECONTRIBUTORSENABLEDLOCAL || ']'
    END AS GenAlbumCloudMultipleContributorsEnabledLocal,

    CASE zGenAlbum.ZCLOUDMULTIPLECONTRIBUTORSENABLED
        WHEN 0 THEN 'Single Contributor Enabled'
        WHEN 1 THEN 'Multi-Contributors Enabled'
        ELSE 'Type: [' || zGenAlbum.ZCLOUDMULTIPLECONTRIBUTORSENABLED || ']'
    END AS GenAlbumCloudMultipleContributorsEnabled,

    CASE zGenAlbum.ZCLOUDALBUMSUBTYPE
        WHEN 0 THEN 'Multi-Contributor'
        ELSE 'Type: [' || zGenAlbum.ZCLOUDALBUMSUBTYPE || ']'
    END AS GenAlbumCloudAlbumSubType,

    strftime (
        '%F_%H:%M:%f',
        zGenAlbum.ZCLOUDLASTCONTRIBUTIONDATE + 978307200,
        'unixepoch'
    ) AS GenAlbumCloudLastContributionDateUtc,

    strftime (
        '%F_%H:%M:%f',
        zGenAlbum.ZCLOUDLASTINTERESTINGCHANGEDATE + 978307200,
        'unixepoch'
    ) AS GenAlbumCloudLastInterestingChangeDateUtc,

    CASE zGenAlbum.ZCLOUDNOTIFICATIONSENABLED
        WHEN 0 THEN 'Notifications Disabled'
        WHEN 1 THEN 'Notifications Enabled'
        ELSE 'Type: [' || zGenAlbum.ZCLOUDNOTIFICATIONSENABLED || ']'
    END AS GenAlbumCloudNotificationsEnabled,

    CASE zGenAlbum.ZISPINNED
        WHEN 0 THEN 'Local Not Pinned'
        WHEN 1 THEN 'Local Pinned'
        ELSE 'Type: [' || zGenAlbum.ZISPINNED || ']'
    END AS GenAlbumIsPinned,

    CASE zGenAlbum.ZCUSTOMSORTKEY
        WHEN 0 THEN 'Sorted_Manually'
        WHEN 1 THEN 'CusSrtAsc0=Sorted_Newest_First/CusSrtAsc1=Sorted_Oldest_First'
        WHEN 5 THEN 'Sorted_by_Title'
        ELSE 'Type: [' || zGenAlbum.ZCUSTOMSORTKEY || ']'
    END AS GenAlbumCustomSortKey,

    CASE zGenAlbum.ZCUSTOMSORTASCENDING
        WHEN 0 THEN 'Sorted_Newest_First'
        WHEN 1 THEN 'Sorted_Oldest_First'
        ELSE 'Type: [' || zGenAlbum.ZCUSTOMSORTASCENDING || ']'
    END AS GenAlbumCustomSortAscending,

    CASE zGenAlbum.ZISPROTOTYPE
        WHEN 0 THEN 'Not Prototype'
        WHEN 1 THEN 'Prototype'
        ELSE 'Type: [' || zGenAlbum.ZISPROTOTYPE || ']'
    END AS GenAlbumIsProtoType,

    CASE zGenAlbum.ZPROJECTDOCUMENTTYPE
        WHEN 0 THEN 'Still Testing'
        ELSE 'Type: [' || zGenAlbum.ZPROJECTDOCUMENTTYPE || ']'
    END AS GenAlbumProjectDocumentType,

    CASE zGenAlbum.ZCUSTOMQUERYTYPE
        WHEN 0 THEN 'Still Testing'
        ELSE 'Type: [' || zGenAlbum.ZCUSTOMQUERYTYPE || ']'
    END AS GenAlbumCustomQueryType,

    CASE zGenAlbum.ZTRASHEDSTATE
        WHEN 0 THEN 'Not In Trash'
        WHEN 1 THEN 'Album In Trash'
        ELSE 'Type: [' || zGenAlbum.ZTRASHEDSTATE || ']'
    END AS GenAlbumTrashedState,

    strftime (
        '%F_%H:%M:%f',
        zGenAlbum.ZTRASHEDDATE + 978307200,
        'unixepoch'
    ) AS GenAlbumTrashedDateUtc,

    CASE zGenAlbum.ZCLOUDDELETESTATE
        WHEN 0 THEN 'Cloud Not Deleted'
        WHEN 1 THEN 'Cloud Album Deleted'
        ELSE 'Type: [' || zGenAlbum.ZCLOUDDELETESTATE || ']'
    END AS GenAlbumCloudDeleteState,

    CASE zGenAlbum.ZCLOUDOWNERISWHITELISTED
        WHEN 0 THEN 'Cloud Owner Not Whitelisted'
        WHEN 1 THEN 'Cloud Owner Whitelisted'
        ELSE 'Type: [' || zGenAlbum.ZCLOUDOWNERISWHITELISTED || ']'
    END AS GenAlbumCloudOwnerIsWhiteListed,

    CASE zGenAlbum.ZCLOUDPUBLICURLENABLEDLOCAL
        WHEN 0 THEN 'Cloud Local Public URL Disabled'
        WHEN 1 THEN 'Cloud Local has Public URL Enabled'
        ELSE 'Type: [' || zGenAlbum.ZCLOUDPUBLICURLENABLEDLOCAL || ']'
    END AS GenAlbumCloudPublicUrlEnabledLocal,

    CASE zGenAlbum.ZCLOUDPUBLICURLENABLED
        WHEN 0 THEN 'Cloud Public URL Disabled'
        WHEN 1 THEN 'Cloud Public URL Enabled'
        ELSE 'Type: [' || zGenAlbum.ZCLOUDPUBLICURLENABLED || ']'
    END AS GenAlbumCloudPublicUrlEnabled,

    zGenAlbum.ZPUBLICURL AS GenAlbumPublicUrl,
    zGenAlbum.ZKEYASSETFACETHUMBNAILINDEX AS GenAlbumKeyAssetFaceThumbnailIndex,
    zGenAlbum.ZPROJECTEXTENSIONIDENTIFIER AS GenAlbumProjectExtensionIdentifier,
    zGenAlbum.ZUSERQUERYDATA AS GenAlbumUserQueryData,
    zGenAlbum.ZCUSTOMQUERYPARAMETERS AS GenAlbumCustomQueryParameters,
    zGenAlbum.ZPROJECTDATA AS GenAlbumProjectData,

    zGenAlbum.ZSEARCHINDEXREBUILDSTATE AS GenAlbumSearchIndexRebuildState,
A
    CASE zGenAlbum.ZDUPLICATETYPE
        WHEN 1 THEN 'Duplicate Asset Pending Merge'
        ELSE 'Type: [' || zGenAlbum.ZDUPLICATETYPE || ']'
    END AS GenAlbumDuplicateType,

    zGenAlbum.ZPRIVACYSTATE AS GenAlbumPrivacyState,
    zAlbumList.ZUUID AS AlbumListUuid,
    z28AlbumLists.Z_2ALBUMLISTS AS 28AlbumLists2AlbumLists,
    z28AlbumLists.Z_FOK_28ALBUMS AS 28AlbumListsFok28Albums,
    zAlbumList.Z_PK AS AlbumListPk,
    zAlbumList.Z_ENT AS AlbumListEnt,
    zAlbumList.Z_OPT AS AlbumListOpt,
    zAlbumList.ZIDENTIFIER AS AlbumListIdentifier,

    CASE zAlbumList.ZNEEDSREORDERINGNUMBER
        WHEN 1 THEN 'Yes'
        ELSE 'Type: [' || zAlbumList.ZNEEDSREORDERINGNUMBER || ']'
    END AS AlbumListNeedsReorderingNumber,

    zCldShareAlbumInvRec.ZALBUM AS CldShareAlbumInvRecAlbum,
    zCldShareAlbumInvRec.Z_PK AS CldShareAlbumInvRecPk,
    zCldShareAlbumInvRec.Z_ENT AS CldShareAlbumInvRecEnt,
    zCldShareAlbumInvRec.Z_OPT AS CldShareAlbumInvRecOpt,
    zCldShareAlbumInvRec.Z_FOK_ALBUM AS CldShareAlbumInvRecFokAlbum,

    CASE zCldShareAlbumInvRec.ZISMINE
        WHEN 0 THEN 'Not My Invitation'
        WHEN 1 THEN 'My Invitation'
        ELSE 'Type: [' || zCldShareAlbumInvRec.ZISMINE || ']'
    END AS CldShareAlbumInvRecIsMine,

    zCldShareAlbumInvRec.ZINVITATIONSTATELOCAL AS CldShareAlbumInvRecInvitationStateLocal,

    CASE zCldShareAlbumInvRec.ZINVITATIONSTATE
        WHEN 1 THEN 'Shared Album Invitation Pending'
        WHEN 2 THEN 'Shared Album Invitation Accepted'
        WHEN 3 THEN 'Shared Album Invitation Declined'
        ELSE 'Type : [' || zCldShareAlbumInvRec.ZINVITATIONSTATE || ']'
    END AS CldShareAlbumInvRecInvitationState,

    strftime (
        '%F_%H:%M:%f',
        zCldShareAlbumInvRec.ZINVITEESUBSCRIPTIONDATE + 978307200,
        'unixepoch'
    ) AS CldShareAlbumInvRecInviteeSubscriptionDateUtc,

    zCldShareAlbumInvRec.ZINVITEEFIRSTNAME AS CldShareAlbumInvRecInviteeFirstName,
    zCldShareAlbumInvRec.ZINVITEELASTNAME AS CldShareAlbumInvRecInviteeLastName,
    zCldShareAlbumInvRec.ZINVITEEFULLNAME AS CldShareAlbumInvRecInviteeFullName,
    zCldShareAlbumInvRec.ZINVITEEHASHEDPERSONID AS CldShareAlbumInvRecInviteeHashedPersonId,
    zCldShareAlbumInvRec.ZINVITEEEMAILKEY AS CldShareAlbumInvRecInviteeEmailKey


FROM ZGENERICALBUM zGenAlbum

    LEFT JOIN Z_28ALBUMLISTS z28AlbumLists ON z28AlbumLists.Z_28ALBUMS = zGenAlbum.Z_PK
    LEFT JOIN ZALBUMLIST zAlbumList ON zAlbumList.Z_PK = z28AlbumLists.Z_2ALBUMLISTS
    LEFT JOIN ZGENERICALBUM ParentzGenAlbum ON ParentzGenAlbum.Z_PK = zGenAlbum.ZPARENTFOLDER
    LEFT JOIN ZCLOUDSHAREDALBUMINVITATIONRECORD zCldShareAlbumInvRec ON zGenAlbum.Z_PK = zCldShareAlbumInvRec.ZALBUM


ORDER BY 'zGenAlbum-zPK=26AlbumLists=26Albums'