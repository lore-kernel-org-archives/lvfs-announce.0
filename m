Return-Path: <hughsient@gmail.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=5kWxiF5oTb1KI8XyoM6wauhwdVLSKVjQ06jlvPQ43Sw=;
	b=daa41wpJ6d1ZEy/mfD0OJtoP/4AjUWKT4oN9wNfLGyBcM7jmon7xxNPneqiMeEigQt
	3OaoNTBAf9romsVDTKp9belIDoIJaP/bbKV+K7umpqSqqpHSNrbmuDN440IPxlD5Munl
	csBwmbVvkdpSlayw6FmwLF1zIcQqLHH+aI3kzOafVYjL6e5vYLf7LtF3PSdOMp/cbJ6d
	kvrQGp0++ce9YkjgJSjOw/PBLuOMRxLiur5OAu3YoE6K7TeJtvj6w5XMhYRYJ3T9k2gp
	u/aX/wiwrdrkAN86r111MrmktR0y+KOSflcLQV9DnaiEqR5yV9DAWgJLixOv6l8wiyaf
	g92g==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Thu, 20 Jun 2019 09:18:37 +0100
Message-ID: <CAD2FfiE+2Kj+ZKtJt-ZF0S7UAWd7LAYK23p7UUQUB-O6Vr9zDA@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Subject: [Lvfs-announce] New LVFS version being deployed today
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

I'm deploying a new LVFS version today so there might be a few minutes
downtime getting everything set up. The new version primarily consists
of changes making the LVFS easier to deploy and making it more
maintainable going forward.
If any uploads fail or anyone notices any weirdness please let me know
offlist and I'll fix it up right away. All the CI tests pass so I'm
fairly confident it should be utterly transparent.

As a reminder to everyone, in the next few months we'll be:

* Requiring a <category> value for all firmware:
https://www.fwupd.org/lvfs/docs/metainfo/category
* Requiring an LVFS::UpdateProtocol value for all firmware:
https://www.fwupd.org/lvfs/docs/metainfo/protocol
* Banning including words like "Device Update" and "System Update" in
the <name> -- these are already added by the LVFS automatically using
the category

If anyone has any questions please just email me for more details.

Richard.
