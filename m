Return-Path: <hughsient@gmail.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=E+JZoofd23hm69w84XH0N1CfsAJlsyC2LwGjt2/KKf8=;
	b=KWXbOPVdaO0IoWM4NbsfJgmWPEaRZNGbjs+nW3y+mT0ldvAL7I/dzKstvE2IHbeP8H
	jyWbYSh//Axgy6he19Ib30jWBjNawZW2D0OnXlMqox2pVbSfU1NT9gP22hTHOAkHXW7B
	D1eji0Vfs3iFmxWQEaKmnuU8OOkdoyPAL3o6KgzFtDScoiv+nwhCSp5vcvOHP3v0mdtS
	nvKRHw/heyrah/4/+G/dnhHlS8T+yHBO31PgeIUvK2DYoC27yxATWB14wBX384o1UVIK
	HwdpPyqVXQJDyQwZDfif74VxUF1VTg65ZHGfgFd/NVc6nqj1WONHeVCuvxWWP2S5vOEi
	MiFA==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Fri, 27 Sep 2019 10:38:54 +0100
Message-ID: <CAD2FfiFdBmFD9vVfzJset24AH+V_qeya-irmDkpFzeccjepFQQ@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Subject: [Lvfs-announce] New feature to disambiguate firmware with the same
	name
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

Today I've deployed a new version of the LVFS that includes support
for the <name_variant_suffix> metainfo tag.

This optional tag isn't useful for most vendors or most devices, and
is only useful in the case where there are multiple variants of a
device with a different <id> and the same <name>.

This is most typical when there are two different SKUs for one device,
for instance one for the China market, and one for the US market but
where they have the same marketing name. In this case the name variant
suffix can be used to tell the firmware apart. The suffix is appended
to the name in brackets, so for instance Logitech could use it for the
RQR24 and RQR12 variants of the Unifying Receiver so that there are
not two "identical" names in the device list:
https://www.fwupd.org/lvfs/devicelist

Some notes about the <name_variant_suffix> tag:

* Only use this optional tag if the <name> would be duplicated, e.g.
if there are two variants of the same hardware. In 99.9% of cases you
do *not* need to use this tag.

* If you have to use this tag, use a short string, as it will be
appended to the visible name with brackets *if required* to
disambiguate a list

* Don't duplicate any part of the name in the suffix as this will just look odd

* You can add the name variant suffix on existing firmware (even in
stable) on the WebUI with the appropriate permissions. You do not have
to release new firmware or re-upload existing firmware with a new
metainfo.xml file. If you add a variant suffix using the LVFS it will
take the usual 4 hours to regenerate and be visible in the stable
metadata. If you're experimenting with this new feature, please use a
firmware in embargo.

I think there are two vendors interested in this, and everyone else
can just ignore this email. If anyone does have questions about the
use of this new tag, please ask me off-list for advice. Thanks.

Richard.
