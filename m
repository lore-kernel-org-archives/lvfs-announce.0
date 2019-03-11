Return-Path: <hughsient@gmail.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=2e/isLleIJj8DzxHDErd4/uyBC9rhzHoGUFhPhCtADI=;
	b=korExWwzw83AXPBmXLMlAHr3aCIkvbzOaVCKftrqaQoLwe8YWJQo1Wjqo8SMy0BViy
	yopRZyGXVDkn9FlPcZ9u8oI0tvAtVutL94CEcVCAi5ujUlVgVUNVRqJFp4vBfKyJ+noL
	94WhKsYpxU/SoyaOfVFsdnyL+LKIAswxM3fzNqemVTYJZ2XX70+vv7hu4xw/1kOJoXC3
	TIQEPbpNCt3f4+OXSdfcNH5vLI7fx7Ya+rqoVdhEJbBE4PabiWlJhKx8RVRA/pLxa+DN
	zhdr2h3dOyPbXDHjSSIpFd0iBwLx+tUb1MPAUmQDJ6aC8KLAsElXls74FIElP3rHmWRv
	cpFA==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Mon, 11 Mar 2019 15:45:30 +0000
Message-ID: <CAD2FfiESHqU-RhZbuBojsnFp7pnP5uMOR4xtSJt9wc757FmuCQ@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Subject: [Lvfs-announce] LVFS is now testing DFU files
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

For a few months UEFI UpdateCapsules have been checked to see if they
contain a CAPSULE_HEADER file prefix. Some vendors have now fixed new
uploads to include this required header, and many others are working
on it right now. It's still of course possible to 'waive' the results
and ignore the test, but in the most part the extra check has been a
positive step forward.

Next on the list is DFU files, which are now scanned to ensure they
have the UFD file footer as required by the DFU specification. Any
firmware test failures without this footer (or where the footer has
incorrect values) can be waived by any vendor QA user. I've enabled
this test on the LVFS and ran it on the existing firmware marked with
protocol org.usb.dfu and there were only 4 firmware files that failed,
and I've BCC'd anyone affected.

If it helps, fwupd can convert a "raw" firmware image to include a DFU
header, for example:

$ dfu-tool convert dfu old.raw new.dfu
$ dfu-tool set-vendor new.dfu 0xabcd
$ dfu-tool set-product new.dfu 0x1234

Any questions, please reply off list. Thanks!

Richard
