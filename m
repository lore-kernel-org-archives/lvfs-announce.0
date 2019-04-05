Return-Path: <hughsient@gmail.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=T4v0Uc6U1VJce39/itTbvmx0fNrkvXojx6utmYvD9To=;
	b=TrlCRFN2mfoPYPJVmjCYV79eR7h8C8ZnWicZvY4vDgcK8UZUiCPbHLb7LDdOA9lPaZ
	9vmIN3LJV42yRbXKoovLM9CKcYWi64/GC1OrLHKyWSONgdOKNguIQG8kjN6nPLUwi0Zs
	kX0rbDMsg7eWwfpD7Iu7S6lTQeZfQqj9OaaJjrBghcxgAR1c+u7oA635/JtQG0TX7Xiq
	VtWLV5KfTX+tNtJqd0s3pM8GSD1TNm4N/b2F5NHe3tmcZnAXep5Q1h7dOd8cB2aipquw
	hda/6FrELD/P3pJE0F+WS68leStobDw3gORLCP4x0T9bJH4cFUyy68B+ijy3bGTsqnVp
	F+nA==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Fri, 5 Apr 2019 14:05:25 +0100
Message-ID: <CAD2FfiEae0JTn5_WXxE1EmecTx71S7M+LzondrjaM-YWjw=AmA@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Subject: [Lvfs-announce] New shell for the LVFS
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

As the LVFS grows we've gone from dozens of firmware files, to
thousands and I'm expecting that number to grow to tens of thousands
of files before the year is finished. As such, the UI was starting to
starting to feel bloated and busy, and some pages were taking tens of
seconds to load. To fix this, and to allow us to grow further, I've
just merged and deployed a new shell for the LVFS. The UX is broadly
similar, but notable changes are:

* A landing page that is interactive and visually more engaging

* The addition of a dashboard page which is used for logged in OEM
users to quickly see what's happening to firmware they are responsible
for

* The addition of filtered firmware views, along with an internal
search functionality

* Many panels have been split up into easy-to-understand sections

* Many improvements when using mobile devices and older browsers

If anyone finds a page where the rendering is broken or buttons don't
do the expected action then please let me know and I'll fix it up
straight away.

Richard.
