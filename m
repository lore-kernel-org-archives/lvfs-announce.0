Return-Path: <hughsient@gmail.com>
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp3.osuosl.org 7404D6124A
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp3.osuosl.org 270596123E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1686744101; x=1689336101;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=yAfeUUNyH/MVEFm7okAxVKQZJpLpYXxB6exvt0EmQxo=;
 b=D6lAZjsB6R/M3vVdUm4jf7sLCotgYnwwPT11BVZir22cf6zDNb0WpqXAN5vTBswkai
 EqGbONPm72zJVLPNkv56vbL6EeZQN09Bg049UclYHJgk2TRg0Pf4qkIA18uJy2AzV/Zf
 7BwVuf/a5kYmnWF4fAJEvSJYJDIG3I9MxHLWPtpwjecP+YFmjT7SVTou2F/Bu6rrPRwB
 OS5QF7p2B8Ij/tYCpKsLoaaLdMV9C708/UbVqJzJ+y9EWb1LdS0oLud+T67kO3r0NmtJ
 Ix/0QMA0VFEXPg8DJjtYXeneDTodhwhxKdczw3dqo9khBGnBgNH2ToWGgfF1X1GPsNlG
 +NFg==
MIME-Version: 1.0
References: <CAD2FfiHvrBAmNpMxLDGYr7vd1ZMqtQbr+vxNw1GJVCXAnCccrA@mail.gmail.com>
In-Reply-To: <CAD2FfiHvrBAmNpMxLDGYr7vd1ZMqtQbr+vxNw1GJVCXAnCccrA@mail.gmail.com>
From: Richard Hughes <hughsient@gmail.com>
Date: Wed, 14 Jun 2023 13:01:28 +0100
Message-ID: <CAD2FfiEV0wmmG94RjgPYGwQ9E31eFGGV5Y8nC5raZHSkhgco6w@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Subject: Re: [Lvfs-announce] Please upload a signed report before pushing to
	LVFS stable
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

On Fri, 25 Nov 2022 at 09:47, Richard Hughes <hughsient@gmail.com> wrote:
> As the LVFS edges towards 80 million firmware downloads

It's almost 90 million downloads now.

> I=E2=80=99m soon going to merge some new deliberately scary warning dialo=
gs for vendors that want to push firmware to the stable without proving the=
y tested the update by uploading a report.

We merged this a long time ago, and some QA teams with no uploaded
reports have been clicking this button for some time!

> I=E2=80=99m going to start enforcing this for newly added protocols and t=
hen
> in several months time also make this a hard requirement for existing
> protocols like UEFI capsules and NVMe.

It's now been over 6 months. I'll be enforcing the "testing required
before pushing" step for NVMe and USB firmware updates today, and also
UEFI firmware from next month. Please see
https://lvfs.readthedocs.io/en/latest/testing.html#signed-reports if
you're no longer able to push updates to testing and stable.

Richard.
