Received: from mail-4323.protonmail.ch (mail-4323.protonmail.ch [185.70.43.23])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7954528AAE7
	for <lvfs-announce@lists.linux.dev>; Tue, 22 Jul 2025 09:23:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=185.70.43.23
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1753176227; cv=none; b=QNNs7p8xKtwfuYUGa3psc7r3ur8xa67MSl9JxohJS7PHQbEqSAQUHS+aJ3AhA+awHQSULXsa2YAy9zumVnL2l/4iQjBC7Qu/oRU2A7K1ZtlOnAbpp37FUmLnHNjIaPS3doJYe6Iga/R0v/XUPXIckcFwmY4K+X8YAMdfT2Xb+xQ=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1753176227; c=relaxed/simple;
	bh=XC2IVkQoMo+knj9zEkmtTHQCWNQJjsg/rYyUnaUYag8=;
	h=Date:To:From:Subject:Message-ID:MIME-Version:Content-Type; b=YBq1fYiOB6CzB2+28QyKGtqp1LRqNVyJX11xEu2v7RMExJ3oqhWQX5CsexFLLKuzxXeTHyfxzovaRe8CFAUjFs7sFDBXZTMyky3ximPZjGUZL2pcH4dDXz21/2LwNmExia3P0DTbzBC1Nlx92B9x/LOmIvWN+WqiXzPlbE/txLk=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hughsie.com; spf=pass smtp.mailfrom=hughsie.com; dkim=pass (2048-bit key) header.d=hughsie.com header.i=@hughsie.com header.b=es6LpHo5; arc=none smtp.client-ip=185.70.43.23
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hughsie.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hughsie.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hughsie.com header.i=@hughsie.com header.b="es6LpHo5"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hughsie.com;
	s=protonmail3; t=1753176215; x=1753435415;
	bh=XC2IVkQoMo+knj9zEkmtTHQCWNQJjsg/rYyUnaUYag8=;
	h=Date:To:From:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=es6LpHo5I7wUc9+ca57cpoPik0UBEsu5Xb/2LJmYG2h0+feVgazUYb7BBD/Qs148d
	 D07PPUDp0OXlXMbKHfSA4OerqVofn9M64/VawWQzPaOmJjbLjITmdMJkYG84RidSQD
	 RaVgqXbz7LmNqX5s1V/sZVHrwGhp+4rUIDU/wNd/knsT57aG6loZkMIx2+jyj6Mz5m
	 oMRmPxWxstIQ0knXeZt2/KS3ujL0ZtiSe2kV0JWWArXqHIrAneJ2u6/g8FiQBjmEAV
	 fqp6EUZzV+kaeIvvHjqOUhTJf4ju2LNd57oJC4H15tZKMo/GtNp8tiONk28K4MtdMi
	 MgJYn4zPn1Npw==
Date: Tue, 22 Jul 2025 09:23:28 +0000
To: "lvfs-announce@lists.linux.dev" <lvfs-announce@lists.linux.dev>
From: Richard Hughes <richard@hughsie.com>
Subject: Port to SQLAlchemy 2
Message-ID: <c2nhCEqlb64TpZYaWND7MObRikbxq9M3MkCAZtBMd4lEbUpWhFg4XINaY4Q6KdJbsuh7-z6RAJjDhuF2JMuD1dsSV3VquVcwVOyYNjdk_aI=@hughsie.com>
Feedback-ID: 110239754:user:proton
X-Pm-Message-ID: 62636d7a75cad97ad3301e96fe3484b2381b9b25
Precedence: bulk
X-Mailing-List: lvfs-announce@lists.linux.dev
List-Id: <lvfs-announce.lists.linux.dev>
List-Subscribe: <mailto:lvfs-announce+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:lvfs-announce+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi all,

I've just deployed a new LVFS website container that ports from SQLAlchemy =
version 1.4.54 to SQLAlchemy version 2.0.41. This was a significant amount =
of work, with 72 files changed, 1967 insertions and 1665 deletions. I've be=
en testing the new version in staging for a few days and it has been workin=
g well.

If I've done everything properly, you shouldn't notice any changes either i=
n behavior or user interface -- except in some cases it should be a bit qui=
cker to load firmware and component pages.

If you do spot something that looks wrong, or something that doesn't work l=
ike it used to please let me know off-list. Thanks.

Richard.

