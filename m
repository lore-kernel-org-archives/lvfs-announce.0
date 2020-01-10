Return-Path: <hughsient@gmail.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:from:date:message-id:subject:to;
 bh=6A1uypEY0BYdmHo8o/3TtuOdhRBSiSo3zCdy3wI9oPc=;
 b=AurVxjidHbHXVwT6QfzMlnw4pAqQ5nHIgKFIPjn2X0OmvlTI4KhK7vkvHP2K1+vXOU
 5tWu4cFMc7544/9kdOOSrTMEwkG3IUDyYmn5x/N1BG7zOVP8Ps2eAszZhG07ZUNyqNWj
 b7JkM3CUPQQWQIvPcS5//sy648kGlJmHY8LS/gHR4QPgTgUgAJdWKAuH7MXUbi4QpHCQ
 +UZ/VbrZAKDqddI5tOEqgNLY6ZS+UFqxc+ACNklDYTNNrMmb/q1gpI+HVZ3iYuVljQHk
 8zDGtJ3RKDMzqY1vyyNniEmpVDi2rF26EHLowa5fi2cEyh2ofWgUonv3qC2LKMc5j+/O
 Whkg==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Fri, 10 Jan 2020 16:42:37 +0000
Message-ID: <CAD2FfiGZQ=4ge5G8BqvfLrEiiU33+HRV-ie6drvTmVNX=Wnvfg@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Subject: [Lvfs-announce] Formal documentation for the LVFS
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

First, happy new year to you all: I hope you all had a nice break over
Christmas.

I've been asked by one of the consulting companies[1] working for an
ODM to create some more documentation to understand the architecture
of the LVFS and some of the finer details. My last 2 days have been
spent collecting the existing documentation and adding many new
sections to https://lvfs.readthedocs.io/ -- I'll be adding more
content and fixing up some of the layout problems as it is requested.

If anyone has any feedback, or has any ideas on new sections to
include please let me know. I know the LVFS has somewhat evolved over
the last 4 years and I'm aware I need to do a better job onboarding
both vendors and other people investing in the ecosystem. If you found
an LVFS concept difficult to understand that's not covered in the new
documentation, please let me know.

Richard.

[1] https://fwupd.org/lvfs/docs/consulting
