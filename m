Return-Path: <hughsient@gmail.com>
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp3.osuosl.org 739B160AD6
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp3.osuosl.org 244E3605A3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=oe7XApsNZrLunYaXVqXPQCGZVFcjDdnCWuaaz7iNH4s=;
 b=WehnPmu8upKO6lrJpCG1DwBC9+HDy/y45DaRUQkeOhZB9UOD/qwr0d5snKY8A32HQD
 iD9AMJI2/AW1vlPKIfFkwCEicsBoXA6jeXs3c+h+kjpdHCBxuWy9ZciJC0ClG+HlCScc
 KTaCO+rjwzXV0KUaMmQSqib8JcAjIqmIz/YZCNBY9Mg6Jhpk2jb+BA4E6EXF+EyX2jpD
 XJz4bGHNNVX8N04CHglzIbLPpeSByVTFxkUWF9gLTWGqyeLSdaDKf6aZ7LBHpwvOgrjN
 nV21kkurP1zrNX7Txc1wXph3IKLsyXX1HYFzMAlpMtyDcwGSIrX1F7/RR48hsUCi/Be/
 Iqbw==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Sat, 8 Oct 2022 13:20:10 +0100
Message-ID: <CAD2FfiEDhVpFWNLUQouWtOiGVC6=U82UgY60VyZrq4hG7BL+-Q@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Subject: [Lvfs-announce] Adding SBoM metadata to firmware images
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

I=E2=80=99m going to soon merge a pull request which indicates to end users
which firmware contains a Software Bill of Materials. You can see a
screenshot in https://gitlab.com/fwupd/lvfs-website/-/merge_requests/1376

Why is SBoM important?

* The US government tells everyone it is
* Soon the US government (via an anticipated updated Executive Order)
is going to make a SBoM a _hard requirement_ for software (including
device firmware) sold to the US government
* It is probably a good thing to provide to end-users for security

So what do I want you to do?

Some vendors are already shipping SBoM metadata, and for those of you
that are, I really appreciate you being proactive with this and no
further action is required.
For the other vendors you need to start providing this data otherwise
you might have to scramble in the future. I should stress that SBoM
should be a requirement for ALL firmware, e.g. mouse, radio-receiver,
modem, gamepad =E2=80=93 not just UEFI system firmware.

Okay, so we have to do something!

I want you to include the SBoM metadata in the next version of your
firmware binary. Let's do an example for a fictitious mouse:
Lets create an example.ini file:

    [uSWID]
    tag-id =3D acbd84ff-9898-4922-8ade-dd4bbe2e40ba
    software-name =3D Runtime
    software-version =3D 1.2.3
    version-scheme =3D multipartnumeric
    product =3D MN100
    summary =3D MN100 Left Handed Mouse
    colloquial-version =3D b2ed6f1ed8587bf01a2951d74512a70f1a512d38

    [uSWID-Entity:TagCreator]
    name =3D Hughski Limited
    regid =3D hughski.com
    extra-roles =3D SoftwareCreator

$ pip install uswid
$ uswid --load example.ini --save ./blob.uswid --compress

The tag ID is either a random UUID, or a string, e.g. =E2=80=9Cmn100-runtim=
e=E2=80=9D.
The ID should be unique enough to identify the internal firmware part,
so you=E2=80=99d use the same tag-id for version 1.2.4 of the firmware on t=
he
next release, but NOT for the MN900 model, if you see what I mean. The
tag ID only actually needs to be unique within the individual SBoM,
and the LVFS isn't comparing them between uploads.

The colloquial-version should be the version control hash of the
source that was used to build the firmware blob =E2=80=93 but like a lot of
the other fields =E2=80=93 it is optional. Also note that the firmware does=
n=E2=80=99t
have to be public; the colloquial-version can just be a hash value
that=E2=80=99s only really useful as an internal employee. See
https://github.com/hughsie/python-uswid/blob/main/README.md for a lot
more help on each field.

Then once you have generated a blob.uswid file (or whatever filename)
it can then be included into the firmware binary blob itself. This can
either be included in free space somewhere (at any offset) or included
into the source code or into the DATA section by the linker. The only
requirement is that the uSWID blob is unmodified and contiguous, i.e.
not split across pages or sections within the firmware artefact.
Remember that you might also need multiple ini files if you have a
bootloader or radio component; each generated lump of firmware from a
different entity or source-tree needs to be described with an accurate
SoftwareCreator so we know where it came from. If this makes you
nervous (e.g. you don't want people to know that Broadcom provides
your radio firmware) then ask me for more details as there's a way to
mask this from prying eyes.

Ideally, the example.ini is going to be auto-generated by the firmware
build system (as it can then auto-include dependencies into the SBoM),
although hand-generating it is fine too. If you then upload this new
firmware to the LVFS, it searches for the uSWID blob and if found, an
HTML and XML SWID download becomes available. Most importantly, the
little =E2=80=9Ccross=E2=80=9D turns into a =E2=80=9Ctick=E2=80=9D.

If you already include a SBoM in a non-uSWID (but open-access format)
also let me know and I'll add a parser to the LVFS so the tick
appears. There is also tooling for uSWID/coSWID in other languages
too, e.g. golang if that would be easier for you to integrate -- I
also don't mind if you write the uSWID blob using something entirely
custom; the specification is fully open.

Any questions (off list) most welcome, although a lot of them are
going to be covered in the uSWID README. Thanks.

Richard
