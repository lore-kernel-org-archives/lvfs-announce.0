Return-Path: <hughsient@gmail.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=mime-version:from:date:message-id:subject:to;
 bh=slhcaFBGJAaPi4xvDycE08LZq+8OKyF29AnehZo/Ccc=;
 b=AHpl5CItfrQDZEZqTmPyMSO06uAWyg7s937aeA2IQCw1qIIH4z9Wpj0QuU4PSokKjK
 bEJ6eqtV0AisYjkl96x9RGlfYkDfmaoNHVIXlZNawy7KpeIlkkFMJoGjp7i7TGrJdXss
 01WDgitLeZ5C6kCEYnbL+8MheEH9Q5+0GR2FqN1XtAdZcMrXk592iGTvq5HH/qmgobkD
 zM8xZFhGrdGOG1G9aPubwP+Yyb07wYJvyXJmANqE9JzBCpdEffABf0z7mf3keimLuKxD
 xRawBtST3HN54E8p/aHJ04MsPTIs5IANGhlBXZ+dK+Dj3sxgqufCbo+50gmO//IiK6Ki
 jpSw==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Wed, 24 Nov 2021 12:54:43 +0000
Message-ID: <CAD2FfiHiOYVkT4JcDeWdhLSGDi=uv=F+fos01VvD3=qbqeAZUA@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Subject: [Lvfs-announce] Uploading firmware automatically using curl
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

During the most recent LVFS survey, a few vendors expressed an
interest in automatically uploading firmware using the command line.

I've now added some functionality to the LVFS to make this a lot
easier than before:
https://lvfs.readthedocs.io/en/latest/upload.html#automatic-uploads --
although the old @robot method is still working as well. This new
method is designed for small firmwares (less than 50MB) and larger
firmware should use the interactive async upload interface instead.

If you have any problems, please let me know.

Richard.
