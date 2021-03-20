Return-Path: <hughsient@gmail.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:from:date:message-id:subject:to;
 bh=y5If8adHw87WOVORi10t4oLxLfgYDZAAe3E6oLl3sCQ=;
 b=Bq9ZLZ6MISBjIcDRQpfPaSq9M1jfm3TcySkVVDqlitJG/QTv833cskO67Yx98CF0LY
 M3WmGcOowOc1hKIJ7EvZWAGO1idzw6S7kycee9lj3goR/X5km0si77pID39dFEeqjQi0
 QlI9OjGHQ/SJaGX1jlmOcZdAAS07A1CRqxeNmdZbCni+OUb7+lVegtP0qV74w9tJ1TmT
 Odp/Hkxqq75tt2ybD7yyT9/CTwmHHzEPHP3kTNDJkIBhuy8FkL2DDZbTIkZfenUE7aU0
 0AjmBEEtZlMwTdFA05e2MuWrtQZt7sDYNRvJNIM6rpkUiFNI9b+JVr/2yFuiEkCqLfbu
 sUJg==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Sat, 20 Mar 2021 17:44:37 +0000
Message-ID: <CAD2FfiG4LMxyOuUaVR_7GXN6ekg5b94q_s0HQCY7kUvSSNHzEQ@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Subject: [Lvfs-announce] VINCE auto-issues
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

I've just enabled a new plugin on the LVFS which automatically adds
VINCE issues to components where a matching CVE already exists.
There's nothing you need to do, but if you see issues added to your
component when firmware is signed then don't worry. The Component ->
Issues screen will say something like "Added on 2021-03-20 17:10:34 by
anon@fwupd.org" and that's because CERT already has a VU# issue for
that CVE. You might also notice we now log the user, and the
timestamp, for each added component issue.

In case you're interested, a VINCE ID is a superset ID that allows us
to tie together the same issue, but where different OEMs are using
different CVEs to track it. See
https://www.sei.cmu.edu/news-events/news/article.cfm?assetId=641759
for a good introduction. You can also add VINCE issues using <issue
type="vince">257161</issue> in the metadata.xml or by adding VU#
issues on the LVFS the same way you're adding INTEL-SA and CVE issues.

In the future, we'll also be using VINCE to enforce the firmware
embargo date for security issues, although we're waiting for new VINCE
permissions to be created to make that possible. I'll email with more
details about setting the restricted embargo timestamp when it's all
working.

Richard.
