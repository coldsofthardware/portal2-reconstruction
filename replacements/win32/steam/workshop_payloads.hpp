#pragma once

#include "abi.hpp"

#include <cstddef>
#include <cstring>
#include <type_traits>

namespace steam::workshop {

using Id = std::uint64_t;
inline constexpr int page_size = 50;

#if defined(_WIN32)
#pragma pack(push, 8)
#else
#pragma pack(push, 4)
#endif
struct Mutation {
    std::int32_t result;
    Id id;
};
struct SubscriptionNotification {
    Id id;
    AppId app;
};
struct Publication {
    std::int32_t result;
    Id id;
    bool agreement;
};
struct List {
    std::int32_t result;
    std::int32_t returned;
    std::int32_t total;
    Id ids[page_size];
};
struct DatedList {
    std::int32_t result;
    std::int32_t returned;
    std::int32_t total;
    Id ids[page_size];
    std::uint32_t times[page_size];
};
struct Action {
    std::int32_t result;
    Id id;
    std::int32_t action;
};
struct ActionList {
    std::int32_t result;
    std::int32_t action;
    std::int32_t returned;
    std::int32_t total;
    Id ids[page_size];
    std::uint32_t times[page_size];
};
struct Download {
    std::int32_t result;
    Id file;
    AppId app;
    std::int32_t size;
    char filename[260];
    std::uint64_t owner;
};
struct Details {
    std::int32_t result;
    Id id;
    AppId creator;
    AppId consumer;
    char title[129];
    char description[8000];
    Id file;
    Id preview;
    std::uint64_t owner;
    std::uint32_t created;
    std::uint32_t updated;
    std::int32_t visibility;
    bool banned;
    char tags[1025];
    bool tags_truncated;
    char filename[260];
    std::int32_t size;
    std::int32_t preview_size;
    char url[256];
    std::int32_t type;
    bool accepted;
};
struct VoteDetails {
    std::int32_t result;
    Id id;
    std::int32_t votes_for;
    std::int32_t votes_against;
    std::int32_t reports;
    float score;
};
struct UserVote {
    std::int32_t result;
    Id id;
    std::int32_t vote;
};
struct WorkshopList {
    std::int32_t result;
    std::int32_t returned;
    std::int32_t total;
    Id ids[page_size];
    float scores[page_size];
    AppId app;
    std::uint32_t start;
};
#pragma pack(pop)

#if defined(_WIN32)
static_assert(sizeof(Mutation) == 16 && offsetof(Mutation, id) == 8);
static_assert(sizeof(SubscriptionNotification) == 16 && offsetof(SubscriptionNotification, app) == 8);
static_assert(sizeof(Publication) == 24 && offsetof(Publication, agreement) == 16);
static_assert(sizeof(List) == 416 && offsetof(List, ids) == 16);
static_assert(sizeof(DatedList) == 616 && offsetof(DatedList, times) == 416);
static_assert(sizeof(Action) == 24 && sizeof(ActionList) == 616);
static_assert(sizeof(Download) == 296 && offsetof(Download, owner) == 288);
static_assert(sizeof(Details) == 9760 && alignof(Details) == 8);
static_assert(offsetof(Details, file) == 8160 && offsetof(Details, accepted) == 9752);
static_assert(sizeof(VoteDetails) == 32 && offsetof(VoteDetails, score) == 28);
static_assert(sizeof(UserVote) == 24 && offsetof(UserVote, vote) == 16);
static_assert(sizeof(WorkshopList) == 624 && offsetof(WorkshopList, scores) == 416 && offsetof(WorkshopList, start) == 620);
#else
static_assert(sizeof(Mutation) == 12 && offsetof(Mutation, id) == 4);
static_assert(sizeof(SubscriptionNotification) == 12 && offsetof(SubscriptionNotification, app) == 8);
static_assert(sizeof(Publication) == 16 && offsetof(Publication, agreement) == 12);
static_assert(sizeof(List) == 412 && offsetof(List, ids) == 12);
static_assert(sizeof(DatedList) == 612 && offsetof(DatedList, times) == 412);
static_assert(sizeof(Action) == 16 && sizeof(ActionList) == 616);
static_assert(sizeof(Download) == 288 && offsetof(Download, owner) == 280);
static_assert(sizeof(Details) == 9748 && alignof(Details) == 4);
static_assert(offsetof(Details, file) == 8152 && offsetof(Details, accepted) == 9744);
#endif

template <typename T>
T payload(std::int32_t result) {
    static_assert(std::is_trivial_v<T>);
    T response;
    std::memset(&response, 0, sizeof(response));
    response.result = result;
    return response;
}

}  // namespace steam::workshop
