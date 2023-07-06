Return-Path: <hughsient@gmail.com>
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp3.osuosl.org 0545661021
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp3.osuosl.org 662A160D52
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1688657434; x=1691249434;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=QwxRH35HLbuUXujfIAYXJLxjVPL4FPvVTHtHIinxGtI=;
 b=dne30xTA/SHVLW9MgknzYDlZSaeEC+fGwWTktT1529ZAAd5p6LjLyr1rj2PeLR/zgV
 3MA5z5AMazwZSkcdcHc5NRXBAmpgavL+7/wUUx1Uc4U0V7dGM1SXxefyBdnpXqpx3X0l
 fN2S1KDKpHtnnKKwlBWx1RPRaf9Mu7/D1YDEd7BYhsMYD6nQHqwz2BuNTEDhj4H3tk7k
 RbCiy+1FCySU+VFmglzDxR5E14R41lrRLs8jAls5DHwZz3lG2FyUGYVUB7oNEwisTq+R
 MpO0baEpfgnr05HPLKrPovP77tMzP9qFqU4YV6G1hCPk61HTm1pP709WfVPo2TRLkqC2
 cj4g==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Thu, 6 Jul 2023 16:30:21 +0100
Message-ID: <CAD2FfiGRfyDrufM2qOEhya1uxCy4d4zAq_Z8FWT5fngPtpZGXQ@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Subject: [Lvfs-announce] Remote Metadata XML Rebuilding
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

tl;dr: Metadata is going to be rebuilt less frequently.

I wanted to let you know about a change I=E2=80=99m going to make to the LV=
FS
in the next hour or so. At the moment metadata is being rebuilt after
the firmware is re-signed. This takes seconds for smaller vendors, a
few minutes for the larger embargo remotes and several tens of minutes
for testing/stable. This leads to the =E2=80=9Clatest=E2=80=9D metadata bei=
ng
invalidated on the CDN multiple times per hour on average and means
we=E2=80=99re not using the CDN effectively. This also causes problems when
syncing when using the PULP_MANIFEST as the content of the remote can
have changed before the mirror has finished syncing.

So, to reduce load, locking contention and bandwidth I=E2=80=99m going to s=
et
the LVFS to only rebuild the embargo remotes every 1h and the public
testing/stable remotes every 4h. This means you might need to wait a
little while from testing using the public remotes after pushing to
testing. During this time the firmware is available in the old embargo
remote =E2=80=93 so it might be a perfect time to do that end-to-end testin=
g.

Richard
