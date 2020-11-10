Return-Path: <hughsient@gmail.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:from:date:message-id:subject:to
 :content-transfer-encoding;
 bh=uDsTWZ5dsQWi8Rem4505PIQtMoX9fNO9IPYxPajY8Sw=;
 b=fe5/pe04r8m8x2FCyQKAZ8PSHIiGIVFPUNKQr0Ex8GaEeEEi+dvYFgy4mm0Ru3Wa6j
 DRHQpUWHlG/v4njqyNNcSA7QcjgZIWCG5g9ACMWcIsDsJAE4O1xIEJaS9NYrcx0qgbVr
 oeScV77k/ylk6E3oHHEytbo2uGRr2HiiJnCaqJyE+X1S90WTiFeHBVH6Kdtx/JOktLSt
 hSzD5Bk5eG0eQFuTcCojg+1ftGqb433ggjvUh0rOnZOhyvEyKZASrwebX6KF7XmLS8XH
 gaEjKV9dDfEZZTOg59vJSOar8FK/OyoO2gwyHfYsJguymMk8nLo8P+6/oHTXKQoHMx/1
 8biA==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Tue, 10 Nov 2020 10:42:08 +0000
Message-ID: <CAD2FfiGB3=xx5p-xG7fFXOgQAWNi8yW-=gzQpX=nb9=-fQ7aPA@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Subject: [Lvfs-announce] LVFS Planned Downtime Tomorrow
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

As some of you already know, the LVFS will be unavailable at 1500 UTC
for several hours on 2020-11-11 to migrate to a new server. We=E2=80=99ve
moving from a single VM in AMS to a scalable modern architecture
managed by the Linux Foundation. The website, user and vendor accounts
will continue to work exactly as before.

User downloads of firmware should be unaffected as we=E2=80=99ll do an
instantaneous DNS cut-over, but you may find your account has been
disabled until the new servers are all online. You might also find a
few minutes of download count logging has been lost during the
transition. The transfer of data should take less than 10 minutes, but
please be prepared that the migration might take up to several hours
to be fully working. If anything goes seriously wrong we=E2=80=99ll reactiv=
ate
the old server and abandon the migration. I=E2=80=99ll send another
announcement when we=E2=80=99ve done the cut-over and done all the required
testing.

Again, apologies for the disruption: If the migration goes smoothly
then we=E2=80=99ll have a new scalable architecture that has redundancy acr=
oss
two datacenters and almost unlimited storage capacity. It also means
we can deploy new LVFS versions daily without the few seconds of
downtime that are sometimes noticed. The professional sysadmin team at
the Linux Foundation can fix problems without everything relying on me
being able to SSH into a server.

We=E2=80=99ve been working on this for a few months, and tested migration m=
ore
than once. If something is not working tomorrow after about 1700 UTC
please let me know off list.

Richard
