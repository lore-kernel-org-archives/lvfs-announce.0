Return-Path: <hughsient@gmail.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to
	:content-transfer-encoding;
	bh=pkRneejzizUy5gvt4R8JAvx6JobhvTfY9Lk/k612xdE=;
	b=cU9lZk2ZNW72yrwsBzhQ9gov2ouvh1ytAHoo1H18zPliG6HcpWDbReYVKDJrlQmilN
	CRk1oD7a1pEg4nKPLzcuz6ZrPy74zUCHnPryKQYhedISORlYm+GdwyBuSaVS+85MP42t
	G0P6GXi4ylDpKZr0YtLapPJ+WdyQfrvJ/73VQee2wbVuj7m04qk/jealAASayuiizcQV
	RK6bfHxbUAAEv1GypIEh1UfpS1SEKsbjqv3FTNzbOv0oC8o20RmaAC8+M61JFzcAlxDi
	ichE9LNgLjTctN/f4488w94N5cBNc0p3CcjkhO+rtczTDHUIVVB14CT8qPtHzNj5plYn
	UQ9A==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Tue, 1 Oct 2019 19:08:51 +0100
Message-ID: <CAD2FfiG=EdAbH0eLDTms14kBCsgQ57QjaY7qW2oHGqDG6QaKuQ@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Subject: [Lvfs-announce] Adding countries to the export control list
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

Today one large OEM informed me that we should block firmware updates
uploaded by them from distribution to Cuba, Iran, North Korea, Sudan
and Syria due to export control restrictions.

Although there is a specific export exception for =E2=80=9Csoftware updates=
=E2=80=9D
in EAR, I do think it should be up to the legal team of the OEM to
make this decision themselves. This can currently be controlled on the
LVFS either per-vendor or even per-firmware where required.
Per-firmware is useful where a specific firmware is explicitly covered
under export control, for instance updating a model only designed for
the US military.

I=E2=80=99m asking you to ask your legal teams for export control advice if
you have not done so already. If action is required, any vendor
manager can edit the per-vendor export control list, or they can ask
me to add the correct countries for them. The country list is
specified according to ISO3166, which would be =E2=80=9CCU,IR,KP,SD,SY=E2=
=80=9D for
the above example. If anyone has any questions please email me off
list.

Thanks,

Richard.
