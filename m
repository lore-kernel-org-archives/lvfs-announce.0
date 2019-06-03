Return-Path: <hughsient@gmail.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=N9oyQ8dnPV+QDTwV+hA7kfsar96cNNZ6DhKlCbqqu0w=;
	b=JgyKrbzifSpdhcJpPALULvCITwHoo89xX45EuOCew9HIweapeUXS6IheMuO/yU/N2o
	M5uk7UydUeL3bcJ7QJagkmEPLgZ1L4zg0a5r7wmnLYcKadJrhDbVSwltSNBb5AlWH60O
	FS8ZPvppaQvW0eij4OEUmPVgHGW/kZITuI+igLxWRTjTn/DT0dOOTEgb9IEVyF/uPeu/
	DE7+Lv1W+Xqb3P208jL3gZNddvc2dMcgNga3jpZttu1EgxHYPolBA6b0FGfrf6gExhsd
	arTn7TShtgL6vTp+4HaAvgf9zudcqp4pMHK5B8ePpb3MRGL/Sz8roTpzGj+ITr+DcAx4
	WCFg==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Mon, 3 Jun 2019 12:34:21 +0100
Message-ID: <CAD2FfiE47RawaQQ+eDcvzZioJ-ggfH8x_MjhTHNjXpKRPgEn-Q@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Subject: [Lvfs-announce] LVFS Version 1.1.2 Released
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

* Add a new plugin to check portable executable files
* Save the shards in an on-disk cache which allows re-running tests at
a later date
* Add a failure for any firmware that is signed with a 3-year expired
certificate
* Add shard certificates to the database and show them in the component view

This release fixes the following bugs:

* Make it easier to enter multiline text as plugin settings

Specifically, firmware is now being checked for expired Authenticode
certificates which expired more than 3 years before the upload date of
the firmware. The LVFS is also looking for test signing certificates
that really should not exist in production firmware. All existing
firmware on the LVFS is being tested, and the test backlog should be
complete by this afternoon. All test failures are currently waivable.
If you have any questions or concerns, let me know.

Richard.
