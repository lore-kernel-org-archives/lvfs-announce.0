Return-Path: <hughsient@gmail.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=Fx+47eTEudVzf4vo4esp88RGkrG1J+VtuQDBm4NVgdY=;
	b=vMPECC39Hn3U9vCnWaSQrfhIryH0jId4L3eS05UEQk+Mx1qdXMSjH8UQ1/3WLvxUQy
	ASTdwJdnwToRfvV7tuG9uG8qUb6NLwhsRlsbg4s8IPthfUGFeSkrCJPAXOp8arKdY1LY
	Mx3O6kpNbxFkdWkF+pkg4Lsl5YsEdvoWlu0Yup1kpOgJDw6D09R/SGv8haqgB9A+heZN
	PLKyCbtwe7ObV9uF0Uc0qYNY2DFGmwv9uHovPyZGIKWHbPw/g+8HGo4UVIzeWuSdwbDV
	KgiBlghZKjkCY1NJrNM+sIjaxEMhTXErzC2mPo5ZbaNJR3U0TtDTuZKpiJD8aUOJcMeG
	kEgA==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Sun, 27 Jan 2019 09:06:30 +0000
Message-ID: <CAD2FfiHPrSc0OFbmufoHW_GU22D6j-ErODOZDtvae8Jm14rTUA@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Subject: [Lvfs-announce] New features on the LVFS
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

This weekend we deployed two new, smaller, features on the LVFS.

* The first feature is only important if you are distributing GPL
licensed firmware on the LVFS. If you are, there is a new source type
URL to include the <releases> section in your metainfo file. This
should point to the release-specific source code that can be used to
rebuild the binary from the code. GPL firmware without source
information can no longer be moved to testing or stable. You can also
edit or add the source URL in the existing "Update Details" section in
the component view.

* The second feature may be useful to larger OEMs and is available for
both free and proprietary firmware. There are currently quite strict
limits on the format of the release ChangeLog included in the
<description> part of the metainfo, or edited on the LVFS. For
instance, OEMs are not allowed to include links within the text and
have to adhere to a style guide. All firmware can now specify a URL
like <url type="details"> within the <release> section. This could
point to a website page or PDF description of the specific release.
This would allow vendors to provide more information about specific
CVEs or detailed technical information. Whist the update details
should still be considered the "primary" method to convey information
about the firmware release, the URL may be useful too in some cases.

In time, fwupdmgr and gnome-software will show both new URLs if set.
Both new tags are documented in more detail here:
https://fwupd.org/lvfs/docs/metainfo/urls

A reminder for those that joined the mailing list recently, last week
we added the 2 factor authentication feature which I encourage you to
enable if not using OAuth:
https://lists.linuxfoundation.org/pipermail/lvfs-announce/2019-January/000010.html

Richard
