Return-Path: <hughsient@gmail.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:from:date:message-id:subject:to;
 bh=f9VOxb5J4K+ttyDxqNlaFXpyVUwTMJJZtUqSPkQO3PQ=;
 b=pwIIGi2OGkOB4pjyF2UtOOYqHWn9huV9qyu7PJaDuzzaZXnrsC9VDA/MbFe0liq9Hl
 AHmTQ1bU/n898PFH78g+gouiz/+IO2IjawDdJdMKnwbOGcGuhlon543Uoy5yC+/LeoMA
 KBx7ipxMx51pH+idOVrEwcy5HDqzZzIM3uIdK005Ae3LIuVAlcodLb5QRDwzTuQJyHnT
 Rhqdw2mWmtd0LtCrmOVFQLfDDMQfk2VxEtDIn6iTlA6abU6vCxbs0uSw20QT5mFOhhqn
 RQEoM+dQHs7hhHllYyb0C0t3oH8UAFODxvSxBxpfeu3J3rAZaIO7tWn55ko6DS8I6GYu
 B/Xw==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Wed, 5 Feb 2020 16:52:11 +0000
Message-ID: <CAD2FfiFU+ZF-kL+Tfxx-CHxHu6vLHeSGW5sWN=P=HC8qENyHjQ@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Subject: [Lvfs-announce] Microcode checks on UEFI firmware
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

The LVFS now checks processor microcode versions for uploaded
firmware. We only compare the versions with other firmware _of the
same vendor_ in testing or stable. If the microcode has been
downgraded then the new test will fail, although the failure can be
waived by a QA user as I appreciate that *sometimes* it's not an
accident, and the downgrade is the right thing to do. Of ~450 firmware
files scanned just 9 issues were found, and all were older versions
than the most current. This message is more a FYI for the future :)

There are some more details and a screenshot here:
https://lvfs.readthedocs.io/en/latest/testing.html#microcode -- I'm
happy to answer questions offlist.

Richard.
