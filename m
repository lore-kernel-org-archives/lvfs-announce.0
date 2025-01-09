Received: from mail-0201.mail-europe.com (mail-0201.mail-europe.com [51.77.79.158])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8054F20551B
	for <lvfs-announce@lists.linux.dev>; Thu,  9 Jan 2025 12:19:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=51.77.79.158
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1736425146; cv=none; b=TrOrdb/GJ+lkjvwz4mE+odUXg0zUjgwt+tiZt6xKc1Yf3Y0bxeXCYqPTvodFmRM75FBSDRZ7M+xybMFfbzh7e1jNMb2jA2dA3Fen88uC5Cj8744XM/aSESW2eeQPSy5IbyYr5QsCnhKWwCqQIAHGhtar2urU0zMwUMfk1QiFiZI=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1736425146; c=relaxed/simple;
	bh=JksWI7jhZ00VFUt9qfCAAOCckrDK+cNdzoM7SkW/tqA=;
	h=Date:To:From:Subject:Message-ID:MIME-Version:Content-Type; b=iRN5iRjFrP01pQjMoYUuLYFsSXFfoQu6TrOhLiPOOYo/ZXWnJhpbfDoOZu98dZkMLbSYWFzV+jspdkjHRqnrU6jXEcyZYBb5J8v9HgSBZjEYn4VIXA+Gi1mFTvE1ssZ472hhwnt5VZvFDs52/dy23uFLWkOwV0UqsZ3njB+gVNk=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hughsie.com; spf=pass smtp.mailfrom=hughsie.com; dkim=pass (2048-bit key) header.d=hughsie.com header.i=@hughsie.com header.b=kwbRZVim; arc=none smtp.client-ip=51.77.79.158
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hughsie.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hughsie.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hughsie.com header.i=@hughsie.com header.b="kwbRZVim"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hughsie.com;
	s=protonmail2; t=1736425126; x=1736684326;
	bh=JksWI7jhZ00VFUt9qfCAAOCckrDK+cNdzoM7SkW/tqA=;
	h=Date:To:From:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector:
	 List-Unsubscribe:List-Unsubscribe-Post;
	b=kwbRZVimxOpn05JkanrQZYvr1iB00e5vCtZKSXISOiwNKSfTPjjm0x+xjsAs8d/3t
	 PlHoAut+aUUiiqGZeOQpQb7nQR3pJFD8EVxl2EUJamYzKKOBfrufapt4Y7c5UAX+ie
	 KyRkttu0Rgmewvv9rufhLBEvUQhdogqTRSjJDYKrcE+fpgdjidqPxm5xs5t/wqiVSO
	 qyLXEAo9OrOHHWKvlfLIWO0SeswxmjvLFZEvQyvVvlTNcP1N6Mu+ZxFD1LOJ5gHCi3
	 mFOdf8sssxjtwjSHk95VnAsd+TfP7AypduOUeZ/levi+Ds4SSyq0LXGLBSIb4Zvxtv
	 txvoveeqjou1w==
Date: Thu, 09 Jan 2025 12:18:42 +0000
To: "lvfs-announce@lists.linux.dev" <lvfs-announce@lists.linux.dev>
From: Richard Hughes <richard@hughsie.com>
Subject: Authentication soon required to mirror the entire LVFS
Message-ID: <zDlhotSvKqnMDfkCKaE_u4-8uvWsgkuj18ifLBwrLN9vWWrIJjrYQ-QfhpY3xuwIXuZgzOVajW99ymoWmijTdngeFRVjM0BxhPZquUzbDfM=@hughsie.com>
Feedback-ID: 110239754:user:proton
X-Pm-Message-ID: d158ef5d33802417b399397830738c0b18eeafb0
Precedence: bulk
X-Mailing-List: lvfs-announce@lists.linux.dev
List-Id: <lvfs-announce.lists.linux.dev>
List-Subscribe: <mailto:lvfs-announce+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:lvfs-announce+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi all,

As you might know you can create a local copy of the entire LVFS archive (o=
ver 10,000 files, and over 100GB in size) to use locally. This allows big c=
ompanies, security vendors, government agencies and educational networks to=
 deploy firmware updates privately, often to machines without public intern=
et access. There will soon be a new LVFS requirement that might affect how =
you mirror the LVFS.

Over the last few years the number of mirror clones has grown, with some ve=
ndors downloading the *entire archive* again and again, sometimes even in t=
he same 24h duration. Tools such as Pulp and the standalone sync-pulp.py[1]=
 will only download changed or new files, and so downloading the entire arc=
hive each time is totally unnecessary, hugely wasteful, and somewhat expens=
ive to provide. It's also something that badly-configured bots scraping the=
 LVFS have started doing -- which is hugely frustrating even if I can block=
 the user agent string after the event.

Whilst I encourage large companies to mirror the LVFS whenever possible, we=
 shouldn't provide TBs of bandwidth and add thousands of log entries for no=
 good reason. I=E2=80=99m going to merge a feature next week that limits th=
e number of daily downloads per-IP to 1000. To put this in perspective, usu=
ally less than 10 files are added to the stable metadata each day so any ex=
isting mirror sync scripts should not need modification. To mirror the enti=
re archive from scratch (without any kind of download limit) you will need =
to provide authentication details with your LVFS username and a user profil=
e token as the password. If anybody needs a new user account set up please =
either file an issue[2], or email me directly =E2=80=93 it=E2=80=99s comple=
tely free of charge of course.

I=E2=80=99d also ask that anyone who is currently mirroring the LVFS doesn=
=E2=80=99t start doing the process at exactly midnight UTC =E2=80=93 there=
=E2=80=99s currently quite a spike in those first few minutes of the day an=
d although the LVFS spins up additional resources as required, it would be =
much better to leave them idle and spread the load over the day.

Thanks,

Richard.

[1] https://gitlab.com/fwupd/lvfs-website/-/raw/master/contrib/sync-pulp.py
[2] https://gitlab.com/fwupd/lvfs-website/-/issues
