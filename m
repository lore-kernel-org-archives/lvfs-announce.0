Return-Path: <hughsient@gmail.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=9jxQVpLw1yeR0ynwWB/ecTNvVJRw2wrbGKHcmYd6CSc=;
	b=sp9kpDyw1Z7owZ6gvf4hUY/a7bFuOmepuIeFn3+QHDIHyLh3TO7D2DWI0DH03vnzAO
	DbkCn41W4imC+C7huBrk7c3z/kA5ffWAjeRl+F3s9OFjIqu6ITi70C7xKYI3ZYo3/q79
	tAx8FnPc0f0S8MCVqoYbWE7XtODMdkPcGpoOxHYPsrrd6PYemU0psCdMg5m28Jf7O/Zr
	/yf8EtU/pUaitpJj17STLvuIVNyVquAD0hZlnvW5Y7R6NznE98aAEPNeVpj781ARW6G7
	zuvx59cQ5fceKgGW77/m6ZfbUuUkatAV6nxrFC/AVkXXqV/cxq2iGW+17BFgsmaYKUtO
	4Deg==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Tue, 6 Aug 2019 09:29:00 +0100
Message-ID: <CAD2FfiHQZk41wZ4LJMu_BTMTL1Oi982pqTCKz-1Vr8uTMFhwXA@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Subject: [Lvfs-announce] Thunderbolt controller firmware updates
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

For Thunderbolt controller updates, please include this in the
metainfo.xml file:

  <categories>
    <category>X-ThunderboltController</category>
    <category>X-Controller</category>
  </categories>

This allows the front end to show a localised version in the users
language and is more descriptive than "Foo Device Update". Some
languages want to translate the words "out of order" and so you can't
just append a localised "Controller" on the end of the string in all
locales. I think I've fixed all the existing firmware on the LVFS.

Thanks!

Richard.
