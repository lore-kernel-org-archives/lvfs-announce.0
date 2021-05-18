Return-Path: <hughsient@gmail.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:from:date:message-id:subject:to
 :content-transfer-encoding;
 bh=4NLtwT5I5bV5PJbCfS4JY7u3wo5TtFRCuVBScuMG+Uk=;
 b=gLfc6fal/vIzWI2+NS4QxsSjNuEPQpTh2LZfPtAV1PXROF5gyod0Z6dfFx8a/vWww5
 vHMsE3aF3UX7Fez+T8H8Qq/9qGC+r5kbCZ2sIbKaThJe4uvV0GNM6vt1fiQhMkUoCXfo
 k04G4NHcsPbme6fH5XKz00C8FJSgOeFSCeAA2tJB9dbmw+cCTjXq/oGJZ011y8SfsjHw
 /jM0msOcyCz1dEGgv1vMric3iObBjLMWfHxD1L8QfRMMa5K42mGscsff6eHu7fEapK5Y
 0NAeEMy5cMyHMzrye6Me6UZjnjew6e0MxN2no2LUGTZvSkkSoPFeOR+vaRuyPYe1oc4P
 BKZQ==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Tue, 18 May 2021 19:39:43 +0100
Message-ID: <CAD2FfiHoXL5B83-cL+pu_5mv9pWQzw+V2SGEL6KSS6_xPJr5rg@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Subject: [Lvfs-announce] Update descriptions in components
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

I=E2=80=99ve just deployed a change to the LVFS that adds a requirement to =
the
update description of at least 10 =E2=80=9Cuseful=E2=80=9D words. A lot of =
the recent
feedback from real users has been that quite a few of the update
descriptions have been almost useless, and numerous independent
studies have shown that poor update descriptions greatly reduce the
number of users actually applying security updates. Some of the bad
descriptions reported by users were literally of the form:

* =E2=80=9CFixed security vulnerabilities=E2=80=9D
* =E2=80=9CFixes menu bug=E2=80=9D
* =E2=80=9CNone=E2=80=9D
* =E2=80=9CUpdated the Diagnostics module=E2=80=9D

None of these actually described what was fixed, or helped the user
decide whether or not to apply the update. The update description for
each firmware is being read by *thousands* of users and we need to do
a lot better now we're deploying to more than a million devices every
month. I think requiring 10 useful words (not including tokens like
=E2=80=9Cupdate=E2=80=9D, =E2=80=9Cfixes=E2=80=9D, =E2=80=9Cbug=E2=80=9D et=
c) is a very low bar and the very least we
should provide. Of course, providing longer descriptions than ten
words is better still. As a reminder you can use lists in markdown
format, and a single empty line will be treated as a paragraph break.

If anyone notices any detection failures please let me know, also
including a link to the relevant firmware on the LVFS.

Thanks,

Richard
