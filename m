Return-Path: <hughsient@gmail.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=mime-version:from:date:message-id:subject:to;
 bh=uOV49341yV+WtAic6dO4grwgJFb3NI1mbAb/nmloIFY=;
 b=Tf8iJnE8biLnNKxDLN/AOk8PQqNoSHQsFCw+5sWwfISRk62wLJ5NVGWA/TZ6ine4zx
 QpgUG09HLDjXfRwVehenzCUmeQbEZqYzXk2iI/nJY8SjR/YD4vT/bYjR+asVTUYP9WXH
 6yllTTP1kJMt3vPo9gEe2ipKrq5nTvfIVcORN+1BGzXfRbiDk5UB2Kz5Nf2R8tzPj/B3
 8rEo9PF07vXrsOHY7ziDiwdF/nWnwiB/G2roUN8Ltkludu0nk4BXdXrdOTI4E4BXQJ39
 OZFN1z04WfcHVLvlU3d27TKFi9OkWTWM+nLJnt+Boj0rOWWsSmUnKKKOPmCdZ9mSL8Rp
 EGvA==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Tue, 25 Jan 2022 11:20:29 +0000
Message-ID: <CAD2FfiEUDnxdW2Rbf=gB+ZHoohAdyVQXx=L8ogihAmn-yF3tuQ@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Subject: [Lvfs-announce] LVFS Community Meeting: Alternate Branches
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

We normally only allow the silicon vendor, the ODM or the OEM to
upload firmware for hardware, and only if that entity has legal
permission to upload the file to the LVFS. The security model for
fwupd relies on standardised registries like USB and PCI, along with
immutable DMI information to ensure that only the correct vendors can
ship firmware for their own hardware, and nothing else.

This strict rule breaks down where the OEM responsible for the
hardware considers the device end-of-life and so will no longer
receive updates (even for critical security issues). There may also be
a situation where there exists an alternate (not provided by the
vendor) free software re-implementation of the proprietary firmware,
which may be desired for licensing reasons.

In these situations we can now allow another legal entity to also
upload firmware for the hardware, but with a few restrictions:

* The end user must manually and explicitly opt-in to the new firmware
stream, perhaps using fwupdmgr switch-branch, with a suitable warning
that there is no vendor support available and that the hardware
warranty is now invalid. This means that the alternate firmware must
set the device branch appropriately without any additional
configuration.

* The alternate firmware must not ship with any code, binaries or
generated assets from the original hardware vendor (perhaps also
including trademarks) unless written permission is provided in writing
by the original hardware vendor.

Some real world examples might be providing a Open Source BCM57xx GPL
firmware for Broadcom network hardware, or providing a coreboot system
firmware for a long-EOLed Lenovo X220 ThinkPad. In this instance, the
LVFS may be the legal entity distributing the firmware, which is
actually provided by a trusted contributor who has permissions to
upload and hardware to test the update. In other cases another legal
entity (like coreboot itself) or an individual trusted contributor may
be considered the distributor.

In all cases the specifics should be discussed with the LVFS
maintainers, as should any concerns by licensors or existing
distributors.

I've decided to make this functionality the topic of the first LVFS
Community Meeting which is happening this Friday at 1700 GMT. See
https://github.com/fwupd/fwupd/wiki/LVFS-Community-Meeting-2022-01-28
for instructions. If you would like me to add you to the Google
calendar invite please let me know. If you're not comfortable joining
the Community Meeting I'm happy to get private feedback via email too.

Richard
