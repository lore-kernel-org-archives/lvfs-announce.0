Return-Path: <hughsient@gmail.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=MzNf1es0FcgN/Ojb6r0qZ7Zcdcwo8abMPerqk10Pd3g=;
	b=lL9hTwAF6ICtoUeRI7DmdIAXHDyBTkD0kzWStjfbn672vNzh5/4QnPJ7X3mhbI+t5h
	YXkecTfPTBM2y9J7xMGMsNmV5SJojByYMSmKgpjb0XLOyxeIylCAaWGAy2ZQKKp4AK0v
	DAMn1t/0jFi6J9AOf0VxSnI4oyHQ4HYYEBzRt8dTqX/NLla4IwDnKJQ63cYRm5a6z/uc
	DZ8TL4Jf7Ft/FMZwpJ8VsbwbgKkgxlQNy562tTGtUIMSqhdgGgmvruAe+N+ygc8O8Wji
	RxErRxniYvLkmmBntYBpXL86t8p3gdVrgwd4v78UJXIKqZB6NOS1E9Gbmqer/rilNSaC
	3+5Q==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Tue, 18 Dec 2018 12:59:51 +0000
Message-ID: <CAD2FfiGib5Y8c_q2sDetbUi4FF8yqjG7X_LgNwi=oJjnQV=uWg@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Subject: [Lvfs-announce] Setting the firmware protocol in the metainfo file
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

I've just updated the LVFS with some new functionality that allows it
to store the update protocol for a specific firmware. This will be
used in the future for both security UI and also for some upload-time
checks so it's important to include as metadata for new uploads. The
update format can either be set in the metainfo.xml file, or can be
set on the LVFS web console. I appreciate that it's nearly Christmas,
and so any firmware that is uploaded without the update protocol isn't
yet prevented from moving to stable. In early 2019, it will be a hard
requirement and listed as a "problem" in the firmware details view.

To include this, just add the following line to new metainfo files:

<custom>
  <value key="LVFS::UpdateProtocol">org.uefi.capsule</value>
</custom>

The list of available protocols can be found here:
https://fwupd.org/lvfs/docs/metainfo/protocol

If anyone has any problems or questions please let me know.

Richard
