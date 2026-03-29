Received: from mail-10625.protonmail.ch (mail-10625.protonmail.ch [79.135.106.25])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3F261D9A66
	for <lvfs-announce@lists.linux.dev>; Sun, 29 Mar 2026 16:18:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=79.135.106.25
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1774801095; cv=none; b=sgVJn7U16DFFQrMVcSrGZfflyUKuvAD1s59naJuumnYUGdY5GGYCg1V9V0/XBwHqNr3pZNYgD3Ij0O7Bl19UiVKALDkoKyw7exiVzL9B7gFYQMyTPWNzOO+VG97ZqjwYO8YMuwrpnI6JVTb1N4j52+Vh1dcrFS2nNpsLjtB0W6s=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1774801095; c=relaxed/simple;
	bh=J3rR83xqggMsMfqyCRV8JrihRCi/5bvmmaMZuIOxgAU=;
	h=Date:To:From:Subject:Message-ID:MIME-Version:Content-Type; b=cmdhFMFaDe1ZB20CYeXZjdVRqKXbNjedALmpWEFI5BENcXYjjefzoD04eFxpj1ZcVbU6TuMMjaXak4f4q+JDkylaIZ4MzNFHBm3eYTT+hROqpedQ7nWlYHiZLD3ROF2WXabfV5jby8h+qV3xVevgvgnF3IcAfAr0PrOdceMsCWE=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hughsie.com; spf=pass smtp.mailfrom=hughsie.com; dkim=pass (2048-bit key) header.d=hughsie.com header.i=@hughsie.com header.b=kgx+QZ7U; arc=none smtp.client-ip=79.135.106.25
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hughsie.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hughsie.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hughsie.com header.i=@hughsie.com header.b="kgx+QZ7U"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hughsie.com;
	s=protonmail; t=1774801082; x=1775060282;
	bh=J3rR83xqggMsMfqyCRV8JrihRCi/5bvmmaMZuIOxgAU=;
	h=Date:To:From:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=kgx+QZ7UnPJVp62NF7D5LT9kkmaNDJWgfgXjFP1COGtFVyQENaRlqHtEGyCcsiOXf
	 dRrs15e2jg+k7NN+vPsaVlC1cqeSEOO/jxI26PLdCJb571IF1131E2VGCyGleLs+3m
	 /zSxJGIVGr4r69dAOHakr8WDBo4UnEyJRlDTYFVSc85pmjsYlTeoJbtlLvQ3/MPyLZ
	 xJbKSV3gJOvqs/DOpDOStjH/UvfjM51KGAV5wqpnku2r1IDUfV0UdUP8gQnHg5kvdr
	 6zacatUs1e5Aw3lfjdhlkZssnRbS/FjAr4VfNpiBDGcWCn7yiZxSZDMekr4ATsWaVT
	 0nmgIbRY5BaJg==
Date: Sun, 29 Mar 2026 16:17:56 +0000
To: "lvfs-announce@lists.linux.dev" <lvfs-announce@lists.linux.dev>
From: Richard Hughes <richard@hughsie.com>
Subject: Reminder: April 1st is the vendor over-quota deadline
Message-ID: <Tpm8sTjP_Kb3v8m0loqLgOFuLnDkd879EGacxaOja1zuhsfng7ZPFhwuhQewYKySKEIR346NhmA2A7coK_BCchCs91ir9akflKMJkAOK3eg=@hughsie.com>
Feedback-ID: 110239754:user:proton
X-Pm-Message-ID: d4f3440031f17848527cdac9d50ce3fe2a9565b7
Precedence: bulk
X-Mailing-List: lvfs-announce@lists.linux.dev
List-Id: <lvfs-announce.lists.linux.dev>
List-Subscribe: <mailto:lvfs-announce+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:lvfs-announce+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi all,

On April 1st we're going to start showing over-quota warnings on the per-fi=
rmware pages and also turn off detailed per-firmware analytics for vendors =
below startup sponsor level. As a reminder the original deadline has been p=
ushed back considerably and is now documented in https://blogs.gnome.org/hu=
ghsie/2025/08/08/lvfs-sustainability-plan/

There are only a handful of vendors affected, and they're already aware -- =
but it's probably a good idea to remind everyone regardless.

Any vendor manager can see the current quota usage in the vendor tab on the=
 LVFS. Here's a link to the original slide deck if that help anyone: https:=
//docs.google.com/presentation/d/1l_Rmkn2-UwOkS0XK5d6u9pi29TZpmG-upa4Lu5HuE=
y4/edit?usp=3Dsharing

Questions off-list please. Thanks!

Richard.





