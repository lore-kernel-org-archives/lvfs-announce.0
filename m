Received: from mail-4320.protonmail.ch (mail-4320.protonmail.ch [185.70.43.20])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21318483BF6
	for <lvfs-announce@lists.linux.dev>; Tue,  1 Sep 2026 18:05:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=185.70.43.20
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1788285925; cv=none; b=nuybQivtfhHIkq2BdGhGwyICLnJchLIDlqIiRxykWJBt1wSzGi2oUDoVStSqvgzKFLSzQfsZ3Vz/3HG0kGBurOdM7GzNDf0DCHEFa2Jo/eGXDhLmdC/yEpO1qKygtWzkDaykJuVEulFX5Q6guosr1RRfA19hVYABQaJv92qpM2I=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1788285925; c=relaxed/simple;
	bh=1aVH4FRyZaDyqgxmYukEiwMNO8+dUELR1LFCCqgMK3A=;
	h=Date:To:From:Subject:Message-ID:MIME-Version:Content-Type; b=GmRFQrHvzhyQbS4LPcjr3AmpGnUgrTCJiHKMtpZxveyHameyr8R08OWlclD/isQu6uVHv9nzSkBzvANsRXa+5YN7+GFN1Nw9dnL5TO9PdzZki4CHmx47GMfaTrgGsTFtFOmeRVAdxricLtfJvUgVV/af+bn8X1mYFT/oVnbvtao=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hughsie.com; spf=pass smtp.mailfrom=hughsie.com; dkim=pass (2048-bit key) header.d=hughsie.com header.i=@hughsie.com header.b=iNzaF7eo; arc=none smtp.client-ip=185.70.43.20
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hughsie.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hughsie.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hughsie.com header.i=@hughsie.com header.b="iNzaF7eo"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hughsie.com;
	s=protonmail2; t=1788285912; x=1788545112;
	bh=1aVH4FRyZaDyqgxmYukEiwMNO8+dUELR1LFCCqgMK3A=;
	h=Date:To:From:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=iNzaF7eo6U8aD4c8p3w8n62CMHZKydCVsprrzlM/NJjVjrNt+nYqXVHctNyos+qcv
	 HSXMhu4/ED9EIWIGLJzPMCAXrxMNjmD2Vv5Vygt/ELHRg7QEyjX/+cc8UfPSG865Ni
	 m8U1i+YZxdtv8MoKKIBbycFYe+ODokWMDVKUI1mwdKkIGzwADH8L9aVKe6lOR38uY9
	 ufbqlM2s5pJMA+FLsfDZTmESpOGmhZaHVQDzZX7WzzwGPpYwhqMVmGbVhWb6jJq1St
	 sNT6WONtYVH/tS5ZvCgR2B91wYL83hxNFwLRyuHyhJm2p/lQWfJwIQRUvkcpBsgG/9
	 TmBzvvGAw6z1Q==
Date: Tue, 01 Sep 2026 17:49:50 +0000
To: "lvfs-announce@lists.linux.dev" <lvfs-announce@lists.linux.dev>
From: Richard Hughes <richard@hughsie.com>
Subject: API access limited to Startup and Premier sponsors starting from January
Message-ID: <swVDgebGkBC49uMAZVW-hKZRzFFXOdMDLSAX_tZ-IekdgYU7Xsm1nlIWgLmPWtNzO-qlXRwX2LFsE2bS4ZAFxSOkVQvh6tRtIoCdsGn22ow=@hughsie.com>
Feedback-ID: 110239754:user:proton
X-Pm-Message-ID: 8a88479531a1840f12a9d5c1ea1181dbe6d1455a
Precedence: bulk
X-Mailing-List: lvfs-announce@lists.linux.dev
List-Id: <lvfs-announce.lists.linux.dev>
List-Subscribe: <mailto:lvfs-announce+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:lvfs-announce+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi all,

The LVFS provides some JSON endpoints for bulk-uploading firmware using a p=
er-user token, colloquially known as "API access". Starting from January OE=
M vendors on the associate tier will have a limit of 50 API requests per mo=
nth (corresponding to the current quota limit on uploads) but all vendors s=
ponsoring the LVFS (startup and premier) will of course have no limit at al=
l. ODM/ISV/IBV vendors are also unaffected if the OEM is already sponsoring=
 the LVFS.

If you're an OEM uploading or moving more than 50 firmware files per month =
then I'm pretty sure arranging sponsorship should be quite easy. The averag=
e number of uploads per [active] associate vendor per month is about 5 so m=
ost vendors don't need to worry.

Please email me back if you'd like more details or if you'd like to get the=
 process started. Thanks.

Richard.

