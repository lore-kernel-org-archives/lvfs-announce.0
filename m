Return-Path: <hughsient@gmail.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:from:date:message-id:subject:to;
 bh=3L7Gx7LePHF+hWoegcQOgO0kd1b25OHEo7ub/eYKEPY=;
 b=C4S/o9yxjH8VYAoaH2muL+uh7BFeALrm7/YHLs+5hVZObJEkHU2KXNtXofCrsXV8Kk
 cqmV1JGD7ZfY6H+/FmyqGiMta0zqtbEb+i4betxmncd/zIKozACwCXpe0v2EtDl7RlOz
 MExD0pPU2o8XuTqaKM/p7qq5fxboR0q55YuAqEiSSR+kWXw+xabkbSR7b1fo6jb1k+zw
 ns4iotvdd71dH44cDKbVDQPfHUqc/Kf+jvo1VcmqF7FbdjKN3wqfxM/yMnWekgDSbhC2
 3nnzNoSqWu0oIxSLvwUESVADKw+AXlHhzB0FPIfqnQg5X2P3QqUsY7vPu9s3G0xS8ZAX
 xeZA==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Tue, 6 Apr 2021 15:53:21 +0100
Message-ID: <CAD2FfiE8f5SoZxkGP_7yiXVntB+LtLJP1W9OZy_kZ_17VDDUgg@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Subject: [Lvfs-announce] LVFS version 1.3.1
List-Id: Linux Vendor Firmware Service updates about downtimes and new app
 features <lvfs-announce.lists.linuxfoundation.org>
List-Unsubscribe: <https://lists.linuxfoundation.org/mailman/options/lvfs-announce>, 
 <mailto:lvfs-announce-request@lists.linuxfoundation.org?subject=unsubscribe>
List-Archive: <http://lists.linuxfoundation.org/pipermail/lvfs-announce/>
List-Post: <mailto:lvfs-announce@lists.linuxfoundation.org>
List-Help: <mailto:lvfs-announce-request@lists.linuxfoundation.org?subject=help>
List-Subscribe: <https://lists.linuxfoundation.org/mailman/listinfo/lvfs-announce>, 
 <mailto:lvfs-announce-request@lists.linuxfoundation.org?subject=subscribe>
To: lvfs-announce@lists.linuxfoundation.org

Hi all,

I've just tagged a new lvfs-website release. Most of these changes
have been deployed for some time, so nothing to worry about for most
people. I've included the release notes here in case these are useful:

1.3.1 (2021-04-06)
==================

This release adds the following features:

 * Add a firmware timestamp that specifies the CVE embargo date
 * Add a LVFS component problem if the version format is inconsistent
 * Hard require the version format to allow pushing to stable
 * Record the reason for moving a firmware to a new remote
 * Record the user and when a component issue was added
 * Support VINCE security advisory IDs

This release fixes the following bugs:

 * Allow uploading files with all issue types
 * Fix some checksum confusion for duplicate firmware
 * Fix unpinning files using Pinata
 * Fix warnings with new SQLAchemy versions
 * Never include generic components in the mdsync data
 * Return JSON for robot uploaders
 * Store the old remote ID in the FirmwareEvent
 * Use the remote name, not the icon name for mdsync export
 * Write the <issue> tags into the AppStream metadata

As usual, I'm happy to answer questions or concerns off list.

Richard.
