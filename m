Return-Path: <hughsient@gmail.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:from:date:message-id:subject:to;
 bh=EbTpxrvYP7kEgnTOKn1pbH+6hzv2fybmUW98z9o7Spg=;
 b=c6HzwYR1hiFShU4E7lyjqamJLD/ff+MmVUKXJhPIEMhNUMRFO4iCrlQSyazdDXqQOY
 rlIAgprhc/MqP4KWB5CduGV+9qwq7hnm1R/MZgUsSUPJ/NSilRGF5LPhdBTykAs2BBaK
 f6agr8WrgbALj6WP6Q/pjdqzt3B9JpfD0aXdpKc38k9JSiT440d7Lq0YE3TkXKlT/aMV
 uSObk6AD1xtNaIKLWXvzTLyr5WmRTL/mSYAlke0+hzKHQYgWLV8bFSiwBS0Sr75sPBy5
 gQfbU7+d2d1pkgu5/zTm9jBe/F0EuWZ4rrMgkt5xKQhOMAwfHuKsyX7psfPQI7DKCYGE
 SdfQ==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Fri, 30 Oct 2020 16:43:44 +0000
Message-ID: <CAD2FfiEuVp-yZNngA0AOq12A_5FOfGAnJB2a1DS-g32qTaP_Kw@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Subject: [Lvfs-announce] Managing many devices on the LVFS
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

One of the common complaints from users is the fact that updates are
available on the vendor website before they're pushed on the LVFS.
Sometimes this is just because the vendor has pushed the same update
out to a dozen or more devices successfully, but forgotten to push
just one model out of embargo or testing!

To help, I've created https://fwupd.org/lvfs/devices/status which
shows the version number of all updates on the LVFS uploaded by your
vendor group. It's most useful if you have "qa" ACL for your vendor
group, i.e. the "Read only access to all firmware uploaded to your
group" option on your vendor manager user page. Without the qa ACL you
will only be able to see the firmware you uploaded yourself.

On the new page you can filter by category, e.g. only showing firmware
with the embedded controller category. Feedback and suggestions
welcome off list. Please remember the LVFS is designed to be easy to
use and if there's something that's causing you unnecessary work
please let me know as other vendors are probably having exactly the
same problem.

In related news, the LVFS will soon be moving from the little VM in
AMS to a proper scalable architecture managed by the Linux Foundation.
This hopefully means we can provide more of a 24/7 "uptime SLA" as I
won't be responsible for actual sysadmin responsibilities (which is a
good thing). When the migration is fully tested and we have a date
planned I'll email again. On changeover day the downloads for users
will continue like normal, but the ODM/OEM logins will be unavailable
for several hours.

Richard.
