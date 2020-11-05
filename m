Return-Path: <hughsient@gmail.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:from:date:message-id:subject:to
 :content-transfer-encoding;
 bh=0bXhQL1AyXX5NGohQQVKL9M2NkAPE4dcOZWN0tkeYtY=;
 b=PnCAWJf+u7fV116YKrKNg29fyz3Kx2imQqi7DTxPMAn+TZzkjCQbjoLDx+ONd+9Xjq
 P0NpEIs0rcmrah+ZTPIGNHE4QhM3nRbR0oi6CQr9A3+ieJPq4Wxkpg2853jNSRGG9FoC
 48mZkEDpFU4oah0r6ccx/xjYpbjitkl6+PBnWjPrzHVc2mgazMnBT/qZ7J+xDyvfFNBm
 aFIFD0DAA9oUlcTqrugruZu6jgGJ4F4EavarlWvajZJMeFGY+Ui+SU+evZMpcvPaijTV
 2g7psV4dS4EjCCL4BhyDKdNbiGl8I2CYt+cSjFaV0tS0P4XL+Z8VXJWyv6N08pRA8eP6
 d9Bg==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Thu, 5 Nov 2020 16:06:49 +0000
Message-ID: <CAD2FfiFNQjNNXkJLbSXF6Zm0xsiwp-GC=_FsPJnOj6QuUvUxBg@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Subject: [Lvfs-announce] Enforcing release tags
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

Today I merged and deployed some new functionality to the LVFS that
allows per-vendor control of the release tag.

The release tag is usually specified in the metainfo.xml file, for
example: <release tag=3D"N1NET43W" =E2=80=A6> but can also be specified in =
the
component overview page on the LVFS. In most cases the vendor calls
the release tag, well, a "release tag" and it was optional to add for
each component and for most vendors this behaviour will continue as
before.

The string attribute value is supposed to match the internal tag used
by the vendor for the deliverable, for instance the "Build Package
Name" used by Lenovo and the "External release Software ID" used by
Dell.

Setting the value for the LVFS is really helpful, as it allows four
things to happen:

 * Automatic details URL generation using the release version and/or tag

 * Better matching up of updates with Windows Update, which allows
providing more information to the vendor QA users

 * We can optionally show the same version string (e.g. N1CET75W) as
is shown on the vendor homepage

 * Users can search for the tags to go to a specific firmware release
for the correct hardware

 The new functionality is specified per-vendor, per-category. So it's
possible to add 3 inclusive rules for a vendor, for example:

  * All ME updates _require_ a "SKU" before being promoted, example
"SKUMEXXXXXX"

  * All BIOS updates can _optionally_ provide a "SKU", example "SKUBIOSXXX"

  * All updates of any category default to a details URL of
https://foo.com/download/$TAG$/details

I've set this up for a couple of OEMs already on the LVFS and it seems
to work fine. If this sounds something that would be useful please let
me know and I'll add the required VendorTag attributes on your
account. At the moment only the admin team can add, remove or modify
vendor tag rules -- but if this is interesting for the vendor manager
to control please let me know.

Questions or comments off list please, thanks.

Richard.
