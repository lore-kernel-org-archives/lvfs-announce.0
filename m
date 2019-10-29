Return-Path: <hughsient@gmail.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=0EVwvQvLiaZ2+M9Vt7Z2bROiIt3613YeMPdkgpph2+w=;
	b=XJYod4YR5/OVXLIbImH9jJuy/yoTWszG0PSiOnIXwPX7R+QgeFWF8QHw9D16LDx528
	QsuKJrtXWrHQOTB/BdFddmgUBVCfhZt/mcPocdxU3G+yj6DwH8ToKzb8Nhbj97P+zwia
	+agcSeaX2fkzbRIbNfXAJ6s5ArWSMvReyN1xP9vOTc0/NG1YZgjK5fEZgiWdf0/3WYr8
	pQWFIhQQpWUME8HwHPW+aIgUGiMCyWmHcfnSyrT42qHKVWFsOSENzyjBTm3gGFyyU28p
	WL3DMLo8SZYffLAzmtp/IVn6e56Uiywr72EjCRpD5gzZjGTke/CwYiPsOEdv3QbDtDJq
	HuOw==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Tue, 29 Oct 2019 11:52:43 +0000
Message-ID: <CAD2FfiEP-3_EAWt=9ui0Y2TAJ0GFvP-EteYLpiFRS2kjc6FJSA@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Subject: [Lvfs-announce] Planned Downtime Today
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

I'm planning to take the LVFS offline for about 20 minutes this
afternoon to upgrade the storage capacity which is currently 85% full.
We're now storing about ~18Gb of firmware on the LVFS and so I want to
move all the firmware to a new 150Gb disk which should provide enough
storage for the next 2.5 years assuming the linear ~3Gb/month growth
is continued. They'll be a short 2 minute downtime to re-provision the
storage, and then a longer ~15 minute downtime to copy over the new
firmware and perform some tests. If the migration is a failure, we'll
revert back to the existing disk.

Richard.
