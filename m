Return-Path: <hughsient@gmail.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=48rAc9NwlumhpVul6lo8MmT3JU0pcFz600T1ZWNuhgY=;
	b=DiB//AJHTTqMpbsTyr/UO1vViBEhnqqKS3rp7YC6LHWbVVTjaBfGY55qGflctsMokf
	T9idevmU72qAiSziGm6SbPqJNpaX1bKJ4kNu+tgLu7F+scCbeqSQll5LedMe4N5ljUiF
	EPx/D+OeXbFzKBZwnsdC4zd2XmhvWIhXzrB2BSSkVPipYlsEjWIDN28zn0Vclk+kUXPp
	msEOE3c/UayshLxsnniJsI9lJvhpdPci8azswJhV+O7gXz4ATDIcvi2pOZCg//WdaRop
	EV7vnlLT5vCgwB2aBUZQDPfGY28eTEQwzZS3Avm7GoVleNdDu6CPNjz9nIo7v4lyVk67
	Yb5A==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Fri, 17 May 2019 16:43:47 +0100
Message-ID: <CAD2FfiEZWKmdciNk71s1hVRM-xG9QJNXUCXbDHDyJicqsKVhew@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Subject: [Lvfs-announce] Unexpected downtime today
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

Today the fwupd.org server was down for over two hours. This was due
to the Scaleway AMS datacenter loosing connectivity with the resr of
the world, and affected thousands of other people. If you tried to use
the LVFS in the last few hours, you'll be pleased to know it's all
back to normal now. There is no root cause analysis provided by
Scaleway yet, but longer term we're moving to a more robust hosting
arrangement, with failovers for this kind of issue. Sorry for any
inconvenience.

Richard.
