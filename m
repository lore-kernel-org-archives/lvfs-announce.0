Return-Path: <hughsient@gmail.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=mime-version:from:date:message-id:subject:to
 :content-transfer-encoding;
 bh=jOJ6cOw+CmsznkIafMKrovdOuZP7SsawLglovH8ZtPo=;
 b=b8SBnG5dmq+PxQ7iHKS9k3WwBWtIoCCiUz+x4B9ICsGYBEniktp3uWsd9j/G8rBa1p
 /7tIZS3E9TEbhWBm3bGuYa5P/2Kqt/tZCn1UlT3cvUPuN57dHKahfC3Vi2W0Vv/Wa5nD
 I17x7sSWIOeu0I/7mSE+gepIbOedInfNo1FxSF4vEbT2TH46DNKolA6mgGB1Q2ac3m40
 Ld0kPbkbt9pvAFy5ObIxywD6FmUXuVlcykCJLc4s5KmSJPUJ5fpDQZnLwYIPIYEv9XhI
 Elp3MSMUsEfeXKiw1OByfLQloDdDFt8oow+HhhKXS57k4hNgC6ZhMRMEv4FBOdPZzEMQ
 Cu9Q==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Tue, 26 Oct 2021 18:02:20 +0100
Message-ID: <CAD2FfiHMfxESP8px4wwWMpgpE36efbaDvgdK5NJi2253Ft7Xkw@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Subject: [Lvfs-announce] Localized update descriptions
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

At the moment update descriptions are only provided by vendors in
en_US locale which is unsuitable to show to 70% of fwupd users as they
can't read English. In the LVFS 2021 survey, about 50% of vendors said
that they could provide the firmware release notes in at least one
extra language without too much effort.

I've just deployed a change to the LVFS that does a few things:

 * At upload time the LVFS now parses and saves the update
descriptions in another language, for instance:

  <releases>
    <release>
      <description>
        <p>This release adds support for verifying the firmware
contents using fwupd.</p>
      </description>
      <description xml:lang=3D"fr_FR">
        <p>Cette version ajoute la prise en charge de la v=C3=A9rification
du contenu du micrologiciel =C3=A0 l'aide de fwupd.</p>
      </description>
    </release>
  </releases>

 * The update textbox has been split out of the existing
"Component->Update" panel into a new top-level section called
"Component->Description"

 * The "Component->Description" panel allows the QA user to switch
between text for each of the uploaded languages. In the common case of
having just en_US then the extra UI controls are hidden and it looks
the same as before. In the future we might allow vendors to *create*
new translations here rather than only allowing edited uploaded
locales.

Something to make very clear; we're *not* going to require vendors to
provide translations before they can upload to the LVFS nor so the
firmware can move to stable. We might allow users with a new
@translator ACL to add translations in the future, but that would be
subject to the existing affiliation rules that each OEM has with their
ODM or IHV. Allowing official translators to upload new localized
strings is phase 2 and not implemented here.

And as per usual, please heed the usual reminders about making your
update descriptions easy to read please: We've had a few cases
recently where users have reported bugs where the uploader has just
written:

 * Fixes bugs

..and also a case where the uploader went too far the other way with a
description like:

 * Raise SCL for GPIO 0x12 when aborting the in-flight transaction.

..and neither of these are terribly useful to the end user. The update
description is going to be shown in the UI, perhaps in a desktop
notification, for potentially hundreds of thousands of users and it's
super important to use high quality prose that informs the user of
what was fixed and how important it is to update.

As usual, if anyone has any concerns or questions please reach out to
me off list.

Richard.
