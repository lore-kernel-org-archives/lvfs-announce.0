Return-Path: <hughsient@gmail.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=zEW3PWFMOl4DpYuiLyVZZRtoxbHoUxxurmPZNqN27zY=;
	b=Kxn2FB24PKfwZowNAHq6muAPKebncSdoOd+1Z/7ZYNy2xrgExDJUyFseWeCuWWhI1H
	+hLEhzaluZYh563KUPOG60qQNuDmo0LCl3AUvFF1xPV3JDgKWRnFiD8vcdoJn8n7a7im
	Lp9A9DcJoBgqve+3j7ia85Ov9gEv5RF60eWNr2dc7xo3qzi299Sq/muKgB4+z+mJDNSP
	OZPR9gIG6Bz879P2lNMNU90eKNm0seGx3bLyaQ/M5ODN5vptrem79fwFsFxeGzK/GlZ7
	eV1iEFCZx0lhwylMH8UN7mPAJ6vG2F+le94IG12XDLJl0NWBJ69hMryXBtuDgOjyP69j
	rsdw==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Mon, 20 May 2019 09:46:19 +0100
Message-ID: <CAD2FfiHV1oWoL+r-3iO6EVtxBVt0i_TYsao9dbnkxSBRAy7oxA@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Subject: [Lvfs-announce] Consumer and Corporate Management Engine Updates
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

I've added two new optional category groups. If your vendor has a
distinction between consumer (no vPRO) and corporate (with vPRO) ME
updates this email might be interesting, otherwise you can delete it
without reading any further. If this applies, for future uploads, you
can use this in the corporate metainfo.xml file:

  <categories>
    <category>X-CorporateManagementEngine</category>
    <category>X-ManagementEngine</category>
  </categories>

...and in the consumer one:

  <categories>
    <category>X-ConsumerManagementEngine</category>
    <category>X-ManagementEngine</category>
  </categories>

...and where there is no distinction, continue to use:

  <categories>
    <category>X-ManagementEngine</category>
  </categories>

It's important to include the "generic" X-ManagementEngine in the two
new types to maintain backwards compatibility for translations. It's
also important to list the "preferred" type first. If anyone wants me
to mass-update existing firmware components on the LVFS let me know.

Richard.
