Return-Path: <hughsient@gmail.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=mime-version:from:date:message-id:subject:to;
 bh=uBNwVtK2OEPLy8e6MgQQ13ZFJr1oWjdYn+mPlh0PVRU=;
 b=VRGb2//xx5YPq6+u2yNi8sYDrwFB8Jvvqa6jou9XbghSzbQuKGVuJ/K7oInZSCT6L5
 mfVMxF+Ww2Ha07fQV399SQvMtYGeKlDb9dFFazASfvpN8Eug+SM9NY8xJHSrcDRIBajX
 3tExvXP9yCROZ9dgltw6jkFqbRSdl/yUJrlS1rChpUDrEvUaYi1siY9GseBwMOxsbWe0
 Va25v9s4gh3T4+wIZFnjg9gTE1/yErKJre3yE8q3SOhKXAux9iVsimT0RWssWezAZiHO
 7081KMMuLw4TOkJRxyeTUGhfYY2NL94DjA0yAuO0545TekH1TxTqWgrjGsnq9OCjFzm4
 CCfQ==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Wed, 27 Apr 2022 13:24:43 +0100
Message-ID: <CAD2FfiG+Dy5PpYj2z6rpJyBX+nU5_sNM9P_dAjYYghUAxxzsew@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Subject: [Lvfs-announce] fwupd friendly firmware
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

I want to make it easy for ODMs and OEMs to choose components that
already have fwupd plugin support, and for that I'm proposing a
specification called "fwupd friendly firmware". There is more
information available on https://fwupd.org/lvfs/vendors/prodcerts --
but the basic idea is that we list components with existing fwupd
support so that the ODMs know what to choose to avoid having to write
a new fwupd plugin. I'm being asked to recommend fwupd-compatible
silicon all the time and this hopefully scales better than me replying
to email.

I'd like to include more hardware that I know we already have support
for, and I'm sure it will be good for all involved to have as many
devices listed as possible. There is more information and instructions
available in the new documentation pages
https://lvfs.readthedocs.io/en/latest/prodcert.html

Any questions or concerns, please let me know off-list.

Richard.
