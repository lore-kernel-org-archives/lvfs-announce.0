Return-Path: <hughsient@gmail.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=87NIXtDaT1NrKpcILhps1tQSdtYKwgUw0I6KhpPkDAI=;
	b=ll9v7kI09qXWkQqONF0aVlAqy3nDmGvvtQraCSzbpy19m64M+8V17LOV/2UtAh5JKu
	i/cdXmvjvi6D3b3102jfElnghUvWvD6lXzv4HzYxJzBzo9eViL1mBKBpHq5F/AukZV0U
	IuWZmEGCjWRg1mbxpYtK21kTlerT3n4d4vPff2xF5Stl5l4+9JyffIEcfaXwkCv/kCbR
	GWRLm9Oqwe1jo82zWQ20uNu4wyIu1qppnDeJQBmGQkRKSReVPNih/b/vE9hhdTRfrD51
	VL5AHjBG8htppO+JyCeKRtwdN3M5RJiyFdfDCIm1gNmEwx6dQGLmOgn0aQYIrG6WzAKB
	RysA==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Thu, 10 Jan 2019 16:28:08 +0000
Message-ID: <CAD2FfiFJgwju1_Qf-mQ6=tfjMAHySbvOyr9C_qzT7ksktwpWPg@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Subject: [Lvfs-announce] Adding tests to the LVFS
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

I've just deployed a new version of the LVFS that scans firmware when
it is uploaded. At the moment it's just checking UEFI firmware to
ensure the capsule header is present, and valid. If firmware is
uploaded to the LVFS without a header it is currently fixed up at
deploy time by fwupd, but this makes it very fragile. Firmware files
without a capsule header can be staged for unintended devices, and we
have to guess the flags to use. Eventually I'd like to remove the
deploy-time heuristics in fwupd, although this can't happen for many
years for obvious reasons.

I've added a few people to the BCC who might have to read this email,
as some of their firmware is being marked as having a problem. As the
short-term workaround, QA users can still "waive" the test failure and
the problem won't show on the LVFS admin console. Longer term we are
going to be adding more tests to the LVFS, for instance doing malware
scans of the uploads.

There are some screenshots on
https://github.com/hughsie/lvfs-website/pull/232 if that helps.

If anyone needs me to write a small python program to prefix a UEFI
header to an existing binary, please let me know by creating a github
issue on https://github.com/hughsie/lvfs-website/issues -- thanks.

Richard.
