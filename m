Received: from mail-4323.protonmail.ch (mail-4323.protonmail.ch [185.70.43.23])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BDCA20298C
	for <lvfs-announce@lists.linux.dev>; Thu,  5 Jun 2025 08:10:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=185.70.43.23
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1749111046; cv=none; b=lJsphPvVvs1BWv4p3XKkJxz6uY5UzAywuT5Ncg2pVA3+VA3ZuOs6PbjBFh9uBygfNEp3foMqD1cQ6Swx5JOkKBRJDJmUdj11+JAkWxod0VbyDBAHSauRUUojY/BgmSL6y6nbcv9+bhLpF8btP1cgmq5sjJC3J4Nc8u27a83UjKo=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1749111046; c=relaxed/simple;
	bh=mb7uhxV1AC5+7l0UkHqlQnQbaCcpWXR8+6WKTLfevdo=;
	h=Date:To:From:Subject:Message-ID:MIME-Version:Content-Type; b=B68ESwt85CuJI0BIEvX92Wa/zdP3O5f4kqb4VAwTOuED6q4loJS6S0IxbNJnBF+0cp0K7b9It560ZWAodnkZk8XdWSwDjaMMqNr1hK0RoCHxmk32AY/zr+wczlmw3BWlsc4Sg18t+omeTdynZNvyZOiBDBZ6DFuCrdjPISngjhg=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hughsie.com; spf=pass smtp.mailfrom=hughsie.com; dkim=pass (2048-bit key) header.d=hughsie.com header.i=@hughsie.com header.b=SoTwe+sE; arc=none smtp.client-ip=185.70.43.23
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hughsie.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hughsie.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hughsie.com header.i=@hughsie.com header.b="SoTwe+sE"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hughsie.com;
	s=protonmail3; t=1749111038; x=1749370238;
	bh=mb7uhxV1AC5+7l0UkHqlQnQbaCcpWXR8+6WKTLfevdo=;
	h=Date:To:From:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector:
	 List-Unsubscribe:List-Unsubscribe-Post;
	b=SoTwe+sEW9uLPcN3wXe/Rp4YybfRH5SPCXtEz9js9pfbBnqSUBlIV2uqu2pcDFLSQ
	 ebHXZarDYSiy8Q5fY2EAHE+qWd8mqHKq2uinHAf7D8z+brz6i3EglEJ9t+/4whLuXs
	 Y76p0r09o2bBe0L+COLbq+p6nrC2wkt3bqLYJcrC6Vz/0arBhrBP66+Rd63mu5a9Hz
	 UWzazTTlAYniadWK9Eu/YBP9bbdn6mN9ap7Nw5M50No1X4Si/2cs5twtNGfnNx4Num
	 V9liBUN464pR7iKQZo1+r+fRwxuIg2ouNHwyWgHuyaX5ATvQ6l9vVCpkxw0PnrSnjm
	 eWNg37EYq3tlw==
Date: Thu, 05 Jun 2025 08:10:36 +0000
To: "lvfs-announce@lists.linux.dev" <lvfs-announce@lists.linux.dev>
From: Richard Hughes <richard@hughsie.com>
Subject: Firmware demoted from qa.fwupd.org
Message-ID: <RfB3jtYvh0D9SyN3h7LjfaZymqsPzmMGfzq60IinEEn4arUhSzCqfWwEDhthnRXp64ocflU80pgw_IaT5mfJknmQCoSNYkFjv8jgJOiQwus=@hughsie.com>
Feedback-ID: 110239754:user:proton
X-Pm-Message-ID: 5d28d2bbebb8f110a7f57bf60c191430edbe0d24
Precedence: bulk
X-Mailing-List: lvfs-announce@lists.linux.dev
List-Id: <lvfs-announce.lists.linux.dev>
List-Subscribe: <mailto:lvfs-announce+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:lvfs-announce+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi all,

The LVFS staging "test" instance is used by us to verify things like databa=
se upgrades and schema changes and contains a 3-year old static snapshot of=
 data to give a representative "lots of firmware, lots of reports, lots of =
vendors, lots of clients" test case before we deploy onto the main producti=
on LVFS. It's deployed in the same way, using the same containers onto the =
same ECS machines with the same type of database -- so it's a great way for=
 us to test deploy things that might cause regressions.

Yesterday an AI crawler started downloading all the files from the staging =
instance of the LVFS (the one hosted at qa.fwupd.org) causing significant a=
mounts of bandwidth to be used. The easiest thing to do was to just auto-de=
mote all the test firmware from the public remotes -- which also made sense=
 on the logic that some vendors might not have been aware that the firmware=
 was also available there if they've since deleted/modified the old firmwar=
e on the production LVFS instance. What I failed to do was to disable the e=
mail notifications -- so some people who have had LVFS accounts for over 3 =
years probably got quite a few emails about firmware "being demoted from qa=
.fwupd.org". These emails can be ignored -- none of the firmware files on t=
he production LVFS were touched. The QA instance now only has a few test fi=
les visible which hopefully fixes the problem: https://qa.fwupd.org/lvfs/de=
vices/

No action required; apologies for causing any alarm!

Richard.
