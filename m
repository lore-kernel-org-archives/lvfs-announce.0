Return-Path: <hughsient@gmail.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=vbNunvWwYs8neFjITXeo0sSZ5wGn+r7QG7I7RsggD98=;
	b=ptFXbNPAQe4IGFDyIy3Rh/spEwlyda5eowU9VZm6YBE4FyAnS4uYhqVxZRnzMjn17J
	jWPMzg+qaNWwWisPrD/IOqNyGAXYtaCTf0DOs/1mQ3kKFZBIzQJGM84C1ur37DwawT3u
	jFE6MPxoEgaYHn6XI+VZ/D+7O4pzZ0m6OPyzrIFel/GjfaTH3dMUDN3tYb+j5IRD5JgU
	YmiCdJL+L7mO05YjTxByq73NGH1MLxEOeYnocCA0cuSd2t9zeJp5JlNyOUvPo3/4CI/m
	9woak4SR1Aur9J5VUJae/n9t/vlZtCrp0HghuiT0C69A0ErQc5jWWZy+8Z66jH7E8JWK
	+7eg==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Tue, 16 Apr 2019 15:29:18 +0100
Message-ID: <CAD2FfiFaYv=wBGNrmObWN-qw_LcqqHGgTf=XONaDwdCxgJ8bVA@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Subject: [Lvfs-announce] Splitting the <name>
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

I've been looking at the firmware displayed on the LVFS from all
vendors, and there seems to be some confusion about how to "encode"
multiple supported systems for the same component, e.g. where there
are two SKUs that have the same ESRT GUID because they share the same
system board. Until we come up with a better solution, please use the
following scheme:

<name>Range Model1/Range Model2</name>

So for instance, you SHOULD do this:

<name>ThinkPad T580/ThinkPad P52s</name>

and NOT do any of these:

<name>ThinkPad T580/P52s</name>
<name>FC30,NES30</name>
<name>ColorHug2 &amp; ColorHug2.1</name>

Using the forward slash in a consistent way means we can migrate
existing firmware to a new database schema without breaking anything.
Don't worry about existing firmware on the LVFS, nothing will break
and there are no additional warnings or problems generated. This is
more of a best-practice consistency thing rather than a new
requirement.

Richard.
