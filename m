Received: from mail-40136.proton.ch (mail-40136.proton.ch [185.70.40.136])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B39853B1B5
	for <lvfs-announce@lists.linux.dev>; Thu, 19 Sep 2024 16:43:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=185.70.40.136
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1726764241; cv=none; b=XRmL1Q895RvSYscp5THts8QIdQHUx8IkXeTIey0UVlWb0z2z1dgMAr4sJ1Gd5hE7AgF0oz/tH0YfG992xKBfRrRTzP6uO2u7/uh/sXCrGf53pNfp+aSkyJRFqnZFQu3e1I2SFbzPiJXTqbgXXF3SqnUax4/7vzVQoPJjwJLSfUY=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1726764241; c=relaxed/simple;
	bh=P7kbRauWB2MSH6hSwwAPSfCh+RYDVYyJPJ5GZbmNTQM=;
	h=Date:To:From:Subject:Message-ID:MIME-Version:Content-Type; b=OQlkPYBmktKlGxKaF+FUFkXwSiys6gM3oGhKJIm6v9k5y5hPeyZUfrqh79Un0UntKkco8PAGvFuvAMnWIxr88aqdT1TfreidfWp+5unRW0VNBEiBV+giSm0P/bVMthwOCR76Hgj66SWVZmi/6RomN3uTIV9ERYdXHE3C0XsPgmw=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hughsie.com; spf=pass smtp.mailfrom=hughsie.com; dkim=pass (2048-bit key) header.d=hughsie.com header.i=@hughsie.com header.b=v1udihFW; arc=none smtp.client-ip=185.70.40.136
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hughsie.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hughsie.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hughsie.com header.i=@hughsie.com header.b="v1udihFW"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hughsie.com;
	s=protonmail; t=1726764229; x=1727023429;
	bh=P7kbRauWB2MSH6hSwwAPSfCh+RYDVYyJPJ5GZbmNTQM=;
	h=Date:To:From:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=v1udihFWpn33Pgcz2ge8/wPTC9nfyMUhTQ9Vm/h+U6Lw+PV2NBlftRIoFMrc6ExNq
	 mYhDrs0OCatKDMRxqIsAZy6n7GH946MO+STmgJhvognh9lBfYewK0qNoJxKGiP5nHw
	 zz6zqZlOKOEU3V6ss3jon7kmPiS+5ZC695BkfUos5rXWjGROYmTd32xUsUuy0YfecP
	 vwL4EyTnXx9LL6fcg0tyGrzrMpkiXmN1rXmKkk3OwjIogAbGH+xizF0fcaD5vXXks3
	 MW5a9/W51cGM9+Ubtfhes4pLbW8yjpJ+ZZt1yEvv7IYuv7TkwT6yFUa+tREG2C80Zu
	 119tzWKFxh82A==
Date: Thu, 19 Sep 2024 16:43:45 +0000
To: "lvfs-announce@lists.linux.dev" <lvfs-announce@lists.linux.dev>
From: Richard Hughes <richard@hughsie.com>
Subject: Binary Risk Hunt from Binarly
Message-ID: <L_ph1Uin3vjXSguo5Z8MpGt1-XmfoL6leF5gZNnt-39abMUpdSaP-oV0e1xi_n_mj4oQj3ekq2ZCPAVMYpLQvPdk6_Tbz_KJa_dC4-FlZgA=@hughsie.com>
Feedback-ID: 110239754:user:proton
X-Pm-Message-ID: 5052c476c3e68057836307a4f91b468561e8d4dc
Precedence: bulk
X-Mailing-List: lvfs-announce@lists.linux.dev
List-Id: <lvfs-announce.lists.linux.dev>
List-Subscribe: <mailto:lvfs-announce+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:lvfs-announce+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi all,

As some of you might have noticed, I've added a new binarly_cloud plugin to=
 the LVFS which scans UEFI firmware for critical security problems. This wi=
ll soon replace the FwHunt functionality which did the same thing. The new =
Binary Risk Hunt scanning is done on the Binarly servers rather than locall=
y on the LVFS infrastructure, and so each vendor that wants to use it needs=
 to *opt-in*. The new Binary Risk Hunt service offers a next-generation lev=
el of scanning, and allows us to find security issues that were simply not =
detected by FwHunt.

If you found the FwHunt tests useful, please tell your LVFS vendor manager =
to login, then click "Home", "Vendor" in the left menubar and then "Relatio=
nships" in the tab navigation. Then you can read the Terms and Conditions a=
nd click the "Add Feature" button to enable the tests. The firmware image i=
s kept confidential as per the terms of service, and the service is complet=
ely free like FwHunt was before =E2=80=93 there are no hidden charges to wo=
rry about.

I've worked with Binarly (who also built the FwHunt scanner too) for some t=
ime, and I've checked the terms and conditions are suitable for how vendors=
 use the LVFS. I think the tests being done on the firmware are very useful=
 and important for the ecosystem -- even if the uploader isn't always the c=
orrect person to actually fix the firmware.

A few vendors already have an existing relationship with Binarly, and they'=
ve already been receiving Binary Risk Hunt reports for the last few days. T=
he Binary Risk Hunt service is completely free, but if you do want to talk =
to them about a paid "on-prem" solution (with other analysis and unknown/un=
disclosed vulnerability detection) or if you want to talk to them more gene=
rally about firmware and software security, there's a link for that too: ht=
tps://www.binarly.io/book-a-demo

If anyone has any questions please ask me off-list. The local FwHunt scanni=
ng is officially deprecated now, and will be removed in a few weeks time.

Richard

