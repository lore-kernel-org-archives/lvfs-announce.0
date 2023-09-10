Return-Path: <hughsient@gmail.com>
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp1.osuosl.org 0A805813D6
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp1.osuosl.org 5B66B813D5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1694327716; x=1694932516;
 darn=lists.linuxfoundation.org; 
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=aBEDjm0bCFGgnl5yL2KOJAYOsAxGbQJVQYHZPkQAuX0=;
 b=UJQLkyHDi3ql27YG9KpMO8i8o9Jp9NlcuqIdjBwy3VWzcc4CwDvT0BwWKAQDeEWRHY
 JBL+C6E6Iq7CXOWb6teZ+uaLM9u2ePrbhgwLtl0Od/p4TAAnMle/pBjHi6WEmbMxP0W8
 +lq4Mse9RxynkuqDfG/ElIekowkV6lbU0iqUzAaU28oc0+rH6aotxAXTiaR3pnw5+gJC
 z+W32rDIvfWzFy9n1hBKONprPZj11OLYntcRkTmQFnnokFs82AMzXEcW796oJl5/j9qF
 aB7gSlTUpZ6CtOxNmb52tdJSBMWDvp6R1qsguERmHG+2CTs5ozL0hJbf+JBbjznt/hBz
 qw1g==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Sun, 10 Sep 2023 07:35:04 +0100
Message-ID: <CAD2FfiF4smL7X83p6H5FB0f-smAkZJTSKqFsy=b80kYDXwJ8sg@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Subject: [Lvfs-announce] Requiring fwupd >= 1.4.x?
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

I'm thinking of disabling LVFS/fwupd updates for #fwupd versions <
1.4.5 to be able to delete quite a lot of compatibility complexity on
the LVFS. At the moment we support every fwupd client supported since
1.1.0 which was released on 11th July 2018.

The only distros this would affect are:

* Debian Buster (went EOL over a year ago)
* RHEL-7 (EOL, and EUS is not available for fwupd).
* SUSE SLE 15 SP2 (EUS ends next year, but they're okay rebasing to a
newer fwupd version)
* Ubuntu 18.04 LTS (now out of standard support, but in EUS with Ubuntu Pro)

Looking at the stats on the LVFS, very few people (as in less than
10/day) are using the first three, but a few thousand per day are
still using Ubuntu 18.04 to update firmware.

As a reminder, the only branches that are getting security fixes and
semi-regular releases are 1.7.x, 1.8.x and 1.9.x -- and so using 1.2.x
(on 18.04 LTS) is not at all supported by upstream fwupd. That said, I
don't want to upset any vendors that have customers paying for Ubuntu
Pro and expecting firmware updates to work, or if there are any OEMs
using 18.04 LTS for validation.

If this affects you please let me know, off-list please. Thanks!

Richard.
