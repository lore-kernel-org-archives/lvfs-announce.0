Received: from mail-4317.protonmail.ch (mail-4317.protonmail.ch [185.70.43.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 920E22777F3
	for <lvfs-announce@lists.linux.dev>; Fri,  8 Aug 2025 13:29:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=185.70.43.17
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1754659799; cv=none; b=dniUe0SQv1ROfqBrhk1Z61DT0gwPQIan9rq9zrbz61u8EbAqyAwXAVM9PktDUgzWOsJD2jowBXp38aVA78Cjwo0BeO87PIwuTnwD2kaVaLcQJoRygVWrUody6jYL7JS6Tk4OuO8AyJrssn/VzzLsAQGSO6iA26owqfjUs+mqb+c=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1754659799; c=relaxed/simple;
	bh=HIHm+Hkf34gNRjbAQxxQhENj43zGrILqO6h/qdF/k8E=;
	h=Date:To:From:Subject:Message-ID:MIME-Version:Content-Type; b=kfOPJqY/JBH9afQaY2rYO7ue4lq/kwN2g+uaANCRo7QuKVhQx7P/JRP+hqsUJdMd9lNsEQUmV2BOd/SlCIW9UCX93as0VUMvoSp8wST0zn1v0jDMTytQ3VmbIBakJaU2ygKkoIvfro3uiTROoaUW2P5SWPf10dYyW1tAMUcmitU=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hughsie.com; spf=pass smtp.mailfrom=hughsie.com; dkim=pass (2048-bit key) header.d=hughsie.com header.i=@hughsie.com header.b=C2ME6sPc; arc=none smtp.client-ip=185.70.43.17
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hughsie.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hughsie.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hughsie.com header.i=@hughsie.com header.b="C2ME6sPc"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hughsie.com;
	s=protonmail3; t=1754659792; x=1754918992;
	bh=HIHm+Hkf34gNRjbAQxxQhENj43zGrILqO6h/qdF/k8E=;
	h=Date:To:From:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=C2ME6sPc9OhlWxXTu+XqZ+rtw4HkaKU5UDNrUpTe3Y3nL277kmogJtQ1guov9a+Oh
	 +Q34MpEkIM/EZXRAm3YQOlHDMsHOw06QVBJlxmPa5SVXn9MCVgRG/TMrZohXucVO/W
	 oQ6ZCJCUD7O5aLkyfUlVoNY7vZv5zAc/ipC/o8jp10kyRcaskqv4/OpOW3CiTJSsWq
	 rnaLRW7W2ajLFFLKTkTtMZsMnyXZu/ILJw3Xb6/gTQQnWDoiBGXR4WBx8pcGTAQfPx
	 8EfDFCHr1skFJQ22qW+zz3xdnMY35Qjjdlf/ePaVyBmf7uxBWTAOczflawgK2Kngts
	 0p6y21L7EK+QA==
Date: Fri, 08 Aug 2025 13:29:48 +0000
To: "lvfs-announce@lists.linux.dev" <lvfs-announce@lists.linux.dev>
From: Richard Hughes <richard@hughsie.com>
Subject: LVFS Sustainability Plan
Message-ID: <3Ef-IoNQUO39KpeTYXOg2GgdiAsUltIqFW-QvsGjfqSuKoUiIKjt62MdeHyPMOl-QmtdThPsa26tHgIhPqvfkc2Wuh-OylKiEqW3VPvnD-k=@hughsie.com>
Feedback-ID: 110239754:user:proton
X-Pm-Message-ID: 4f9cf7a09733c039f6afbefe58818c761c7705b3
Precedence: bulk
X-Mailing-List: lvfs-announce@lists.linux.dev
List-Id: <lvfs-announce.lists.linux.dev>
List-Subscribe: <mailto:lvfs-announce+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:lvfs-announce+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

TL;DR: I'm asking the biggest users of the LVFS to sponsor the project.

The Linux Foundation is kindly paying for all the hosting costs of the LVFS=
, and Red Hat pays for all my time -- but as LVFS grows and grows that's go=
ing to be less and less sustainable longer term. We=E2=80=99re trying to fi=
nd funding to hire additional resources as a "me replacement" so that there=
 is backup and additional attention to LVFS (and so that I can go on holida=
y for two weeks without needing to take a laptop with me).

This year there will be a fair-use quota introduced, with different sponsor=
ship levels having a different quota allowance. Nothing currently happens i=
f the quota is exceeded, although there will be additional warnings asking =
the vendor to contribute. The "associate" (free) quota is also generous, wi=
th 50,000 monthly downloads and 50 monthly uploads. This means that almost =
all the 140 vendors on the LVFS should expect no UI changes.

Vendors providing millions of firmware files to end users (and deriving tre=
mendous value from the LVFS=E2=80=A6) should really either be providing a d=
eveloper to help write shared code and review patches (like AMD does) or al=
locate some funding so that we can pay for resources to take action for the=
m. So far no OEMs provide any financial help for the infrastructure itself,=
 although two have recently offered =E2=80=94 and we=E2=80=99re now in a po=
sition to "say yes" to the offers of help.

I've written a "LVFS Project Sustainability Plan" that explains the problem=
 and how OEMs should work with the Linux Foundation to help fund the LVFS: =
https://docs.google.com/presentation/d/1l_Rmkn2-UwOkS0XK5d6u9pi29TZpmG-upa4=
Lu5HuEy4/edit?usp=3Dsharing =E2=80=93 I=E2=80=99ve also included a version =
of this email on my blog with some additional screenshots of the new UI: ht=
tps://blogs.gnome.org/hughsie/2025/08/08/lvfs-sustainability-plan/ if you w=
ant to know what to expect.

I'm aware funding open source software is a delicate matter and I certainly=
 do not want to cause anyone worry. I'm happy to answer any questions or co=
ncerns off-list. We need the LVFS to have strong foundations; it needs to g=
row, adapt, and be resilient =E2=80=93 and it needs your support. Please sp=
eak with Mike Woster <mwoster@linuxfoundation.org> for contract paperwork o=
r feel free to email me offlist for more details.

Thanks!

Richard

Draft timeline below:

APR 2025: We started showing the historical percentage =E2=80=9Cfair use=
=E2=80=9D download utilization graph in vendor pages. As time goes on this =
will also be recorded into per-protocol sections too.
JUL 2025: We started showing the historical percentage =E2=80=9Cfair use=
=E2=80=9D upload utilization, also broken into per-protocol sections.
JUL 2025: We started restricting logos on the main index page to vendors jo=
ining as startup or above level
AUG 2025: Create a blogpost and send this email
AUG 2025: Allow vendors to join as startup or premier sponsors shown on the=
 main page and show the badge on the vendor list
DEC 2025: Start showing over-quota warnings on the per-firmware pages
DEC 2025: Turn off detailed per-firmware analytics to vendors below startup=
 sponsor level
APR 2026: Turn off access to custom LVFS API for vendors below Startup Spon=
sorship level, for instance /lvfs/component/{}/modify/json
APR 2026: Limit the number of authenticated automated robot uploads for les=
s than Startup Sponsorship levels.

