Received: from mail-10624.protonmail.ch (mail-10624.protonmail.ch [79.135.106.24])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 426AC1A7253
	for <lvfs-announce@lists.linux.dev>; Tue,  1 Apr 2025 19:09:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=79.135.106.24
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1743534603; cv=none; b=Et8iDDY6r51rgBg1pkL+WCS0frBiUFvUrCNZpmGgoDCdNf1sOQ4ukyHKORNCs5+HWQmH0J9p1bZl8D8Cf/UIjiBmKfedOwIhu+7MmIJ0SrcxuDeOI0JSmP1Njeto6SM/0AMtSPg/vnchjaMD2BCO7HUMlLHrC2MSxuhhnp/L/D4=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1743534603; c=relaxed/simple;
	bh=bnwIchzISrdELFKQ49X9RlwciIyKn2n566mNzvNqyiA=;
	h=Date:To:From:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=jClq7iCYKfGryTC4xjH+Tm2c+8397EnBDgygOqc9NR5B9qgpgNhAhWlPl+xP6FapH+V74f+fyZcP/ll6RnrhH3m5bYM2bmWFNFvv1cwXXRsES/FnLjW4HHLklAL62FnTDSqbKUA0Onn6lZLL//UsrRrBJ7nTDG+forkIG/vqMZg=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hughsie.com; spf=pass smtp.mailfrom=hughsie.com; dkim=pass (2048-bit key) header.d=hughsie.com header.i=@hughsie.com header.b=pXoJWF6M; arc=none smtp.client-ip=79.135.106.24
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hughsie.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hughsie.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hughsie.com header.i=@hughsie.com header.b="pXoJWF6M"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hughsie.com;
	s=protonmail2; t=1743534597; x=1743793797;
	bh=bnwIchzISrdELFKQ49X9RlwciIyKn2n566mNzvNqyiA=;
	h=Date:To:From:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector:List-Unsubscribe:List-Unsubscribe-Post;
	b=pXoJWF6MRxrI2EtzJAdJso+jX5/BgTYil3HFDzXsUJcwz+sGQoVQO/gOZE7cxzkCd
	 42qMs/7cmTnsXdv7kOqkaLopv5gzhrfT5LBIl5wOFfO74kGmDHbWyd8C/Pi2gq70K7
	 hSEWEtxdlWA2G2fXxdmR1ZSSR1qGyo5YRTBBHCd4OsV3OhLuaUnvHJt6Sc4EtXwysg
	 EG2QoR0cQ3nFLAaBal/KNbk/MDzW4gFCwfUu/K/eavfpLRkWi3CQX8JZa7tprenRVB
	 usaXrR6TZEdpzM9uGrNcQNF4WjYmwrCUyttU4vqWXflNB2U/hKX7m+Em73O+3k7EQU
	 nhgzjBAznq52Q==
Date: Tue, 01 Apr 2025 19:09:51 +0000
To: "lvfs-announce@lists.linux.dev" <lvfs-announce@lists.linux.dev>
From: Richard Hughes <richard@hughsie.com>
Subject: Re: LVFS is down, ETA unknown
Message-ID: <DulMDhKd0ITJVjSZdHi2d23NR-uIL01hXQx1rgRh5C4Weml3O92-qtXIpGWZPogwGPN6LTb05WT2bDNrFUF_xrD9itklkDMPkXRh8hj5Gnk=@hughsie.com>
In-Reply-To: <rTQB_UTKBY6R6anm1VZ0KWEtdPrAhz3kjjC4yw1clcltYaUls5mwhf7cCiymzHYbDokgNa0aSlphXftAjDOAkhd16ErDdHN_e1GsI9iP7t8=@hughsie.com>
References: <wLhhuBeNdNZlQSAmhBmEuWf4spVWNtNPeZH2IICBzHoVk8cGrrZvg1GuszvXxsMB8sWw-XFNDsO0esbXo6T-R9v-iWIKWIBUtFSvLd7x1dA=@hughsie.com> <rTQB_UTKBY6R6anm1VZ0KWEtdPrAhz3kjjC4yw1clcltYaUls5mwhf7cCiymzHYbDokgNa0aSlphXftAjDOAkhd16ErDdHN_e1GsI9iP7t8=@hughsie.com>
Feedback-ID: 110239754:user:proton
X-Pm-Message-ID: b9943698a214d7e15b5e6c58cf421feb0de0bad9
Precedence: bulk
X-Mailing-List: lvfs-announce@lists.linux.dev
List-Id: <lvfs-announce.lists.linux.dev>
List-Subscribe: <mailto:lvfs-announce+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:lvfs-announce+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Tuesday, 1 April 2025 at 13:29, Richard Hughes <richard@hughsie.com> wro=
te:
> today the LVFS will be unavailable again for 35 minutes at 1800 UTC for a=
 server upgrade

All complete, no problems encountered. Thank you all for your patience.

Richard.
