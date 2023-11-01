Return-Path: <hughsient@gmail.com>
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp4.osuosl.org C41D54EDC2
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp4.osuosl.org A7C374EDBA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1698850699; x=1699455499;
 darn=lists.linuxfoundation.org; 
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=sv+V4phgbHi0yu7/UMWISvBb1DbHdMBFYMGln0Kim4A=;
 b=fC/IHnA9T1idSigO6S3fIejE1zOTlNCEbScEY3oKwS+4+rbcef7NFje8CRJZJzBGnO
 IBoyushp20UMKRLifwn16SRJox9LCVrJguR7WOTgkq6lJ7tm3DqmXHjdw4Cxv6zsXtCQ
 U7nRqFvbmLWaZ0phGRSYqL5cwEQ73SgVIxH7IwyRVG+aAlDRK+hzL9GEsD//XlppupK2
 WdY48Hlm97Flhp8cChIj1rmMif2MmfEDdrxqERDJc/vX01tv61z1ykqi6SxGLb+kJ2ho
 yCLno8i9Je65Xo/zRzwm/RWy5jtd8eGkt4UsL3VR6oayUfvpoe/Im8poLqVzgNyPSKpy
 R9aQ==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Wed, 1 Nov 2023 14:58:06 +0000
Message-ID: <CAD2FfiFMfgAY1ez7a_cJ0LUpcHDZTmyVR6umQBbOJrzKzW-jAQ@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Subject: [Lvfs-announce] JSON firmware details endpoint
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

One OEM asked me if there was a JSON endpoint for getting details
about the firmware uploaded to the LVFS so that they could check that
the firmware was in the correct state automatically.

Two hours later, there now is -- showing all the firmware the
username+token can normally see on the LVFS. It is documented in
https://lvfs.readthedocs.io/en/latest/upload.html#automatic-uploads --
if anybody needs anything else please let me know.

Richard.
