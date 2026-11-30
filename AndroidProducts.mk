#
# Copyright (C) 2021 The Openfde Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

PRODUCT_MAKEFILES := \
    fde_arm64:$(LOCAL_DIR)/fde_arm64/fde_arm64.mk \
    fde_arm64_only:$(LOCAL_DIR)/fde_arm64_only/fde_arm64_only.mk \
    fde_ftg340:$(LOCAL_DIR)/fde_ftg340/fde_ftg340.mk

COMMON_LUNCH_CHOICES := \
    fde_arm64-cp2a-user \
    fde_arm64-cp2a-userdebug \
    fde_arm64-cp2a-eng \
    fde_arm64_only-cp2a-user \
    fde_arm64_only-cp2a-userdebug \
    fde_arm64_only-cp2a-eng \
    fde_ftg340-cp2a-user \
    fde_ftg340-cp2a-userdebug \
    fde_ftg340-cp2a-eng
