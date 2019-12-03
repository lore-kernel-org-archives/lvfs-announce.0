Return-Path: <hughsient@gmail.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:from:date:message-id:subject:to;
 bh=Hgugqo+W9WOW+TbRJOR3ALXGBYY1ZxCzuZlN2nZJNCY=;
 b=le/ONfe7d6++jeRNQ9dAhsaX25ktE0kJPzG8a4+NHZgIJWAWlpiukdzNQFnnGrnK6f
 6O/MswBtBVW2jJbC3pCfSO5niGzXhArCdpugI2q/bnXhD93EEevdSDGuf3h49wEWgNiu
 HRDZYRwmuXQv67ep9qFiaYXL6bKH88C5662b1dAtdxGdhQKFi9llVCnJNqL7bFEtywXv
 SECyBm1AVf4PwpYt2vC5BfksReK8m/oePgHRwgvW5Q09fx1gdxNNnElvNaPIIpo8twz7
 pto7qBSm2Ty8VQScv5auKbBbvnXzj/2Ps07KPXEG56lyw3Zt1NLa0fPa+6oUGAT7vUM8
 Y5fA==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Tue, 3 Dec 2019 22:09:23 +0000
Message-ID: <CAD2FfiEyTweHxGShW=zUt5T1CmTRFVrYjQC7cJExhhkmsdOUnw@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Subject: [Lvfs-announce] Identifying a release using a vendor specific tag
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

A few vendors use a vendor specific text tag to identify a specific
firmware release. For instance, Lenovo use an ID like N1NET43W to
identify a firmware, in addition to the model and the version on their
homepage. I have struggled to work out the mapping between real
versions and "alternate names" in the past and I think that the LVFS
can do a much better job at managing this kind of metadata.

I've just deployed onto the LVFS server some new functionality that
allows the vendor to define an optional "release tag" in the web
console and/or in the metainfo.xml file itself. This new attribute is
documented here https://www.fwupd.org/lvfs/docs/metainfo/style but the
basic idea is that you can change the template for the metainfo.xml
file from:

    <release version="1.2.3" date="2019-07-02">

to:

    <release version="1.2.3" date="2019-07-02" tag="N1NET43W">

If this feature is widely used, I'll make the release tag more
prominently shown in the LVFS, and also allow end users to search for
a specific release using the tag name. If desired, we can even include
this release tag in the fwupdmgr and UI too

There is no immediate requirement for this extra metadata, although it
would be really helpful if it was provided for future uploads if this
is relevant to you. If anyone has any specific questions or concerns
then please reply off-list. Thanks.

Richard
