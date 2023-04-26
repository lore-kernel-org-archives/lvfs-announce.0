Return-Path: <hughsient@gmail.com>
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp4.osuosl.org DD6D541E34
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp4.osuosl.org A326741E30
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1682534251; x=1685126251;
 h=cc:to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=iPc0lf885J3jnVfOqLvzz2bdJUNRAxkCPfXUBxJy1Rw=;
 b=LHNIk+rk3a1VHbbTS6g5+ThNCCHYUssYXCUP2SQNtx/8Mfya+TATW8OPOXEWgoi/U6
 T2iFQpLfP+swGdgwwCffWA5ZK3IpbksW6iGLRH7mlki8sLV2Waz852h1uI2MhjtXuEEo
 tL3QDzl1oNnZ9Va+sh8jp6BuiqkdTEk93/EDI8/aET+IPLUaRZ2AXBPt2OfLn3ndiKMs
 +2g0aqUCAs1cgGBIc6mlmLehFQPF73KnVaUhSCoicJfbysqLOCbAn8BjS6oNy0Lghioj
 BL/7S9Z8l/1bsXyOEFWXcrVtaYifEXUyppKLCnvRvQyFbCHeqMOTl9MN2w9VaBs8plc1
 h92g==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Wed, 26 Apr 2023 19:37:19 +0100
Message-ID: <CAD2FfiHYvNrnSxtVJHJjzmPOAxdKuvxexV3APNb4rYaDE_VB8w@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Subject: [Lvfs-announce] Vendor PSIRT teams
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
Cc: lvfs-general@lists.linuxfoundation.org

Hi all,

I've just deployed a new LVFS version that shows if each vendor has a
Product Security Incident Response Team (PSIRT) team contact URL. The
PSIRT URL is normally a link to a website e.g.
https://www.intel.com/content/www/us/en/security/security-practices/vulnerability-management/vulnerability-handling-process.html
but it can also be an email address e.g.
mailto:username@vendorname.com and tells users where to report
security bugs affecting devices from that vendor.

In various places, but most publicly in
https://fwupd.org/lvfs/vendors/ we show a red cross next to vendors
without a PSIRT team defined in the LVFS. If you see a red cross and
you *do* have a public security reporting page please let me know and
I can update your vendor details. Questions welcome, but please reply
to the general list. Thanks.

Richard
