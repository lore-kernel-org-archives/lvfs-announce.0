Return-Path: <hughsient@gmail.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=R7XW0xdEx5Zls3qp0FlKpXrj7ZrcpMVxT1gg4v/PlWY=;
	b=K6eRll+URtl8oa3fcT2TN6L3RErzqURj4Hl4mmI4W8Wk/WH/n86N8h1TgzlR9yH5VO
	Tz8BQAkjTc4sl22mHC8Z8yQ4QeTTQBkr4E1JlsSCPSLEcN/Lm5x3lVGGy4ZcGnHMmC5f
	b22ixAQ3yePzrxZgo8NmlOY53BNRHbsh4r/JPwA3iylIkpRIU/k/MYX84g+hLc4/tpAD
	yPYWqg52fZPrbTpMH3O+RVIWkLWMGQSLHfbKnsMrZmh9fIXdsYxhdZvEOnerGoefRifs
	2hFGQ4hpNNuVzYQMGQkNE1E5ARcrtiSGgBqVbITOvSDDn8U6XUN61038ZwJDAy+eSA39
	ZTiA==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Wed, 30 Jan 2019 16:27:26 +0000
Message-ID: <CAD2FfiEW+E7nMtA3J_VLgVHY=10pWZmdpm+5yBX=wErf+TXYHg@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Subject: [Lvfs-announce] Migration to Python 3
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

I'm planning to migrate the LVFS from Python 2 to Python 3.4 tomorrow.
Python 2 has only 11 months left until end of life (no more security
updates!), and we need to upgrade to Python 3.x well before that. The
staging instance has been running Python 3 instance for some time, and
we fixed the last few issues today.

I'll deploy the new code about 10:00 GMT tomorrow, so if anyone
encounters any weirdness or the dreaded "The LVFS is currently
unavailable" please send me an email with any steps needed to
reproduce it and I'll fix straight away. If we have too many problems,
or something bad happens, we'll just switch back to the Python 2
version. Thanks.

Richard.
