Return-Path: <hughsient@gmail.com>
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp1.osuosl.org 263CB827C5
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp1.osuosl.org 4DF34826C2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date; bh=zwiF93ccSq+aPponlT7EzTunvcarxy2et4uyJwbMutA=;
 b=kEqbrRWWt4G35zE3UBEHc6DhF30AxQmiw+pfoM7Q1AEO+HquATSBD0J+2u/4MjGQS1
 99eu4dSpQoeLCCeP98e1I+WHPkju+QzeMb89uKFyhTnWn703big/ysGMx0MrGr3pD2mz
 vBEYi0vDeOBRzGdGwTwl7jmTFpYVbPNI63Kx/RB6mHSEAO/hqIX1SH6AHq6yZR64rqXk
 mKouXKCKZ4m3kPJLN3EWzzIBsPZkjeNvu/rbDlUEh4oPODPm0VkPtegFrU1w+t0YoJwP
 vZ2lv6XuKfudrpJ9spIUaJD4KecIOdHnje27+JmiRooYF+yn+q7QqKUOXhvCoEPw0WZH
 9Fwg==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Tue, 4 Oct 2022 13:52:46 +0100
Message-ID: <CAD2FfiGoHJkDYCp6U2iY7CsL7SH0RuPvmDA791ebq_PUve6zDQ@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Subject: [Lvfs-announce] Putting warnings into the update description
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

I've just deployed a new LVFS version that enforces something that has
been inferred for some time. You now cannot put text like:

* Do NOT turn off your computer or remove the AC adapter while update
is in progress
* Do not turn off your computer or remove the power adaptor while the
update is in progress
* Do not restart your computer while the update is in progress.

..into the update description OR the post-install update dialog. This
warning is now added automatically and specified per-protocol, which
allows us to:

 * Fix the 17 (!) different versions of this string in the 678 update
descriptions that use a variant of it
 * Move the release-notes warning text to a post-update pre-reboot
warning *modal dialog* for firmware that depends on a new enough fwupd
version
 * Append a standardized and reviewed string to the release notes for
firmware that does not depend on a fwupd version >= 1.4.5
 * Translate the warning text automatically in the front-end for
future fwupdmgr and gnome-software/gnome-firmware versions -- which
means that users who don't speak English are provided the warning in a
language that they understand.

I've also added a fsck action which is running now which removes all
17 variants of the existing message strings from all firmware as we're
going to use the per-protocol standardized one in all cases.

No action is required; everything should continue to work as before,
but I figured I should let everyone know. As a reminder other strings
which are not appropriate for the update release details are:

* Telling the user scary things that are not quite true: e.g. "Your
computer may not properly function until you shut down or reboot PC."
* Including what other products also contain this hardware e.g.
"Supported Product Scope : Foo, Bar, Baz"
* Including sections, with no content, e.g. "This update fixes the
following important problems: Nothing"
* Including confusing information that isn't needed before the update
is deployed, e.g. "The computer shall be restarted after updating
firmware completely."

We're now distributing more than 5 MILLION UPDATES A MONTH on the
LVFS, and the #1 feedback from end users is that the update
descriptions are either incomplete, difficult to understand or just
completely missing. If we're showing text to millions of users then we
HAVE to work harder on the information we're providing them. I don't
think it's appropriate to name and shame vendors that use update
descriptions like "Addresses Misc Issues" but users really are
noticing which vendors care and which don't. I'm happy to keep working
on abstracting out functionality like client-side translated warnings,
but I do need some help from the OEMs/ODMs and IBVs to provide high
quality release notes.

If anyone has any questions or concerns please let me know.

Richard.
