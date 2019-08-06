Return-Path: <hughsient@gmail.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=+Xv3Jcfwl3LaQldX+FNv2nYWa1YX/D8dFK8x4rhrQ/4=;
	b=ZTROrUAMpk9tyIGe40mGK3ckOXedXnOBAHLLS5ZmW+ajaH9mXacr2Ir7ZOYWfh1QhQ
	LD21L+CfscK4V9yQV5QzwrHnbFfy7eOaQiA4W750t1OBPUSpmtfRF8s1J/r+qXgothHZ
	ZLgjEEDuy/VQXmscGB1njixXcvln8PpHH4NRJ9Nn63chtKgr5SXJZeI49fyt2+U8sIJs
	leuozKNtTOTTrNiFHifldZ8WSbpffIBfYzeVeY1e7KMVVJ5J4PCJMZ4UPVc1qLWHLOJt
	hYXpUwZ/AChKB7KUnabO9ds2FakabHPRjS62bQTYCGzyrMb9IgnZM2q70WUeam+P9z43
	hwWQ==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Tue, 6 Aug 2019 15:20:10 +0100
Message-ID: <CAD2FfiFpMzB=HdvdQB7R4B7TXqQpXzfFR+_jNrX01MUJOEYKVg@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Subject: [Lvfs-announce] Version 1.1.3 Released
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

This release adds the following features:

 * Show a nag message for admin or manager account without 2FA
 * Do not use AppStream-glib to parse the metainfo file
 * Automatically demote firmware with more than 5 failures and a
success rate of <70%
 * Allow firmware or vendors to enable DoNotTrack functionality
 * Show the user capabilities in the headerbar
 * Protect all forms against CSRF

This release fixes the following bugs:

 * Retry all existing tests if the category or protocol is changed
 * Do not allow forward slashes in AppStream ID values
 * Use a proper AppStream ID for the CHIPSEC shards
 * Show flashed messages on the landing page
 * Better support firmware requires without conditions or versions
 * Do not allow AppStream markup in non description elements

Richard.
