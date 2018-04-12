Return-Path: <hughsient@gmail.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=85SPW6S+rop1wnEfZDtyAlPNsKHh/HfTmza+ovZJ6s4=;
	b=p3NKNRZUbfDzqFukhTcj0Fe09W5XRLI4Dm6DpKB3E4xwx1tUJdnvjpem95bP28L/F+
	FSWMujozHLb4oakqyP/rGovknquI4GiQVk8xLHlskmlfzPW+bUlDMbkICQioyJBj8Mzu
	K0QhgQ2o9fTOYvLZTDnws+rSrEqrTl+R5wzdXMXitxG/tGnACWolotzGNAMIyKecz7/m
	CLdRCnoZegfgvRp41vt4wpVN4aEf2gZnIKE6+QvykSnWHfYWKYo3UsQUcbLd4f6YOCBT
	0Oln9Xn5vYM4JVnE6d6NOQiJICNjWJByurSm/A3vkxRBA8ypJGBSq+WXYosjg6TMnZZg
	QcOQ==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Thu, 12 Apr 2018 10:47:39 +0100
Message-ID: <CAD2FfiHM0oUaQnGoE3apXR7gX2mW6NXbfRnChxoGGq7W+QKdPw@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Subject: [Lvfs-announce] Feature requests for the LVFS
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

I was talking to Peter Jones last week, and he mentioned that a few
vendors at the UEFI PlugFest were requesting new features for the LVFS
-- which was news to me! As a reminder, as your friendly upstream
maintainer, please remember to file issues here
https://github.com/hughsie/lvfs-website/issues -- I can't promise to
add every requested feature, but I can try to make your lives easier
where I can. :)

As an example, one un-named vendor wanted to limit the roll out of new
firmware files to 1000 machines per day. This sounds like a good idea,
but I'd need some guidance on what kind of UI was expected. If this
sounds interesting, let me know.

Richard.
