#!/usr/bin/env -S PYTHONPATH=../../../tools/extract-utils python3
#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

import re

from extract_utils.fixups_blob import (
    blob_fixup,
    blob_fixups_user_type,
)
from extract_utils.fixups_lib import (
    lib_fixups,
    lib_fixups_user_type,
)
from extract_utils.main import (
    ExtractUtils,
    ExtractUtilsModule,
)

namespace_imports = [
    'vendor/samsung/sm7225-common',
    'vendor/qcom/opensource/display',
]

blob_fixups: blob_fixups_user_type = {
    # Mark the 64MP sensor mode as Quad Bayer (capability 4) instead of Samsung's
    # high resolution capability (21), so CamX accepts full size (9248x6936) streams.
    ('vendor/lib/camera/com.samsung.sensormodule.0_0_sony_imx682.bin',
     'vendor/lib64/camera/com.samsung.sensormodule.0_0_sony_imx682.bin'): blob_fixup()
        .binary_regex_replace(
            re.escape(bytes.fromhex('02000000000000000000000000000000010000000000000000000000000000001500000000000000170000000000000000000000000000002b000000000000000000000000000000000000000000000010120000000000008c0d000000000000')),
            bytes.fromhex('02000000000000000000000000000000010000000000000000000000000000000400000000000000170000000000000000000000000000002b000000000000000000000000000000000000000000000010120000000000008c0d000000000000'),
        ),
}  # fmt: skip

module = ExtractUtilsModule(
    'a52xq',
    'samsung',
    blob_fixups=blob_fixups,
    lib_fixups=lib_fixups,
    namespace_imports=namespace_imports,
)

if __name__ == '__main__':
    utils = ExtractUtils.device_with_common(
        module, 'a52xq', module.vendor
    )
    utils.run()
