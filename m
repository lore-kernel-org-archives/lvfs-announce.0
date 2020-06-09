Return-Path: <hughsient@gmail.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:from:date:message-id:subject:to;
 bh=jdbe9Fi+NZgx9Rd/z7+sEsr1BAoCKBNgMaWKfBKo998=;
 b=YVQq9eRaqxhRxRJmCE4zle8K+s0SPHUd8ETUtG7JlQbrDqI6l2g9ya5/0lx11r10hW
 7dA/b/pGUH/O+ga65hsnhs/NmUzQMqTNrtGFGmn0Fd+cijlnWU2fwR9eyDnrvVpn8vYX
 sp5SpQ23VngjC3j696V2Mri4R796i+++ABzSHHGUmVk4rt8NQpAGEFrt8jzb7K3WdPh0
 vP4OIuoOgAEseUd9mJ+eMUHbVCdkKJZJHKJpKR3OgosNdqLVcImeAbPQlPjVF11VUJUr
 lYwB9yNR/azQQMEEvPciiWqwMTQralM4I6O0HZnMDGjk6jP3ik4PCLb2AxpiA9ewvEtv
 9gew==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Tue, 9 Jun 2020 17:08:54 +0100
Message-ID: <CAD2FfiE1Y8-egMY+U2u8CGkV_Z+v9Fvx3CYoaWVgio1Ta6Usmg@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Subject: [Lvfs-announce] LVFS 1.2.0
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

First, a big thank you: Last week we hit the 16 million downloads mark
on the LVFS, which is awesome. The number of downloads and also the
number of OEM uploads is increasing linearly month-on-month and we now
have over 80 vendors that have uploaded over 4000 firmware files, of
which ~2000 are available to the public. That's >25GB of firmware!

I've tagged 1.2.0 of the lvfs-website code. Whilst tagged releases for
webapps are not terribly useful to end-users (as we tend to deploy
straight away to fix serious bugs) having the release checkpointed
does make verifying things like corporate deployment upgrades much
easier. The main thing of note is that we've now moved away from cron
jobs and are using celery for async operations. From a user point of
view the only change will be that a lot of the actions that you used
to wait 5 minutes to complete are now done almost instantly. The
restrictions on regenerating stable and testing remotes are still in
place for CDN performance reasons.

If anyone notices anything that's not working correctly (e.g. firmware
that's not being signed within a few seconds, or tests that get
"stuck" for more than a few minutes) please let me know. As we scale
up I'll be adding more workers to the pool so that tasks like the yara
queries can happen on a completely different (and more powerful)
machine. The detailed changelog can be found here:
https://lvfs.readthedocs.io/en/latest/news.html

Richard
