Return-Path: <hughsient@gmail.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=qL7QQ+AsMLznSHv9fAIo8GnfTkl4aOcECQtZafGRz4c=;
	b=NgyeW61lviE4O6xD27b4wIAC2BzzeQy8jTv+06RBPOFVr8fcYvDgUN1NBhyOlx5EOI
	E5hxjADVqqwoEO9Or9BnzeP1N547MUiPOB/VR14XMao/F/jirinYXYf2+fTqyVpuuQA8
	bmUN0llwDQ2V2lE9F3VRv2pg4lnMHys8e1K2nJ7ltFwQAUMTFsymOyzCJLffjlCd8ywO
	wISFsmAXK06t9Lj7a2cDOknZb2plJmzgabOoCvLhK81ie+03yUnCtk5EXdKAKs0RonMh
	WozvYfEWZ+YwNfcQ66zXjyVlypL7Pvi+lCDC5dHJ7FY6MjK0JNfUI1fBuCkIWmloFX3M
	U6yQ==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Thu, 16 May 2019 11:04:37 +0100
Message-ID: <CAD2FfiHaAYW6xRaagrcWudKqBQhg7SJehNLuNifhJi5RAuKQog@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Subject: [Lvfs-announce] LVFS Version 1.1.0 Released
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

* Run CHIPSEC on all UEFI firmware files
* Show details of UEFI firmware volumes for capsule updates
* Show checksum differences between public revisions of firmware
* Provide some extra information about detected firmware shards

This release fixes the following bugs:

* Only decompress the firmware once when running tests
* Make the component detail page a bit less monolithic
* Never leave tests in the running state if a plugin crashes

Richard.
