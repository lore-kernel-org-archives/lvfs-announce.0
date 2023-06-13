Return-Path: <hughsient@gmail.com>
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp2.osuosl.org 3B3694063D
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp2.osuosl.org 6C93740116
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1686658490; x=1689250490;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=WjfgE0pQon5meFPZQnpbK2MJWwPmh/p9LjQDntibxCI=;
 b=lbEkwVTdP5gBfkSYFzTNBbUQoKf7BBWdMpKyoECPIOl/dM60aHFXju5h1mau+vJwL5
 w0/W9690tZrMUZ2jFGqDUqqVXbV7baeI//2hS43jY1MoFIKueoj4VANjCDm0/4oUOiia
 vSsDjeuYcCVdRDNZpmLIQrQDZYNMC25Nyqfg1C45azyADDmDXgXBArOMe/BfnIZYWb3I
 VNDKRyvsrF4WCx2qirxOCMaE2TCPlGzG6L7MxtakSEgxj3cBJtdeHEA+KoZUq4VEz0IK
 EgNAT70CQf+Ls5UPxvHskBQefuSm3kMTd2z/j1OCi5KfaDFtwzqM2E2D53Fbv/81A0Eg
 C1oQ==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Tue, 13 Jun 2023 13:14:38 +0100
Message-ID: <CAD2FfiEuRcHdRnvgSFEv=T5zYu4eYxxA7bD9=p3qgTswYCeVgg@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Subject: [Lvfs-announce] Reminder: Setting products end-of-life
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

If you are a vendor manager, please take a few minutes setting your
obsolete devices as end-of-life on the LVFS:
https://fwupd.org/lvfs/devices/status

This action means that users know when a device is out-of-support and
probably won't receive any more updates. Questions welcome off-list,
thanks.

Thanks,

Richard
