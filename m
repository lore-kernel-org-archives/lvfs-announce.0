Return-Path: <hughsient@gmail.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:from:date:message-id:subject:to;
 bh=aeM3pEU02cejlZBMY18qN/r7SDYuV/9VLbepFJ6AWBQ=;
 b=e5jTAZphn78vyOvDqiPj3OL6r849a155R2KcIR9ot/UD1MV5Psfe9b4sCGuURo0wy5
 7ZKuy8aD9lCADP4NZfYH5QxFbIXrgWWkq0JiycinhbZl+gxtI/Z3XHSqgQWUeG3KJjCU
 T22Hv8krGqPv9slRH6IxPEwi5aFJc8JarFt0nE/V47pL2ofyppUQToLtcMdTTFAr8yyi
 tFVRvv7x0QSCqrH6UB9AUibAySd4e8lmiWDpgik6q1mL6ACLOCfWH7h5Pjbo/T7VBl4A
 tVFpW+fDEadwQ5IeBkoxnvXaL61PYBsW/myPV3ZZLJABwdYc9CjGajqbW5+R+XIvNMrg
 bokQ==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Fri, 26 Feb 2021 08:40:46 +0000
Message-ID: <CAD2FfiHmFXeqbXLZBiTF0xZmfV+Lo4zuKevqeA_0FOHczSdmmQ@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Subject: [Lvfs-announce] Migrating legacy groups to vendor-id restricted (2)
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

In September I announced I was making all the embargo remotes require
a vendor ID. This happened as planned, and now I'm doing the same for
the public remotes. See
https://lists.linuxfoundation.org/pipermail/lvfs-announce/2020-September/000049.html
for more information about what was required and why we're making the
LVFS more secure.

If you've accidentally forgotten to tell me your vendor IDs, or if you
need additional vendor IDs added to your account please email me. I
can make vendor-id changes immediately with no firmware or code
changes required. If you get any errors while testing firmware like:

Not compatible with vendor: failed predicate:
[XXX:NEVER_GOING_TO_MATCH eq ATA:0x14A4]
(for old versions of fwupd)

Metadata has no vendor ID
Not compatible with vendor ATA:0x14A4: got ATA:0x1523
(for newer versions)

...then please send me an email with the error message and the output
of "fwupdmgr get-devices --verbose".

Many thanks,

Richard.
