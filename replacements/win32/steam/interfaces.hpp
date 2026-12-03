#pragma once

#include "abi.hpp"

namespace steam {

bool enabled();
bool logged_on();
void *client();
void *create_interface(const char *version);
void *user_interface(Handle user, const char *version);

}  // namespace steam
