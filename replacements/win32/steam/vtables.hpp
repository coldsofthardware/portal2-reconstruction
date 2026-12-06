#pragma once

#include "abi.hpp"

#ifdef SendMessage
#undef SendMessage
#endif

namespace steam {

void *stub_interface();

// Only the ABI-visible address point and each method signature matter here.
// These types deliberately have no virtual destructor.
struct GameId { std::uint64_t value; };
struct StringArray { const char *const *strings; std::int32_t count; };
static_assert(sizeof(StringArray) == 8);

using WarningHook = void (*)(int, const char *);
using PostResultHook = void (*)(Call, void *, std::uint32_t, int);
using IsRegisteredHook = bool (*)(int);


#if defined(_WIN32)
#pragma pack(push, 8)
#else
#pragma pack(push, 4)
#endif
struct FriendGameInfo_t {
    std::uint64_t m_gameID;
    std::uint32_t m_unGameIP;
    std::uint16_t m_usGamePort;
    std::uint16_t m_usQueryPort;
    std::uint64_t m_steamIDLobby;
};
static_assert(sizeof(FriendGameInfo_t) == 24);
struct LeaderboardEntry_t {
    std::uint64_t m_steamIDUser;
    std::int32_t m_nGlobalRank;
    std::int32_t m_nScore;
    std::int32_t m_cDetails;
    std::uint64_t m_hUGC;
};
#pragma pack(pop)
#if defined(_WIN32)
static_assert(sizeof(LeaderboardEntry_t) == 32 && offsetof(LeaderboardEntry_t, m_hUGC) == 24);
#else
static_assert(sizeof(LeaderboardEntry_t) == 28 && offsetof(LeaderboardEntry_t, m_hUGC) == 20);
#endif
struct P2PSessionState_t;


#pragma pack(push, 1)
struct ControllerAnalogActionData {
    int mode;
    float x;
    float y;
    bool active;
};
struct ControllerDigitalActionData {
    bool state;
    bool active;
};
#pragma pack(pop)

struct Controller003 {
    virtual bool Init() { return true; }
    virtual bool Shutdown() { return true; }
    virtual void RunFrame() {}
    virtual int GetConnectedControllers(std::uint64_t *) { return 0; }
    virtual bool ShowBindingPanel(std::uint64_t) { return false; }
    virtual std::uint64_t GetActionSetHandle(const char *) { return 0; }
    virtual void ActivateActionSet(std::uint64_t, std::uint64_t) {}
    virtual std::uint64_t GetCurrentActionSet(std::uint64_t) { return 0; }
    virtual std::uint64_t GetDigitalActionHandle(const char *) { return 0; }
    virtual ControllerDigitalActionData GetDigitalActionData(std::uint64_t, std::uint64_t) { return {}; }
    virtual int GetDigitalActionOrigins(std::uint64_t, std::uint64_t, std::uint64_t, int *) { return 0; }
    virtual std::uint64_t GetAnalogActionHandle(const char *) { return 0; }
    virtual ControllerAnalogActionData GetAnalogActionData(std::uint64_t, std::uint64_t) { return {}; }
    virtual int GetAnalogActionOrigins(std::uint64_t, std::uint64_t, std::uint64_t, int *) { return 0; }
    virtual void StopAnalogActionMomentum(std::uint64_t, std::uint64_t) {}
    virtual void TriggerHapticPulse(std::uint64_t, int, std::uint16_t) {}
};

using HTTPRequestHandle = std::uint32_t;
using HTTPCookieContainerHandle = std::uint32_t;
using SteamItemInstanceID = std::uint64_t;
using SteamItemDef = std::int32_t;
using SteamInventoryResult = std::int32_t;

struct HTTP002 {
    virtual HTTPRequestHandle CreateHTTPRequest(int, const char *) { return 0; }  // 0
    virtual bool SetHTTPRequestContextValue(HTTPRequestHandle, std::uint64_t) { return false; }  // 1
    virtual bool SetHTTPRequestNetworkActivityTimeout(HTTPRequestHandle, std::uint32_t) { return false; }  // 2
    virtual bool SetHTTPRequestHeaderValue(HTTPRequestHandle, const char *, const char *) { return false; }  // 3
    virtual bool SetHTTPRequestGetOrPostParameter(HTTPRequestHandle, const char *, const char *) { return false; }  // 4
    virtual bool SendHTTPRequest(HTTPRequestHandle, Call *call) { if (call) *call = 0; return false; }  // 5
    virtual bool SendHTTPRequestAndStreamResponse(HTTPRequestHandle, Call *call) { if (call) *call = 0; return false; }  // 6
    virtual bool DeferHTTPRequest(HTTPRequestHandle) { return false; }  // 7
    virtual bool PrioritizeHTTPRequest(HTTPRequestHandle) { return false; }  // 8
    virtual bool GetHTTPResponseHeaderSize(HTTPRequestHandle, const char *, std::uint32_t *size) { if (size) *size = 0; return false; }  // 9
    virtual bool GetHTTPResponseHeaderValue(HTTPRequestHandle, const char *, std::uint8_t *, std::uint32_t) { return false; }  // 10
    virtual bool GetHTTPResponseBodySize(HTTPRequestHandle, std::uint32_t *size) { if (size) *size = 0; return false; }  // 11
    virtual bool GetHTTPResponseBodyData(HTTPRequestHandle, std::uint8_t *, std::uint32_t) { return false; }  // 12
    virtual bool GetHTTPStreamingResponseBodyData(HTTPRequestHandle, std::uint32_t, std::uint8_t *, std::uint32_t) { return false; }  // 13
    virtual bool ReleaseHTTPRequest(HTTPRequestHandle) { return false; }  // 14
    virtual bool GetHTTPDownloadProgressPct(HTTPRequestHandle, float *percent) { if (percent) *percent = 0.0f; return false; }  // 15
    virtual bool SetHTTPRequestRawPostBody(HTTPRequestHandle, const char *, std::uint8_t *, std::uint32_t) { return false; }  // 16
    virtual HTTPCookieContainerHandle CreateCookieContainer(bool) { return 0; }  // 17
    virtual bool ReleaseCookieContainer(HTTPCookieContainerHandle) { return false; }  // 18
    virtual bool SetCookie(HTTPCookieContainerHandle, const char *, const char *, const char *) { return false; }  // 19
    virtual bool SetHTTPRequestCookieContainer(HTTPRequestHandle, HTTPCookieContainerHandle) { return false; }  // 20
    virtual bool SetHTTPRequestUserAgentInfo(HTTPRequestHandle, const char *) { return false; }  // 21
    virtual bool SetHTTPRequestRequiresVerifiedCertificate(HTTPRequestHandle, bool) { return false; }  // 22
    virtual bool SetHTTPRequestAbsoluteTimeoutMS(HTTPRequestHandle, std::uint32_t) { return false; }  // 23
    virtual bool GetHTTPRequestWasTimedOut(HTTPRequestHandle, bool *timed_out) { if (timed_out) *timed_out = false; return false; }  // 24
};

struct Inventory001 {
    virtual int GetResultStatus(SteamInventoryResult) { return 2; }  // 0: generic failure
    virtual bool GetResultItems(SteamInventoryResult, void *, std::uint32_t *count) { if (count) *count = 0; return false; }  // 1
    virtual std::uint32_t GetResultTimestamp(SteamInventoryResult) { return 0; }  // 2
    virtual bool CheckResultSteamID(SteamInventoryResult, SteamId) { return false; }  // 3
    virtual void DestroyResult(SteamInventoryResult) {}  // 4
    virtual bool GetAllItems(SteamInventoryResult *result) { if (result) *result = -1; return false; }  // 5
    virtual bool GetItemsByID(SteamInventoryResult *result, const SteamItemInstanceID *, std::uint32_t) { if (result) *result = -1; return false; }  // 6
    virtual bool SerializeResult(SteamInventoryResult, void *, std::uint32_t *size) { if (size) *size = 0; return false; }  // 7
    virtual bool DeserializeResult(SteamInventoryResult *result, const void *, std::uint32_t, bool) { if (result) *result = -1; return false; }  // 8
    virtual bool GenerateItems(SteamInventoryResult *result, const SteamItemDef *, const std::uint32_t *, std::uint32_t) { if (result) *result = -1; return false; }  // 9
    virtual bool GrantPromoItems(SteamInventoryResult *result) { if (result) *result = -1; return false; }  // 10
    virtual bool AddPromoItem(SteamInventoryResult *result, SteamItemDef) { if (result) *result = -1; return false; }  // 11
    virtual bool AddPromoItems(SteamInventoryResult *result, const SteamItemDef *, std::uint32_t) { if (result) *result = -1; return false; }  // 12
    virtual bool ConsumeItem(SteamInventoryResult *result, SteamItemInstanceID, std::uint32_t) { if (result) *result = -1; return false; }  // 13
    virtual bool ExchangeItems(SteamInventoryResult *result, const SteamItemDef *, const std::uint32_t *, std::uint32_t,
                               const SteamItemInstanceID *, const std::uint32_t *, std::uint32_t) { if (result) *result = -1; return false; }  // 14
    virtual bool TransferItemQuantity(SteamInventoryResult *result, SteamItemInstanceID, std::uint32_t, SteamItemInstanceID) { if (result) *result = -1; return false; }  // 15
    virtual void SendItemDropHeartbeat() {}  // 16
    virtual bool TriggerItemDrop(SteamInventoryResult *result, SteamItemDef) { if (result) *result = -1; return false; }  // 17
    virtual bool TradeItems(SteamInventoryResult *result, SteamId, const SteamItemInstanceID *, const std::uint32_t *, std::uint32_t,
                            const SteamItemInstanceID *, const std::uint32_t *, std::uint32_t) { if (result) *result = -1; return false; }  // 18
    virtual bool LoadItemDefinitions() { return true; }  // 19
    virtual bool GetItemDefinitionIDs(SteamItemDef *, std::uint32_t *count) { if (count) *count = 0; return true; }  // 20
    virtual bool GetItemDefinitionProperty(SteamItemDef, const char *, char *, std::uint32_t *size) { if (size) *size = 0; return false; }  // 21
};

struct MatchmakingServers002 {
    virtual void *RequestInternetServerList(AppId, void **, std::uint32_t, void *) { return nullptr; }  // 0
    virtual void *RequestLANServerList(AppId, void *) { return nullptr; }  // 1
    virtual void *RequestFriendsServerList(AppId, void **, std::uint32_t, void *) { return nullptr; }  // 2
    virtual void *RequestFavoritesServerList(AppId, void **, std::uint32_t, void *) { return nullptr; }  // 3
    virtual void *RequestHistoryServerList(AppId, void **, std::uint32_t, void *) { return nullptr; }  // 4
    virtual void *RequestSpectatorServerList(AppId, void **, std::uint32_t, void *) { return nullptr; }  // 5
    virtual void ReleaseRequest(void *) {}  // 6
    virtual void *GetServerDetails(void *, int) { return nullptr; }  // 7
    virtual void CancelQuery(void *) {}  // 8
    virtual void RefreshQuery(void *) {}  // 9
    virtual bool IsRefreshing(void *) { return false; }  // 10
    virtual int GetServerCount(void *) { return 0; }  // 11
    virtual void RefreshServer(void *, int) {}  // 12
    virtual int PingServer(std::uint32_t, std::uint16_t, void *) { return -1; }  // 13
    virtual int PlayerDetails(std::uint32_t, std::uint16_t, void *) { return -1; }  // 14
    virtual int ServerRules(std::uint32_t, std::uint16_t, void *) { return -1; }  // 15
    virtual void CancelServerQuery(int) {}  // 16
};

struct Client017 {
    virtual Handle CreateSteamPipe();  // 0
    virtual bool BReleaseSteamPipe(Handle) { return {}; }  // 1
    virtual Handle ConnectToGlobalUser(Handle hSteamPipe);  // 2
    virtual Handle CreateLocalUser(Handle *, int) { return {}; }  // 3
    virtual void ReleaseUser(Handle, Handle) {}  // 4
    virtual void * GetISteamUser(Handle hSteamUser, Handle hSteamPipe, const char *pchVersion);  // 5
    virtual void * GetISteamGameServer(Handle, Handle, const char *);  // 6
    virtual void SetLocalIPBinding(std::uint32_t, std::uint16_t) {}  // 7
    virtual void * GetISteamFriends(Handle hSteamUser, Handle hSteamPipe, const char *pchVersion);  // 8
    virtual void * GetISteamUtils(Handle hSteamPipe, const char *pchVersion);  // 9
    virtual void * GetISteamMatchmaking(Handle hSteamUser, Handle hSteamPipe, const char *pchVersion);  // 10
    virtual void * GetISteamMatchmakingServers(Handle, Handle, const char *);  // 11
    virtual void * GetISteamGenericInterface(Handle hSteamUser, Handle hSteamPipe, const char *pchVersion);  // 12
    virtual void * GetISteamUserStats(Handle hSteamUser, Handle hSteamPipe, const char *pchVersion);  // 13
    virtual void * GetISteamGameServerStats(Handle, Handle, const char *);  // 14
    virtual void * GetISteamApps(Handle hSteamUser, Handle hSteamPipe, const char *pchVersion);  // 15
    virtual void * GetISteamNetworking(Handle hSteamUser, Handle hSteamPipe, const char *pchVersion);  // 16
    virtual void * GetISteamRemoteStorage(Handle hSteamuser, Handle hSteamPipe, const char *pchVersion);  // 17
    virtual void * GetISteamScreenshots(Handle, Handle, const char *) { return stub_interface(); }  // 18
    virtual void RunFrame() {}  // 19
    virtual std::uint32_t GetIPCCallCount() { return {}; }  // 20
    virtual void SetWarningMessageHook(WarningHook) {}  // 21
    virtual bool BShutdownIfAllPipesClosed() { return {}; }  // 22
    virtual void * GetISteamHTTP(Handle, Handle, const char *);  // 23
    virtual void * GetISteamUnifiedMessages(Handle, Handle, const char *) { return stub_interface(); }  // 24
    virtual void * GetISteamController(Handle hSteamUser, Handle hSteamPipe, const char *pchVersion);  // 25
    virtual void * GetISteamUGC(Handle hSteamUser, Handle hSteamPipe, const char *pchVersion);  // 26
    virtual void * GetISteamAppList(Handle, Handle, const char *) { return stub_interface(); }  // 27
    virtual void * GetISteamMusic(Handle, Handle, const char *) { return stub_interface(); }  // 28
    virtual void * GetISteamMusicRemote(Handle, Handle, const char *) { return stub_interface(); }  // 29
    virtual void * GetISteamHTMLSurface(Handle, Handle, const char *) { return stub_interface(); }  // 30
    virtual void Set_SteamAPI_CPostAPIResultInProcess(PostResultHook) {}  // 31
    virtual void Remove_SteamAPI_CPostAPIResultInProcess(PostResultHook) {}  // 32
    virtual void Set_SteamAPI_CCheckCallbackRegisteredInProcess(IsRegisteredHook) {}  // 33
    virtual void * GetISteamInventory(Handle, Handle, const char *);  // 34
    virtual void * GetISteamVideo(Handle, Handle, const char *) { return stub_interface(); }  // 35
};

struct User018 {
    virtual Handle GetHSteamUser();  // 0
    virtual bool BLoggedOn();  // 1
    virtual SteamId GetSteamID();  // 2
    virtual int InitiateGameConnection(void *, int, SteamId, std::uint32_t, std::uint16_t, bool) { return {}; }  // 3
    virtual void TerminateGameConnection(std::uint32_t, std::uint16_t) {}  // 4
    virtual void TrackAppUsageEvent(GameId, int, const char *) {}  // 5
    virtual bool GetUserDataFolder(char *, int) { return {}; }  // 6
    virtual void StartVoiceRecording() {}  // 7
    virtual void StopVoiceRecording() {}  // 8
    virtual int GetAvailableVoice(std::uint32_t *pcbCompressed, std::uint32_t *pcbUncompressed, std::uint32_t nUncompressedVoiceDesiredSampleRate);  // 9
    virtual int GetVoice(bool bWantCompressed, void *pDestBuffer, std::uint32_t cbDestBufferSize, std::uint32_t *nBytesWritten, bool bWantUncompressed, void *pUncompressedDestBuffer, std::uint32_t cbUncompressedDestBufferSize, std::uint32_t *nUncompressBytesWritten, std::uint32_t nUncompressedVoiceDesiredSampleRate);  // 10
    virtual int DecompressVoice(const void *pCompressed, std::uint32_t cbCompressed, void *pDestBuffer, std::uint32_t cbDestBufferSize, std::uint32_t *nBytesWritten, std::uint32_t nDesiredSampleRate);  // 11
    virtual std::uint32_t GetVoiceOptimalSampleRate() { return {}; }  // 12
    virtual std::uint32_t GetAuthSessionTicket(void *pTicket, int cbMaxTicket, std::uint32_t *pcbTicket);  // 13
    virtual int BeginAuthSession(const void *, int, SteamId) { return 1; }  // 14
    virtual void EndAuthSession(SteamId) {}  // 15
    virtual void CancelAuthTicket(std::uint32_t) {}  // 16
    virtual int UserHasLicenseForApp(SteamId, AppId) { return 2; }  // 17
    virtual bool BIsBehindNAT() { return {}; }  // 18
    virtual void AdvertiseGame(SteamId, std::uint32_t, std::uint16_t) {}  // 19
    virtual Call RequestEncryptedAppTicket(void *, int) { return {}; }  // 20
    virtual bool GetEncryptedAppTicket(void *pTicket, int cbMaxTicket, std::uint32_t *pcbTicket);  // 21
    virtual int GetGameBadgeLevel(int, bool) { return {}; }  // 22
    virtual int GetPlayerSteamLevel() { return {}; }  // 23
    virtual Call RequestStoreAuthURL(const char *) { return {}; }  // 24
    virtual void LogOn(bool) {}  // 25
    virtual void LogOnAndLinkSteamAccountToPSN(bool, const char *, const char *) {}  // 26
    virtual void LogOnAndCreateNewSteamAccountIfNeeded(bool) {}  // 27
    virtual SteamId GetConsoleSteamID() { return {}; }  // 28
};

struct Utils007 {
    virtual std::uint32_t GetSecondsSinceAppActive() { return {}; }  // 0
    virtual std::uint32_t GetSecondsSinceComputerActive() { return {}; }  // 1
    virtual int GetConnectedUniverse();  // 2
    virtual std::uint32_t GetServerRealTime() { return {}; }  // 3
    virtual const char * GetIPCountry() { return {}; }  // 4
    virtual bool GetImageSize(int, std::uint32_t *, std::uint32_t *) { return {}; }  // 5
    virtual bool GetImageRGBA(int, std::uint8_t *, int) { return {}; }  // 6
    virtual bool GetCSERIPPort(std::uint32_t *, std::uint16_t *) { return {}; }  // 7
    virtual std::uint8_t GetCurrentBatteryPower() { return {}; }  // 8
    virtual std::uint32_t GetAppID();  // 9
    virtual void SetOverlayNotificationPosition(int) {}  // 10
    virtual bool IsAPICallCompleted(Call, bool *) { return {}; }  // 11
    virtual int GetAPICallFailureReason(Call) { return 2; }  // 12
    virtual bool GetAPICallResult(Call, void *, int, int, bool *) { return {}; }  // 13
    virtual void RunFrame() {}  // 14
    virtual std::uint32_t GetIPCCallCount() { return {}; }  // 15
    virtual void SetWarningMessageHook(WarningHook) {}  // 16
    virtual bool IsOverlayEnabled() { return {}; }  // 17
    virtual bool BOverlayNeedsPresent() { return {}; }  // 18
    virtual Call CheckFileSignature(const char *) { return {}; }  // 19
    virtual void PostPS3SysutilCallback(std::uint64_t, std::uint64_t, void*) {}  // 20
    virtual bool BIsReadyToShutdown() { return {}; }  // 21
    virtual bool BIsPSNOnline() { return {}; }  // 22
    virtual void SetPSNGameBootInviteStrings(const char *, const char *) {}  // 23
    virtual bool ShowGamepadTextInput(int, int, const char *, std::uint32_t, const char *) { return {}; }  // 24
    virtual std::uint32_t GetEnteredGamepadTextLength() { return {}; }  // 25
    virtual bool GetEnteredGamepadTextInput(char *, std::uint32_t) { return {}; }  // 26
    virtual const char * GetSteamUILanguage() { return {}; }  // 27
    virtual bool IsSteamRunningInVR() { return {}; }  // 28
};

struct Apps007 {
    virtual bool BIsSubscribed() { return {}; }  // 0
    virtual bool BIsLowViolence() { return {}; }  // 1
    virtual bool BIsCybercafe() { return {}; }  // 2
    virtual bool BIsVACBanned() { return {}; }  // 3
    virtual const char * GetCurrentGameLanguage() { return {}; }  // 4
    virtual const char * GetAvailableGameLanguages() { return {}; }  // 5
    virtual bool BIsSubscribedApp(AppId) { return {}; }  // 6
    virtual bool BIsDlcInstalled(AppId) { return {}; }  // 7
    virtual std::uint32_t GetEarliestPurchaseUnixTime(AppId) { return {}; }  // 8
    virtual bool BIsSubscribedFromFreeWeekend() { return {}; }  // 9
    virtual int GetDLCCount() { return {}; }  // 10
    virtual bool BGetDLCDataByIndex(int, AppId *, bool *, char *, int) { return {}; }  // 11
    virtual void InstallDLC(AppId) {}  // 12
    virtual void UninstallDLC(AppId) {}  // 13
    virtual void RequestAppProofOfPurchaseKey(AppId) {}  // 14
    virtual bool GetCurrentBetaName(char *, int) { return {}; }  // 15
    virtual bool MarkContentCorrupt(bool) { return {}; }  // 16
    virtual std::uint32_t GetInstalledDepots(AppId, AppId *, std::uint32_t) { return {}; }  // 17
    virtual std::uint32_t GetAppInstallDir(AppId, char *, std::uint32_t) { return {}; }  // 18
    virtual bool BIsAppInstalled(AppId) { return {}; }  // 19
    virtual SteamId GetAppOwner() { return {}; }  // 20
    virtual const char * GetLaunchQueryParam(const char *) { return {}; }  // 21
    virtual bool GetDlcDownloadProgress(AppId, std::uint64_t *, std::uint64_t *) { return {}; }  // 22
    virtual int GetAppBuildId() { return {}; }  // 23
    virtual Call RegisterActivationCode(const char *) { return {}; }  // 24
};

struct Friends015 {
    virtual const char * GetPersonaName();  // 0
    virtual Call SetPersonaName(const char *) { return {}; }  // 1
    virtual int GetPersonaState();  // 2
    virtual int GetFriendCount(int);  // 3
    virtual SteamId GetFriendByIndex(int, int);  // 4
    virtual int GetFriendRelationship(SteamId);  // 5
    virtual int GetFriendPersonaState(SteamId);  // 6
    virtual const char * GetFriendPersonaName(SteamId steamIDFriend);  // 7
    virtual bool GetFriendGamePlayed(SteamId, FriendGameInfo_t *);  // 8
    virtual const char * GetFriendPersonaNameHistory(SteamId, int) { return {}; }  // 9
    virtual int GetFriendSteamLevel(SteamId) { return {}; }  // 10
    virtual const char * GetPlayerNickname(SteamId) { return {}; }  // 11
    virtual int GetFriendsGroupCount() { return {}; }  // 12
    virtual std::int16_t GetFriendsGroupIDByIndex(int) { return -1; }  // 13
    virtual const char * GetFriendsGroupName(std::int16_t) { return {}; }  // 14
    virtual int GetFriendsGroupMembersCount(std::int16_t) { return {}; }  // 15
    virtual void GetFriendsGroupMembersList(std::int16_t, SteamId *, int) {}  // 16
    virtual bool HasFriend(SteamId, int);  // 17
    virtual int GetClanCount() { return {}; }  // 18
    virtual SteamId GetClanByIndex(int) { return {}; }  // 19
    virtual const char * GetClanName(SteamId) { return {}; }  // 20
    virtual const char * GetClanTag(SteamId) { return {}; }  // 21
    virtual bool GetClanActivityCounts(SteamId, int *, int *, int *) { return {}; }  // 22
    virtual Call DownloadClanActivityCounts(SteamId *, int) { return {}; }  // 23
    virtual int GetFriendCountFromSource(SteamId) { return {}; }  // 24
    virtual SteamId GetFriendFromSourceByIndex(SteamId, int) { return {}; }  // 25
    virtual bool IsUserInSource(SteamId, SteamId) { return {}; }  // 26
    virtual void SetInGameVoiceSpeaking(SteamId, bool) {}  // 27
    virtual void ActivateGameOverlay(const char *) {}  // 28
    virtual void ActivateGameOverlayToUser(const char *, SteamId) {}  // 29
    virtual void ActivateGameOverlayToWebPage(const char *) {}  // 30
    virtual void ActivateGameOverlayToStore(AppId, int) {}  // 31
    virtual void SetPlayedWith(SteamId) {}  // 32
    virtual void ActivateGameOverlayInviteDialog(SteamId) {}  // 33
    virtual int GetSmallFriendAvatar(SteamId) { return {}; }  // 34
    virtual int GetMediumFriendAvatar(SteamId) { return {}; }  // 35
    virtual int GetLargeFriendAvatar(SteamId) { return {}; }  // 36
    virtual bool RequestUserInformation(SteamId, bool) { return {}; }  // 37
    virtual Call RequestClanOfficerList(SteamId) { return {}; }  // 38
    virtual SteamId GetClanOwner(SteamId) { return {}; }  // 39
    virtual int GetClanOfficerCount(SteamId) { return {}; }  // 40
    virtual SteamId GetClanOfficerByIndex(SteamId, int) { return {}; }  // 41
    virtual std::uint32_t GetUserRestrictions() { return {}; }  // 42
    virtual bool SetRichPresence(const char *, const char *);  // 43
    virtual void ClearRichPresence();  // 44
    virtual const char * GetFriendRichPresence(SteamId, const char *);  // 45
    virtual int GetFriendRichPresenceKeyCount(SteamId) { return {}; }  // 46
    virtual const char * GetFriendRichPresenceKeyByIndex(SteamId, int) { return {}; }  // 47
    virtual void RequestFriendRichPresence(SteamId) {}  // 48
    virtual bool InviteUserToGame(SteamId, const char *) { return {}; }  // 49
    virtual int GetCoplayFriendCount() { return {}; }  // 50
    virtual SteamId GetCoplayFriend(int) { return {}; }  // 51
    virtual int GetFriendCoplayTime(SteamId) { return {}; }  // 52
    virtual AppId GetFriendCoplayGame(SteamId) { return {}; }  // 53
    virtual Call JoinClanChatRoom(SteamId) { return {}; }  // 54
    virtual bool LeaveClanChatRoom(SteamId) { return {}; }  // 55
    virtual int GetClanChatMemberCount(SteamId) { return {}; }  // 56
    virtual SteamId GetChatMemberByIndex(SteamId, int) { return {}; }  // 57
    virtual bool SendClanChatMessage(SteamId, const char *) { return {}; }  // 58
    virtual int GetClanChatMessage(SteamId, int, void *, int, int *, SteamId *) { return {}; }  // 59
    virtual bool IsClanChatAdmin(SteamId, SteamId) { return {}; }  // 60
    virtual bool IsClanChatWindowOpenInSteam(SteamId) { return {}; }  // 61
    virtual bool OpenClanChatWindowInSteam(SteamId) { return {}; }  // 62
    virtual bool CloseClanChatWindowInSteam(SteamId) { return {}; }  // 63
    virtual bool SetListenForFriendsMessages(bool) { return {}; }  // 64
    virtual bool ReplyToFriendMessage(SteamId, const char *) { return {}; }  // 65
    virtual int GetFriendMessage(SteamId, int, void *, int, int *) { return {}; }  // 66
    virtual Call GetFollowerCount(SteamId) { return {}; }  // 67
    virtual Call IsFollowing(SteamId) { return {}; }  // 68
    virtual Call EnumerateFollowingList(std::uint32_t) { return {}; }  // 69
};

struct Coordinator001 {
    virtual int SendMessage(std::uint32_t unMsgType, const void *pubData, std::uint32_t cubData);  // 0
    virtual bool IsMessageAvailable(std::uint32_t *pcubMsgSize);  // 1
    virtual int RetrieveMessage(std::uint32_t *punMsgType, void *pubDest, std::uint32_t cubDest, std::uint32_t *pcubMsgSize);  // 2
};

struct Matchmaking009 {
    virtual int GetFavoriteGameCount() { return {}; }  // 0
    virtual bool GetFavoriteGame(int, AppId *, std::uint32_t *, std::uint16_t *, std::uint16_t *, std::uint32_t *, std::uint32_t *) { return {}; }  // 1
    virtual int AddFavoriteGame(AppId, std::uint32_t, std::uint16_t, std::uint16_t, std::uint32_t, std::uint32_t) { return {}; }  // 2
    virtual bool RemoveFavoriteGame(AppId, std::uint32_t, std::uint16_t, std::uint16_t, std::uint32_t) { return {}; }  // 3
    virtual Call RequestLobbyList();  // 4
    virtual void AddRequestLobbyListStringFilter(const char *, const char *, int) {}  // 5
    virtual void AddRequestLobbyListNumericalFilter(const char *, int, int) {}  // 6
    virtual void AddRequestLobbyListNearValueFilter(const char *, int) {}  // 7
    virtual void AddRequestLobbyListFilterSlotsAvailable(int) {}  // 8
    virtual void AddRequestLobbyListDistanceFilter(int) {}  // 9
    virtual void AddRequestLobbyListResultCountFilter(int) {}  // 10
    virtual void AddRequestLobbyListCompatibleMembersFilter(SteamId) {}  // 11
    virtual SteamId GetLobbyByIndex(int);  // 12
    virtual Call CreateLobby(int, int);  // 13
    virtual Call JoinLobby(SteamId);  // 14
    virtual void LeaveLobby(SteamId);  // 15
    virtual bool InviteUserToLobby(SteamId, SteamId);  // 16
    virtual int GetNumLobbyMembers(SteamId);  // 17
    virtual SteamId GetLobbyMemberByIndex(SteamId, int);  // 18
    virtual const char * GetLobbyData(SteamId, const char *);  // 19
    virtual bool SetLobbyData(SteamId, const char *, const char *);  // 20
    virtual int GetLobbyDataCount(SteamId);  // 21
    virtual bool GetLobbyDataByIndex(SteamId, int, char *, int, char *, int);  // 22
    virtual bool DeleteLobbyData(SteamId, const char *);  // 23
    virtual const char * GetLobbyMemberData(SteamId, SteamId, const char *);  // 24
    virtual void SetLobbyMemberData(SteamId, const char *, const char *);  // 25
    virtual bool SendLobbyChatMsg(SteamId, const void *, int);  // 26
    virtual int GetLobbyChatEntry(SteamId, int, SteamId *, void *, int, int *);  // 27
    virtual bool RequestLobbyData(SteamId);  // 28
    virtual void SetLobbyGameServer(SteamId, std::uint32_t, std::uint16_t, SteamId);  // 29
    virtual bool GetLobbyGameServer(SteamId, std::uint32_t *, std::uint16_t *, SteamId *);  // 30
    virtual bool SetLobbyMemberLimit(SteamId, int);  // 31
    virtual int GetLobbyMemberLimit(SteamId);  // 32
    virtual bool SetLobbyType(SteamId, int);  // 33
    virtual bool SetLobbyJoinable(SteamId, bool);  // 34
    virtual SteamId GetLobbyOwner(SteamId);  // 35
    virtual bool SetLobbyOwner(SteamId, SteamId);  // 36
    virtual bool SetLinkedLobby(SteamId, SteamId);  // 37
    virtual void CheckForPSNGameBootInvite(unsigned int) {}  // 38
};

struct UserStats011 {
    virtual bool RequestCurrentStats();  // 0
    virtual bool GetStat(const char *, std::int32_t *);  // 1
    virtual bool GetStat(const char *, float *);  // 2
    virtual bool SetStat(const char *, std::int32_t);  // 3
    virtual bool SetStat(const char *, float);  // 4
    virtual bool UpdateAvgRateStat(const char *, float, double) { return {}; }  // 5
    virtual bool GetAchievement(const char *, bool *);  // 6
    virtual bool SetAchievement(const char *);  // 7
    virtual bool ClearAchievement(const char *);  // 8
    virtual bool GetAchievementAndUnlockTime(const char *, bool *, std::uint32_t *);  // 9
    virtual bool StoreStats();  // 10
    virtual int GetAchievementIcon(const char *) { return {}; }  // 11
    virtual const char * GetAchievementDisplayAttribute(const char *, const char *) { return {}; }  // 12
    virtual bool IndicateAchievementProgress(const char *, std::uint32_t, std::uint32_t) { return {}; }  // 13
    virtual std::uint32_t GetNumAchievements() { return {}; }  // 14
    virtual const char * GetAchievementName(std::uint32_t) { return {}; }  // 15
    virtual Call RequestUserStats(SteamId) { return {}; }  // 16
    virtual bool GetUserStat(SteamId, const char *, std::int32_t *) { return {}; }  // 17
    virtual bool GetUserStat(SteamId, const char *, float *) { return {}; }  // 18
    virtual bool GetUserAchievement(SteamId, const char *, bool *) { return {}; }  // 19
    virtual bool GetUserAchievementAndUnlockTime(SteamId, const char *, bool *, std::uint32_t *) { return {}; }  // 20
    virtual bool ResetAllStats(bool);  // 21
    virtual Call FindOrCreateLeaderboard(const char *, int, int);  // 22
    virtual Call FindLeaderboard(const char *);  // 23
    virtual const char * GetLeaderboardName(std::uint64_t);  // 24
    virtual int GetLeaderboardEntryCount(std::uint64_t);  // 25
    virtual int GetLeaderboardSortMethod(std::uint64_t) { return {}; }  // 26
    virtual int GetLeaderboardDisplayType(std::uint64_t) { return {}; }  // 27
    virtual Call DownloadLeaderboardEntries(std::uint64_t, int, int, int);  // 28
    virtual Call DownloadLeaderboardEntriesForUsers(std::uint64_t, SteamId *, int) { return {}; }  // 29
    virtual bool GetDownloadedLeaderboardEntry(std::uint64_t, int, LeaderboardEntry_t *, std::int32_t *, int);  // 30
    virtual Call UploadLeaderboardScore(std::uint64_t, int, std::int32_t, const std::int32_t *, int);  // 31
    virtual Call AttachLeaderboardUGC(std::uint64_t, std::uint64_t) { return {}; }  // 32
    virtual Call GetNumberOfCurrentPlayers() { return {}; }  // 33
    virtual Call RequestGlobalAchievementPercentages() { return {}; }  // 34
    virtual int GetMostAchievedAchievementInfo(char *, std::uint32_t, float *, bool *) { return {}; }  // 35
    virtual int GetNextMostAchievedAchievementInfo(int, char *, std::uint32_t, float *, bool *) { return {}; }  // 36
    virtual bool GetAchievementAchievedPercent(const char *, float *) { return {}; }  // 37
    virtual Call RequestGlobalStats(int) { return {}; }  // 38
    virtual bool GetGlobalStat(const char *, std::int64_t *) { return {}; }  // 39
    virtual bool GetGlobalStat(const char *, double *) { return {}; }  // 40
    virtual std::int32_t GetGlobalStatHistory(const char *, std::int64_t *, std::uint32_t) { return {}; }  // 41
    virtual std::int32_t GetGlobalStatHistory(const char *, double *, std::uint32_t) { return {}; }  // 42
    virtual bool InstallPS3Trophies() { return {}; }  // 43
    virtual std::uint64_t GetTrophySpaceRequiredBeforeInstall() { return {}; }  // 44
    virtual bool SetUserStatsData(const void *, std::uint32_t);  // 45
    virtual bool GetUserStatsData(void *, std::uint32_t, std::uint32_t *);  // 46
};

struct Networking005 {
    virtual bool SendP2PPacket(SteamId, const void *, std::uint32_t, int, int);  // 0
    virtual bool IsP2PPacketAvailable(std::uint32_t *, int);  // 1
    virtual bool ReadP2PPacket(void *, std::uint32_t, std::uint32_t *, SteamId *, int);  // 2
    virtual bool AcceptP2PSessionWithUser(SteamId);  // 3
    virtual bool CloseP2PSessionWithUser(SteamId);  // 4
    virtual bool CloseP2PChannelWithUser(SteamId, int);  // 5
    virtual bool GetP2PSessionState(SteamId, P2PSessionState_t *);  // 6
    virtual bool AllowP2PPacketRelay(bool);  // 7
    virtual std::uint32_t CreateListenSocket(int, std::uint32_t, std::uint16_t, bool) { return {}; }  // 8
    virtual std::uint32_t CreateP2PConnectionSocket(SteamId, int, int, bool) { return {}; }  // 9
    virtual std::uint32_t CreateConnectionSocket(std::uint32_t, std::uint16_t, int) { return {}; }  // 10
    virtual bool DestroySocket(std::uint32_t, bool) { return {}; }  // 11
    virtual bool DestroyListenSocket(std::uint32_t, bool) { return {}; }  // 12
    virtual bool SendDataOnSocket(std::uint32_t, void *, std::uint32_t, bool) { return {}; }  // 13
    virtual bool IsDataAvailableOnSocket(std::uint32_t, std::uint32_t *) { return {}; }  // 14
    virtual bool RetrieveDataFromSocket(std::uint32_t, void *, std::uint32_t, std::uint32_t *) { return {}; }  // 15
    virtual bool IsDataAvailable(std::uint32_t, std::uint32_t *, std::uint32_t *) { return {}; }  // 16
    virtual bool RetrieveData(std::uint32_t, void *, std::uint32_t, std::uint32_t *, std::uint32_t *) { return {}; }  // 17
    virtual bool GetSocketInfo(std::uint32_t, SteamId *, int *, std::uint32_t *, std::uint16_t *) { return {}; }  // 18
    virtual bool GetListenSocketInfo(std::uint32_t, std::uint32_t *, std::uint16_t *) { return {}; }  // 19
    virtual int GetSocketConnectionType(std::uint32_t) { return 0; }  // 20
    virtual int GetMaxPacketSize(std::uint32_t) { return {}; }  // 21
};

struct RemoteStorage012 {
    virtual bool FileWrite(const char *pchFile, const void *pvData, std::int32_t cubData);  // 0
    virtual std::int32_t FileRead(const char *pchFile, void *pvData, std::int32_t cubDataToRead);  // 1
    virtual bool FileForget(const char *) { return {}; }  // 2
    virtual bool FileDelete(const char *pchFile);  // 3
    virtual Call FileShare(const char *) { return {}; }  // 4
    virtual bool SetSyncPlatforms(const char *, int) { return {}; }  // 5
    virtual std::uint64_t FileWriteStreamOpen(const char *) { return UINT64_MAX; }  // 6
    virtual bool FileWriteStreamWriteChunk(std::uint64_t, const void *, std::int32_t) { return {}; }  // 7
    virtual bool FileWriteStreamClose(std::uint64_t) { return {}; }  // 8
    virtual bool FileWriteStreamCancel(std::uint64_t) { return {}; }  // 9
    virtual bool FileExists(const char *pchFile);  // 10
    virtual bool FilePersisted(const char *pchFile);  // 11
    virtual std::int32_t GetFileSize(const char *pchFile);  // 12
    virtual std::int64_t GetFileTimestamp(const char *pchFile);  // 13
    virtual int GetSyncPlatforms(const char *) { return {}; }  // 14
    virtual std::int32_t GetFileCount();  // 15
    virtual const char * GetFileNameAndSize(int iFile, std::int32_t *pnFileSizeInBytes);  // 16
    virtual bool GetQuota(std::int32_t *total, std::int32_t *available);  // 17
    virtual bool IsCloudEnabledForAccount() { return true; }  // 18
    virtual bool IsCloudEnabledForApp() { return true; }  // 19
    virtual void SetCloudEnabledForApp(bool) {}  // 20
    virtual Call UGCDownload(std::uint64_t hContent, std::uint32_t unPriority);  // 21
    virtual bool GetUGCDownloadProgress(std::uint64_t hContent, std::int32_t *pnBytesDownloaded, std::int32_t *pnBytesExpected);  // 22
    virtual bool GetUGCDetails(std::uint64_t hContent, AppId *pnAppID, char **ppchName, std::int32_t *pnFileSizeInBytes, SteamId *pSteamIDOwner);  // 23
    virtual std::int32_t UGCRead(std::uint64_t hContent, void *pvData, std::int32_t cubDataToRead, std::uint32_t cOffset, int eAction);  // 24
    virtual std::int32_t GetCachedUGCCount();  // 25
    virtual std::uint64_t GetCachedUGCHandle(std::int32_t iCachedContent);  // 26
    // The six legacy file-sync methods (GetFileListFromServer, FileFetch,
    // FilePersist, SynchronizeToClient, SynchronizeToServer,
    // ResetFileRequestState) are guarded by #if defined(_PS3) ||
    // defined(_SERVER) in the retail header and are absent from the client
    // vtable. Including them here shifts every workshop slot by six.
    virtual Call PublishWorkshopFile(const char *pchFile, const char *pchPreviewFile, AppId nConsumerAppId, const char *pchTitle, const char *pchDescription, int eVisibility, StringArray *pTags, int eWorkshopFileType);  // 27
    virtual std::uint64_t CreatePublishedFileUpdateRequest(std::uint64_t unPublishedFileId);  // 34
    virtual bool UpdatePublishedFileFile(std::uint64_t updateHandle, const char *pchFile);  // 35
    virtual bool UpdatePublishedFilePreviewFile(std::uint64_t updateHandle, const char *pchPreviewFile);  // 36
    virtual bool UpdatePublishedFileTitle(std::uint64_t updateHandle, const char *pchTitle);  // 37
    virtual bool UpdatePublishedFileDescription(std::uint64_t updateHandle, const char *pchDescription);  // 38
    virtual bool UpdatePublishedFileVisibility(std::uint64_t updateHandle, int eVisibility);  // 39
    virtual bool UpdatePublishedFileTags(std::uint64_t updateHandle, StringArray *pTags);  // 40
    virtual Call CommitPublishedFileUpdate(std::uint64_t updateHandle);  // 41
    virtual Call GetPublishedFileDetails(std::uint64_t unPublishedFileId, std::uint32_t unMaxSecondsOld);  // 42
    virtual Call DeletePublishedFile(std::uint64_t unPublishedFileId);  // 43
    virtual Call EnumerateUserPublishedFiles(std::uint32_t unStartIndex);  // 44
    virtual Call SubscribePublishedFile(std::uint64_t unPublishedFileId);  // 45
    virtual Call EnumerateUserSubscribedFiles(std::uint32_t unStartIndex);  // 46
    virtual Call UnsubscribePublishedFile(std::uint64_t unPublishedFileId);  // 47
    virtual bool UpdatePublishedFileSetChangeDescription(std::uint64_t updateHandle, const char *pchChangeDescription);  // 48
    virtual Call GetPublishedItemVoteDetails(std::uint64_t unPublishedFileId);  // 49
    virtual Call UpdateUserPublishedItemVote(std::uint64_t unPublishedFileId, bool bVoteUp);  // 50
    virtual Call GetUserPublishedItemVoteDetails(std::uint64_t unPublishedFileId);  // 51
    virtual Call EnumerateUserSharedWorkshopFiles(SteamId steamId, std::uint32_t unStartIndex, StringArray *pRequiredTags, StringArray *pExcludedTags);  // 52
    virtual Call PublishVideo(int, const char *, const char *, const char *, AppId, const char *, const char *, int, StringArray *) { return {}; }  // 53
    virtual Call SetUserPublishedFileAction(std::uint64_t unPublishedFileId, int eAction);  // 54
    virtual Call EnumeratePublishedFilesByUserAction(int eAction, std::uint32_t unStartIndex);  // 55
    virtual Call EnumeratePublishedWorkshopFiles(int eEnumerationType, std::uint32_t unStartIndex, std::uint32_t unCount, std::uint32_t unDays, StringArray *pTags, StringArray *pUserTags);  // 56
    virtual Call UGCDownloadToLocation(std::uint64_t, const char *, std::uint32_t) { return {}; }  // 57
};

struct User021 {
    virtual Handle GetHSteamUser();  // 0
    virtual bool BLoggedOn();  // 1
    virtual SteamId GetSteamID();  // 2
    virtual int InitiateGameConnection(void *, int, SteamId, std::uint32_t, std::uint16_t, bool) { return {}; }  // 3
    virtual void TerminateGameConnection(std::uint32_t, std::uint16_t) {}  // 4
    virtual void TrackAppUsageEvent(const GameId *, int, const char *) {}  // 5
    virtual bool GetUserDataFolder(char *, int) { return {}; }  // 6
    virtual void StartVoiceRecording() {}  // 7
    virtual void StopVoiceRecording() {}  // 8
    virtual int GetAvailableVoice(std::uint32_t *pcbCompressed, std::uint32_t *pcbUncompressed, std::uint32_t nUncompressedVoiceDesiredSampleRate);  // 9
    virtual int GetVoice(bool bWantCompressed, void *pDestBuffer, std::uint32_t cbDestBufferSize, std::uint32_t *nBytesWritten, bool bWantUncompressed, void *pUncompressedDestBuffer, std::uint32_t cbUncompressedDestBufferSize, std::uint32_t *nUncompressBytesWritten, std::uint32_t nUncompressedVoiceDesiredSampleRate);  // 10
    virtual int DecompressVoice(const void *pCompressed, std::uint32_t cbCompressed, void *pDestBuffer, std::uint32_t cbDestBufferSize, std::uint32_t *nBytesWritten, std::uint32_t nDesiredSampleRate);  // 11
    virtual std::uint32_t GetVoiceOptimalSampleRate() { return {}; }  // 12
    virtual std::uint32_t GetAuthSessionTicket(void *pTicket, int cbMaxTicket, std::uint32_t *pcbTicket);  // 13
    virtual int BeginAuthSession(const void *, int, SteamId) { return 1; }  // 14
    virtual void EndAuthSession(SteamId) {}  // 15
    virtual void CancelAuthTicket(std::uint32_t) {}  // 16
    virtual int UserHasLicenseForApp(SteamId, AppId) { return 2; }  // 17
    virtual bool BIsBehindNAT() { return {}; }  // 18
    virtual void AdvertiseGame(SteamId, std::uint32_t, std::uint16_t) {}  // 19
    virtual Call RequestEncryptedAppTicket(void *, int) { return {}; }  // 20
    virtual bool GetEncryptedAppTicket(void *pTicket, int cbMaxTicket, std::uint32_t *pcbTicket);  // 21
    virtual int GetGameBadgeLevel(int, bool) { return {}; }  // 22
    virtual int GetPlayerSteamLevel() { return {}; }  // 23
    virtual Call RequestStoreAuthURL(const char *) { return {}; }  // 24
    virtual bool BIsPhoneVerified() { return {}; }  // 25
    virtual bool BIsTwoFactorEnabled() { return {}; }  // 26
    virtual bool BIsPhoneIdentifying() { return {}; }  // 27
    virtual bool BIsPhoneRequiringVerification() { return {}; }  // 28
    virtual Call GetMarketEligibility() { return {}; }  // 29
    virtual Call GetDurationControl() { return {}; }  // 30
    virtual bool BSetDurationControlOnlineState(int) { return {}; }  // 31
};

struct Apps008 {
    virtual bool BIsSubscribed() { return {}; }  // 0
    virtual bool BIsLowViolence() { return {}; }  // 1
    virtual bool BIsCybercafe() { return {}; }  // 2
    virtual bool BIsVACBanned() { return {}; }  // 3
    virtual const char * GetCurrentGameLanguage() { return {}; }  // 4
    virtual const char * GetAvailableGameLanguages() { return {}; }  // 5
    virtual bool BIsSubscribedApp(AppId) { return {}; }  // 6
    virtual bool BIsDlcInstalled(AppId) { return {}; }  // 7
    virtual std::uint32_t GetEarliestPurchaseUnixTime(AppId) { return {}; }  // 8
    virtual bool BIsSubscribedFromFreeWeekend() { return {}; }  // 9
    virtual int GetDLCCount() { return {}; }  // 10
    virtual bool BGetDLCDataByIndex(int, AppId *, bool *, char *, int) { return {}; }  // 11
    virtual void InstallDLC(AppId) {}  // 12
    virtual void UninstallDLC(AppId) {}  // 13
    virtual void RequestAppProofOfPurchaseKey(AppId) {}  // 14
    virtual bool GetCurrentBetaName(char *, int) { return {}; }  // 15
    virtual bool MarkContentCorrupt(bool) { return {}; }  // 16
    virtual std::uint32_t GetInstalledDepots(AppId, AppId *, std::uint32_t) { return {}; }  // 17
    virtual std::uint32_t GetAppInstallDir(AppId, char *, std::uint32_t) { return {}; }  // 18
    virtual bool BIsAppInstalled(AppId) { return {}; }  // 19
    virtual SteamId GetAppOwner() { return {}; }  // 20
    virtual const char * GetLaunchQueryParam(const char *) { return {}; }  // 21
    virtual bool GetDlcDownloadProgress(AppId, std::uint64_t *, std::uint64_t *) { return {}; }  // 22
    virtual int GetAppBuildId() { return {}; }  // 23
    virtual void RequestAllProofOfPurchaseKeys() {}  // 24
    virtual Call GetFileDetails(const char *) { return {}; }  // 25
    virtual int GetLaunchCommandLine(char *, int) { return {}; }  // 26
    virtual bool BIsSubscribedFromFamilySharing() { return {}; }  // 27
    virtual bool BIsTimedTrial(std::uint32_t *, std::uint32_t *) { return {}; }  // 28
};

struct Friends017 {
    virtual const char * GetPersonaName();  // 0
    virtual Call SetPersonaName(const char *) { return {}; }  // 1
    virtual int GetPersonaState();  // 2
    virtual int GetFriendCount(int);  // 3
    virtual SteamId GetFriendByIndex(int, int);  // 4
    virtual int GetFriendRelationship(SteamId);  // 5
    virtual int GetFriendPersonaState(SteamId);  // 6
    virtual const char * GetFriendPersonaName(SteamId steamIDFriend);  // 7
    virtual bool GetFriendGamePlayed(SteamId, FriendGameInfo_t *);  // 8
    virtual const char * GetFriendPersonaNameHistory(SteamId, int) { return {}; }  // 9
    virtual int GetFriendSteamLevel(SteamId) { return {}; }  // 10
    virtual const char * GetPlayerNickname(SteamId) { return {}; }  // 11
    virtual int GetFriendsGroupCount() { return {}; }  // 12
    virtual std::int16_t GetFriendsGroupIDByIndex(int) { return -1; }  // 13
    virtual const char * GetFriendsGroupName(std::int16_t) { return {}; }  // 14
    virtual int GetFriendsGroupMembersCount(std::int16_t) { return {}; }  // 15
    virtual void GetFriendsGroupMembersList(std::int16_t, SteamId *, int) {}  // 16
    virtual bool HasFriend(SteamId, int);  // 17
    virtual int GetClanCount() { return {}; }  // 18
    virtual SteamId GetClanByIndex(int) { return {}; }  // 19
    virtual const char * GetClanName(SteamId) { return {}; }  // 20
    virtual const char * GetClanTag(SteamId) { return {}; }  // 21
    virtual bool GetClanActivityCounts(SteamId, int *, int *, int *) { return {}; }  // 22
    virtual Call DownloadClanActivityCounts(SteamId *, int) { return {}; }  // 23
    virtual int GetFriendCountFromSource(SteamId) { return {}; }  // 24
    virtual SteamId GetFriendFromSourceByIndex(SteamId, int) { return {}; }  // 25
    virtual bool IsUserInSource(SteamId, SteamId) { return {}; }  // 26
    virtual void SetInGameVoiceSpeaking(SteamId, bool) {}  // 27
    virtual void ActivateGameOverlay(const char *) {}  // 28
    virtual void ActivateGameOverlayToUser(const char *, SteamId) {}  // 29
    virtual void ActivateGameOverlayToWebPage(const char *) {}  // 30
    virtual void ActivateGameOverlayToStore(AppId, int) {}  // 31
    virtual void SetPlayedWith(SteamId) {}  // 32
    virtual void ActivateGameOverlayInviteDialog(SteamId) {}  // 33
    virtual int GetSmallFriendAvatar(SteamId) { return {}; }  // 34
    virtual int GetMediumFriendAvatar(SteamId) { return {}; }  // 35
    virtual int GetLargeFriendAvatar(SteamId) { return {}; }  // 36
    virtual bool RequestUserInformation(SteamId, bool) { return {}; }  // 37
    virtual Call RequestClanOfficerList(SteamId) { return {}; }  // 38
    virtual SteamId GetClanOwner(SteamId) { return {}; }  // 39
    virtual int GetClanOfficerCount(SteamId) { return {}; }  // 40
    virtual SteamId GetClanOfficerByIndex(SteamId, int) { return {}; }  // 41
    virtual std::uint32_t GetUserRestrictions() { return {}; }  // 42
    virtual bool SetRichPresence(const char *, const char *);  // 43
    virtual void ClearRichPresence();  // 44
    virtual const char * GetFriendRichPresence(SteamId, const char *);  // 45
    virtual int GetFriendRichPresenceKeyCount(SteamId) { return {}; }  // 46
    virtual const char * GetFriendRichPresenceKeyByIndex(SteamId, int) { return {}; }  // 47
    virtual void RequestFriendRichPresence(SteamId) {}  // 48
    virtual bool InviteUserToGame(SteamId, const char *) { return {}; }  // 49
    virtual int GetCoplayFriendCount() { return {}; }  // 50
    virtual SteamId GetCoplayFriend(int) { return {}; }  // 51
    virtual int GetFriendCoplayTime(SteamId) { return {}; }  // 52
    virtual AppId GetFriendCoplayGame(SteamId) { return {}; }  // 53
    virtual Call JoinClanChatRoom(SteamId) { return {}; }  // 54
    virtual bool LeaveClanChatRoom(SteamId) { return {}; }  // 55
    virtual int GetClanChatMemberCount(SteamId) { return {}; }  // 56
    virtual SteamId GetChatMemberByIndex(SteamId, int) { return {}; }  // 57
    virtual bool SendClanChatMessage(SteamId, const char *) { return {}; }  // 58
    virtual int GetClanChatMessage(SteamId, int, void *, int, int *, SteamId *) { return {}; }  // 59
    virtual bool IsClanChatAdmin(SteamId, SteamId) { return {}; }  // 60
    virtual bool IsClanChatWindowOpenInSteam(SteamId) { return {}; }  // 61
    virtual bool OpenClanChatWindowInSteam(SteamId) { return {}; }  // 62
    virtual bool CloseClanChatWindowInSteam(SteamId) { return {}; }  // 63
    virtual bool SetListenForFriendsMessages(bool) { return {}; }  // 64
    virtual bool ReplyToFriendMessage(SteamId, const char *) { return {}; }  // 65
    virtual int GetFriendMessage(SteamId, int, void *, int, int *) { return {}; }  // 66
    virtual Call GetFollowerCount(SteamId) { return {}; }  // 67
    virtual Call IsFollowing(SteamId) { return {}; }  // 68
    virtual Call EnumerateFollowingList(std::uint32_t) { return {}; }  // 69
    virtual bool IsClanPublic(SteamId) { return {}; }  // 70
    virtual bool IsClanOfficialGameGroup(SteamId) { return {}; }  // 71
    virtual int GetNumChatsWithUnreadPriorityMessages() { return {}; }  // 72
    virtual void ActivateGameOverlayRemotePlayTogetherInviteDialog(SteamId) {}  // 73
    virtual bool RegisterProtocolInOverlayBrowser(const char *) { return {}; }  // 74
    virtual void ActivateGameOverlayInviteDialogConnectString(const char *) {}  // 75
};

struct Utils010 {
    virtual std::uint32_t GetSecondsSinceAppActive() { return {}; }  // 0
    virtual std::uint32_t GetSecondsSinceComputerActive() { return {}; }  // 1
    virtual int GetConnectedUniverse();  // 2
    virtual std::uint32_t GetServerRealTime() { return {}; }  // 3
    virtual const char * GetIPCountry() { return {}; }  // 4
    virtual bool GetImageSize(int, std::uint32_t *, std::uint32_t *) { return {}; }  // 5
    virtual bool GetImageRGBA(int, std::uint8_t *, int) { return {}; }  // 6
    virtual bool GetCSERIPPort(std::uint32_t *, std::uint16_t *) { return {}; }  // 7
    virtual std::uint8_t GetCurrentBatteryPower() { return {}; }  // 8
    virtual std::uint32_t GetAppID();  // 9
    virtual void SetOverlayNotificationPosition(int) {}  // 10
    virtual bool IsAPICallCompleted(Call, bool *) { return {}; }  // 11
    virtual int GetAPICallFailureReason(Call) { return 2; }  // 12
    virtual bool GetAPICallResult(Call, void *, int, int, bool *) { return {}; }  // 13
    virtual void RunFrame() {}  // 14
    virtual std::uint32_t GetIPCCallCount() { return {}; }  // 15
    virtual void SetWarningMessageHook(WarningHook) {}  // 16
    virtual bool IsOverlayEnabled() { return {}; }  // 17
    virtual bool BOverlayNeedsPresent() { return {}; }  // 18
    virtual Call CheckFileSignature(const char *) { return {}; }  // 19
    virtual bool ShowGamepadTextInput(int, int, const char *, std::uint32_t, const char *) { return {}; }  // 20
    virtual std::uint32_t GetEnteredGamepadTextLength() { return {}; }  // 21
    virtual bool GetEnteredGamepadTextInput(char *, std::uint32_t) { return {}; }  // 22
    virtual const char * GetSteamUILanguage() { return {}; }  // 23
    virtual bool IsSteamRunningInVR() { return {}; }  // 24
    virtual void SetOverlayNotificationInset(int, int) {}  // 25
    virtual bool IsSteamInBigPictureMode() { return {}; }  // 26
    virtual void StartVRDashboard() {}  // 27
    virtual bool IsVRHeadsetStreamingEnabled() { return {}; }  // 28
    virtual void SetVRHeadsetStreamingEnabled(bool) {}  // 29
    virtual bool IsSteamChinaLauncher() { return {}; }  // 30
    virtual bool InitFilterText(std::uint32_t) { return {}; }  // 31
    virtual int FilterText(int, SteamId, const char *, char *, std::uint32_t) { return {}; }  // 32
    virtual int GetIPv6ConnectivityState(int) { return {}; }  // 33
    virtual bool IsSteamRunningOnSteamDeck() { return {}; }  // 34
    virtual bool ShowFloatingGamepadTextInput(int, int, int, int, int) { return {}; }  // 35
    virtual void SetGameLauncherMode(bool) {}  // 36
    virtual bool DismissFloatingGamepadTextInput() { return {}; }  // 37
};

struct GameStats001 {
    virtual Call GetNewSession(std::int8_t account_type, std::uint64_t account_id, std::int32_t app, std::uint32_t time_started);  // 0
    virtual Call EndSession(std::uint64_t session, std::uint32_t time_ended, int reason);  // 1
    virtual std::int32_t AddSessionAttributeInt(std::uint64_t, const char *, std::int32_t) { return 1; }  // 2
    virtual std::int32_t AddSessionAttributeString(std::uint64_t, const char *, const char *) { return 1; }  // 3
    virtual std::int32_t AddSessionAttributeFloat(std::uint64_t, const char *, float) { return 1; }  // 4
    virtual std::int32_t AddNewRow(std::uint64_t *row, std::uint64_t session, const char *table);  // 5
    virtual std::int32_t CommitRow(std::uint64_t) { return 1; }  // 6
    virtual std::int32_t CommitOutstandingRows(std::uint64_t) { return 1; }  // 7
    virtual std::int32_t AddRowAttributeInt(std::uint64_t, const char *, std::int32_t) { return 1; }  // 8
    virtual std::int32_t AddRowAtributeString(std::uint64_t, const char *, const char *) { return 1; }  // 9
    virtual std::int32_t AddRowAttributeFloat(std::uint64_t, const char *, float) { return 1; }  // 10
    virtual std::int32_t AddSessionAttributeInt64(std::uint64_t, const char *, std::int64_t) { return 1; }  // 11
    virtual std::int32_t AddRowAttributeInt64(std::uint64_t, const char *, std::int64_t) { return 1; }  // 12
};
struct UGC005 {
    virtual std::uint64_t CreateQueryUserUGCRequest(std::uint32_t unAccountID, int eListType, int eMatchingUGCType, int eSortOrder, AppId nCreatorAppID, AppId nConsumerAppID, std::uint32_t unPage);  // 0
    virtual std::uint64_t CreateQueryAllUGCRequest(int eQueryType, int eMatchingeMatchingUGCTypeFileType, AppId nCreatorAppID, AppId nConsumerAppID, std::uint32_t unPage);  // 1
    virtual std::uint64_t CreateQueryUGCDetailsRequest(std::uint64_t *pvecPublishedFileID, std::uint32_t unNumPublishedFileIDs);  // 2
    virtual Call SendQueryUGCRequest(std::uint64_t handle);  // 3
    virtual bool GetQueryUGCResult(std::uint64_t handle, std::uint32_t index, void *pDetails);  // 4
    virtual bool GetQueryUGCPreviewURL(std::uint64_t, std::uint32_t, char *, std::uint32_t) { return false; }  // 5
    virtual bool GetQueryUGCMetadata(std::uint64_t, std::uint32_t, char *, std::uint32_t) { return false; }  // 6
    virtual bool GetQueryUGCChildren(std::uint64_t, std::uint32_t, std::uint64_t *, std::uint32_t) { return false; }  // 7
    virtual bool GetQueryUGCStatistic(std::uint64_t, std::uint32_t, int, std::uint32_t *) { return false; }  // 8
    virtual std::uint32_t GetQueryUGCNumAdditionalPreviews(std::uint64_t, std::uint32_t) { return 0; }  // 9
    virtual bool GetQueryUGCAdditionalPreview(std::uint64_t, std::uint32_t, std::uint32_t, char *, std::uint32_t, bool *) { return false; }  // 10
    virtual bool ReleaseQueryUGCRequest(std::uint64_t handle);  // 11
    virtual bool AddRequiredTag(std::uint64_t, const char *) { return true; }  // 12
    virtual bool AddExcludedTag(std::uint64_t, const char *) { return true; }  // 13
    virtual bool SetReturnLongDescription(std::uint64_t, bool) { return true; }  // 14
    virtual bool SetReturnMetadata(std::uint64_t, bool) { return true; }  // 15
    virtual bool SetReturnChildren(std::uint64_t, bool) { return true; }  // 16
    virtual bool SetReturnAdditionalPreviews(std::uint64_t, bool) { return true; }  // 17
    virtual bool SetReturnTotalOnly(std::uint64_t, bool) { return true; }  // 18
    virtual bool SetAllowCachedResponse(std::uint64_t, std::uint32_t) { return true; }  // 19
    virtual bool SetCloudFileNameFilter(std::uint64_t, const char *) { return true; }  // 20
    virtual bool SetMatchAnyTag(std::uint64_t, bool) { return true; }  // 21
    virtual bool SetSearchText(std::uint64_t, const char *) { return true; }  // 22
    virtual bool SetRankedByTrendDays(std::uint64_t, std::uint32_t) { return true; }  // 23
    virtual Call RequestUGCDetails(std::uint64_t, std::uint32_t) { return {}; }  // 24
    virtual Call CreateItem(AppId, int) { return {}; }  // 25
    virtual std::uint64_t StartItemUpdate(AppId, std::uint64_t) { return 0xffffffffffffffffull; }  // 26
    virtual bool SetItemTitle(std::uint64_t, const char *) { return false; }  // 27
    virtual bool SetItemDescription(std::uint64_t, const char *) { return false; }  // 28
    virtual bool SetItemMetadata(std::uint64_t, const char *) { return false; }  // 29
    virtual bool SetItemVisibility(std::uint64_t, int) { return false; }  // 30
    virtual bool SetItemTags(std::uint64_t, const void *) { return false; }  // 31
    virtual bool SetItemContent(std::uint64_t, const char *) { return false; }  // 32
    virtual bool SetItemPreview(std::uint64_t, const char *) { return false; }  // 33
    virtual Call SubmitItemUpdate(std::uint64_t, const char *) { return {}; }  // 34
    virtual int GetItemUpdateProgress(std::uint64_t, std::uint64_t *, std::uint64_t *) { return 0; }  // 35
    virtual Call AddItemToFavorites(AppId, std::uint64_t) { return {}; }  // 36
    virtual Call RemoveItemFromFavorites(AppId, std::uint64_t) { return {}; }  // 37
    virtual Call SubscribeItem(std::uint64_t nPublishedFileID);  // 38
    virtual Call UnsubscribeItem(std::uint64_t nPublishedFileID);  // 39
    virtual std::uint32_t GetNumSubscribedItems();  // 40
    virtual std::uint32_t GetSubscribedItems(std::uint64_t *pvecPublishedFileID, std::uint32_t cMaxEntries);  // 41
    virtual std::uint32_t GetItemState(std::uint64_t nPublishedFileID);  // 42
    virtual bool GetItemInstallInfo(std::uint64_t nPublishedFileID, std::uint64_t *punSizeOnDisk, char *pchFolder, std::uint32_t cchFolderSize, std::uint32_t *punTimeStamp);  // 43
    virtual bool GetItemDownloadInfo(std::uint64_t, std::uint64_t *, std::uint64_t *) { return false; }  // 44
    virtual bool DownloadItem(std::uint64_t nPublishedFileID, bool bHighPriority);  // 45
};
struct GameServer012 {
    virtual bool InitGameServer(std::uint32_t, std::uint16_t, std::uint16_t, std::uint32_t, AppId, const char *);  // 0
    virtual void SetProduct(const char *) {}  // 1
    virtual void SetGameDescription(const char *) {}  // 2
    virtual void SetModDir(const char *) {}  // 3
    virtual void SetDedicatedServer(bool) {}  // 4
    virtual void LogOn(const char *) {}  // 5
    virtual void LogOnAnonymous();  // 6
    virtual void LogOff() {}  // 7
    virtual bool BLoggedOn();  // 8
    virtual bool BSecure() { return true; }  // 9
    virtual SteamId GetSteamID();  // 10
    virtual bool WasRestartRequested() { return false; }  // 11
    virtual void SetMaxPlayerCount(int) {}  // 12
    virtual void SetBotPlayerCount(int) {}  // 13
    virtual void SetServerName(const char *) {}  // 14
    virtual void SetMapName(const char *) {}  // 15
    virtual void SetPasswordProtected(bool) {}  // 16
    virtual void SetSpectatorPort(std::uint16_t) {}  // 17
    virtual void SetSpectatorServerName(const char *) {}  // 18
    virtual void ClearAllKeyValues() {}  // 19
    virtual void SetKeyValue(const char *, const char *) {}  // 20
    virtual void SetGameTags(const char *) {}  // 21
    virtual void SetGameData(const char *) {}  // 22
    virtual void SetRegion(const char *) {}  // 23
    virtual bool SendUserConnectAndAuthenticate(std::uint32_t, const void *, std::uint32_t, SteamId *);  // 24
    virtual SteamId CreateUnauthenticatedUserConnection();  // 25
    virtual void SendUserDisconnect(SteamId) {}  // 26
    virtual bool BUpdateUserData(SteamId, const char *, std::uint32_t) { return true; }  // 27
    virtual Handle GetAuthSessionTicket(void *, int, std::uint32_t *);  // 28
    virtual int BeginAuthSession(const void *, int, SteamId);  // 29
    virtual void EndAuthSession(SteamId) {}  // 30
    virtual void CancelAuthTicket(Handle) {}  // 31
    virtual int UserHasLicenseForApp(SteamId, AppId) { return 0; }  // 32
    virtual bool RequestUserGroupStatus(SteamId, SteamId) { return false; }  // 33
    virtual void GetGameplayStats() {}  // 34
    virtual Call GetServerReputation() { return {}; }  // 35
    virtual std::uint32_t GetPublicIP() { return 0x7f000001; }  // 36
    virtual bool HandleIncomingPacket(const void *, int, std::uint32_t, std::uint16_t) { return false; }  // 37
    virtual int GetNextOutgoingPacket(void *, int, std::uint32_t *, std::uint16_t *) { return 0; }  // 38
    virtual void EnableHeartbeats(bool) {}  // 39
    virtual void SetHeartbeatInterval(int) {}  // 40
    virtual void ForceHeartbeat() {}  // 41
    virtual Call AssociateWithClan(SteamId) { return {}; }  // 42
    virtual Call ComputeNewPlayerCompatibility(SteamId) { return {}; }  // 43
};
struct GameServerStats001 {
    virtual Call RequestUserStats(SteamId) { return {}; }  // 0
    virtual bool GetUserStatInt(SteamId, const char *, std::int32_t *) { return false; }  // 1
    virtual bool GetUserStatFloat(SteamId, const char *, float *) { return false; }  // 2
    virtual bool GetUserAchievement(SteamId, const char *, bool *) { return false; }  // 3
    virtual bool SetUserStatInt(SteamId, const char *, std::int32_t) { return true; }  // 4
    virtual bool SetUserStatFloat(SteamId, const char *, float) { return true; }  // 5
    virtual bool UpdateUserAvgRateStat(SteamId, const char *, float, double) { return true; }  // 6
    virtual bool SetUserAchievement(SteamId, const char *) { return true; }  // 7
    virtual bool ClearUserAchievement(SteamId, const char *) { return true; }  // 8
    virtual Call StoreUserStats(SteamId) { return {}; }  // 9
};

struct Client020 {
    virtual Handle CreateSteamPipe();  // 0
    virtual bool BReleaseSteamPipe(Handle) { return {}; }  // 1
    virtual Handle ConnectToGlobalUser(Handle hSteamPipe);  // 2
    virtual Handle CreateLocalUser(Handle *, int) { return {}; }  // 3
    virtual void ReleaseUser(Handle, Handle) {}  // 4
    virtual void * GetISteamUser(Handle hSteamUser, Handle hSteamPipe, const char *pchVersion);  // 5
    virtual void * GetISteamGameServer(Handle, Handle, const char *);  // 6
    virtual void SetLocalIPBinding(std::uint32_t, std::uint16_t) {}  // 7
    virtual void * GetISteamFriends(Handle hSteamUser, Handle hSteamPipe, const char *pchVersion);  // 8
    virtual void * GetISteamUtils(Handle hSteamPipe, const char *pchVersion);  // 9
    virtual void * GetISteamMatchmaking(Handle hSteamUser, Handle hSteamPipe, const char *pchVersion);  // 10
    virtual void * GetISteamMatchmakingServers(Handle, Handle, const char *);  // 11
    virtual void * GetISteamGenericInterface(Handle hSteamUser, Handle hSteamPipe, const char *pchVersion);  // 12
    virtual void * GetISteamUserStats(Handle hSteamUser, Handle hSteamPipe, const char *pchVersion);  // 13
    virtual void * GetISteamGameServerStats(Handle, Handle, const char *);  // 14
    virtual void * GetISteamApps(Handle hSteamUser, Handle hSteamPipe, const char *pchVersion);  // 15
    virtual void * GetISteamNetworking(Handle hSteamUser, Handle hSteamPipe, const char *pchVersion);  // 16
    virtual void * GetISteamRemoteStorage(Handle hSteamuser, Handle hSteamPipe, const char *pchVersion);  // 17
    virtual void * GetISteamScreenshots(Handle, Handle, const char *) { return stub_interface(); }  // 18
    virtual void * GetISteamGameSearch(Handle, Handle, const char *) { return stub_interface(); }  // 19
    virtual void RunFrame() {}  // 20
    virtual std::uint32_t GetIPCCallCount() { return {}; }  // 21
    virtual void SetWarningMessageHook(WarningHook) {}  // 22
    virtual bool BShutdownIfAllPipesClosed() { return {}; }  // 23
    virtual void * GetISteamHTTP(Handle, Handle, const char *);  // 24
    virtual void * GetISteamUnifiedMessages(Handle, Handle, const char *) { return stub_interface(); }  // 25
    virtual void * GetISteamController(Handle hSteamUser, Handle hSteamPipe, const char *pchVersion);  // 26
    virtual void * GetISteamUGC(Handle hSteamUser, Handle hSteamPipe, const char *pchVersion);  // 27
    virtual void * GetISteamAppList(Handle, Handle, const char *) { return stub_interface(); }  // 28
    virtual void * GetISteamMusic(Handle, Handle, const char *) { return stub_interface(); }  // 29
    virtual void * GetISteamMusicRemote(Handle, Handle, const char *) { return stub_interface(); }  // 30
    virtual void * GetISteamHTMLSurface(Handle, Handle, const char *) { return stub_interface(); }  // 31
    virtual void Set_SteamAPI_CPostAPIResultInProcess(PostResultHook) {}  // 32
    virtual void Remove_SteamAPI_CPostAPIResultInProcess(PostResultHook) {}  // 33
    virtual void Set_SteamAPI_CCheckCallbackRegisteredInProcess(IsRegisteredHook) {}  // 34
    virtual void * GetISteamInventory(Handle, Handle, const char *);  // 35
    virtual void * GetISteamVideo(Handle, Handle, const char *) { return stub_interface(); }  // 36
    virtual void * GetISteamParentalSettings(Handle, Handle, const char *) { return stub_interface(); }  // 37
    virtual void * GetISteamInput(Handle, Handle, const char *) { return stub_interface(); }  // 38
    virtual void * GetISteamParties(Handle, Handle, const char *) { return stub_interface(); }  // 39
    virtual void * GetISteamRemotePlay(Handle, Handle, const char *) { return stub_interface(); }  // 40
};

}  // namespace steam
