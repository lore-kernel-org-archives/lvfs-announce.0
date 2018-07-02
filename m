Return-Path: <hughsient@gmail.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=Z4NGCyLUIuoml7AftzMJdDoVwqYBTU0rmuAiB63OAVs=;
	b=PYlryc3mOR8hCwkNI/0W6ZsoAPPr3YP9EZWH89hEB3TYhVctQJ4UvesSLBpeukHRHM
	ubVyvYF8Zk/cRnb+Tw4ENDvQFHvjnOWPFsfBsvB8ovDa3PZ5D5xMvhBMSJhYD76gVttR
	BqmY2wM05P7imQIdkFKBJrrzqwqpMppcRfkw7yUNR4mFcC4aNSKuyWhEFt6btjD53n4h
	mMU/4u2GQk5nDOiWTC/BPjoEZfcW7ct9DZqYRZ1TFm3Lb0yPX+msY0TmuJajApCnw3pE
	X1E9Z24pVLPEr7Z3GV+c0zY3eERvU0gFJNFkcyW1c4gIGIQiNjntdh6NGYm3d4BYtOeT
	KAjA==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Mon, 2 Jul 2018 18:21:59 +0100
Message-ID: <CAD2FfiH6GQMP+S2MUpwV5N7jX76fVFDwmYeVh6xROzENK_3mEw@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Subject: [Lvfs-announce] Adding ODM accounts for OEMs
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

We've just deployed another feature to the LVFS that might be useful
to some of you. First, some nomenclature:

OEM = Original Equipment Manufacturer, the user-known company name on
the outside of the device, e.g. Sony, Panasonic, etc
ODM = Original Device Manufacturer, typically making parts for one or
more OEM, e.g. Foxconn, Compal

There are some OEMs where the ODM is the entity responsible for
uploading the firmware to the LVFS. The per-device QA is typically
done by the OEM, rather than the ODM, although it can be both. Before
today we didn't have a good story about how to handle this other than
having a "fake" oem_odm@oem.com useraccounts that were shared by all
users at the ODM. The fake account isn't of good design from a
security or privacy point of view and so we needed something better.

The LVFS administrator can now mark other vendors as "affiliates" of
other vendors. This gives the ODM permission to upload firmware that
is "owned" by the OEM on the LVFS, and that appears in the OEM embargo
metadata. The OEM QA team is also able to edit the update description,
move the firmware to testing and stable (or delete it entirely) as
required. The ODM vendor account also doesn't have to appear in the
search results or the vendor table, making it hidden to all users
except OEMs.

This also means if an ODM builds firmware for two different OEMs, they
also have to specify which vendor should "own" the firmware at upload
time. This is achieved with a simple selection widget on the upload
page, but will only be shown if affiliations have been set up. The ODM
is able to manage their user accounts directly, either using local
accounts with passwords, or ODM-specific OAuth which is the preferred
choice as it means there is only one place to manage credentials.

If anyone needs more information, would like me to set up additional
ODM accounts for them, or has any concerns, please email me off list.
Thanks!

Richard
