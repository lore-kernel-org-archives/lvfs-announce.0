Return-Path: <hughsient@gmail.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=RzkhHIgSqw8AVTIfQq6xAeS3jjRHVLwLPXAPkljm9+c=;
	b=IHtVJyU9fDuRh+ecrJT5TV5ZYOdPV/n6Jr0ZnPKjk9Y6UftaJFjXTrBr57Gl1/fULC
	uQXzVyBVDfQLSldU/slPRanTMvNJz2re0e+2Sp+psAwVhwYzatiK8CxHude3/xAaFSf1
	e6bHjT2q561AXIw7rH6T4dkAdO+xy1lGyhZ1YpFXuK2i0nhEoxo5wiJE+BfYDujtnKrF
	f97btXssGVJJni2dRLO8pqqv3wLs/k06jCas2LcAnIilob3yzTqTJf1RQpjnmYG4cyq8
	qZ18N3nQtcvzNk4vEBiyk47ijthWt9a2rXNOWDCDK0RrSvG2rbtEYsciINhFB8Kw0hEi
	Zn9g==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Mon, 12 Nov 2018 16:51:10 +0000
Message-ID: <CAD2FfiFMvhoipcTwUKFJFQnrf2DsMOy4-GoeO=o-40LTzk9Xxw@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Subject: [Lvfs-announce] Adding an optional install duration to LVFS firmware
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

Hi,

We've just added an *optional* feature to fwupd and the LVFS that some
OEMs might find useful: The firmware update process can now tell the
user how long in seconds the update is going to take.

This means that users can know that a dock update might take 5
minutes, and so they start the update process before they go to lunch.
A UEFI update will require multiple reboots and will take 45 minutes
to apply, and so the user will only apply the update at the end of the
day rather than losing access to the their computer for nearly an
hour.

If you want to use this feature there are currently three ways to
assign the duration to the update:

 * Changing the value on the LVFS admin console -- the component
update panel now has an extra input field to enter the duration in
seconds

 * Adding a new attribute to the <release> element, for instance:

    <release urgency="high" version="3.0.2" date="2017-02-09"
install_duration="120">

 * Adding a 'quirk' to fwupd, for instance:

[DeviceInstanceId=USB\VID_1234&PID_5678]
InstallDuration = 40

For updates requiring a reboot the install duration should include the
time to POST the system both before and after the update has run, but
it can be approximate. Only users running very new versions of fwupd
and gnome-software will be shown the install duration, and older
versions will be unchanged as the new property will just be ignored.
It's therefore safe to include in all versions of firmware without
adding a the dependency on a specific fwupd version.

Please continue to send me an email if you have any concerns or
questions about any aspect of the LVFS. Thanks.

Richard.
