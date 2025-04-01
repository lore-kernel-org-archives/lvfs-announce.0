Received: from mail-0201.mail-europe.com (mail-0201.mail-europe.com [51.77.79.158])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE6913232
	for <lvfs-announce@lists.linux.dev>; Tue,  1 Apr 2025 12:30:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=51.77.79.158
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1743510614; cv=none; b=djk5xgJMOOsktSY1o6w0LfzCh6f6UqkESmnGqd/KiGwVQSMfoGqygMXfNP3RJciThw1lfE11PqeWUosEuKr0eGpTeeyC+G0LQEFZIHhkZL8dyu54yvO/14zMIAZ85CtL12cQlYlwVD3+pZwmPCiAyqQcsFBwgdwLywP05iqaksI=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1743510614; c=relaxed/simple;
	bh=1DxRAdIpf8dGKiItTFRYvAbtFvzVB3/49axgnARejVA=;
	h=Date:To:From:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=LH/Ec6k36a40m/NA9ZMrZs8pRaSPPo8xtBrLJYk8ymeO6tJqv80uZfxyfMNEKi42t5K+Vp+VEkYLuLzU4q4bZEMoJzxrhyBZS7ZPNRyy9xLY8Pwez/wSv1iRMb3hiT/kLcQtIr0yh/vidC75jo2HYASCVZ91SEeFMJgqHQKz0vc=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hughsie.com; spf=pass smtp.mailfrom=hughsie.com; dkim=pass (2048-bit key) header.d=hughsie.com header.i=@hughsie.com header.b=nzSBBoqY; arc=none smtp.client-ip=51.77.79.158
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hughsie.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hughsie.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hughsie.com header.i=@hughsie.com header.b="nzSBBoqY"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hughsie.com;
	s=protonmail2; t=1743510600; x=1743769800;
	bh=1DxRAdIpf8dGKiItTFRYvAbtFvzVB3/49axgnARejVA=;
	h=Date:To:From:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector:List-Unsubscribe:List-Unsubscribe-Post;
	b=nzSBBoqY9FfCSqM/Cw+3wNIFXEirPp/VqzlM23mVXsriOAG+rPGL+BvH8N7k0IJFo
	 rxTQhT2TNC3Rx1rm2iq2gEa7VnLubUNvdoykxk9OprsH0GgdziB6wjfWAkWdCx6t/4
	 JZarLvN+UhgqM/72JLGCTNR+rGhZ5YwESPVwj0EAk0RX4yE4WnNAsd3ilSSe1CH4fi
	 +sUvNUFYHHNycJ4z5tRLcnqE4mbmfWWq2oHFD88i4kel6xDxE96Bsd5gNTRFNkpoYE
	 3Q0nU/4Y6Wg/YoZn5JJRKi3aMlOskgxhqHWx/a+mHS7vivSTCWGJ3ioasaWlVomqHi
	 w7wgZMggHs/bQ==
Date: Tue, 01 Apr 2025 12:29:54 +0000
To: "lvfs-announce@lists.linux.dev" <lvfs-announce@lists.linux.dev>
From: Richard Hughes <richard@hughsie.com>
Subject: Re: LVFS is down, ETA unknown
Message-ID: <rTQB_UTKBY6R6anm1VZ0KWEtdPrAhz3kjjC4yw1clcltYaUls5mwhf7cCiymzHYbDokgNa0aSlphXftAjDOAkhd16ErDdHN_e1GsI9iP7t8=@hughsie.com>
In-Reply-To: <wLhhuBeNdNZlQSAmhBmEuWf4spVWNtNPeZH2IICBzHoVk8cGrrZvg1GuszvXxsMB8sWw-XFNDsO0esbXo6T-R9v-iWIKWIBUtFSvLd7x1dA=@hughsie.com>
References: <wLhhuBeNdNZlQSAmhBmEuWf4spVWNtNPeZH2IICBzHoVk8cGrrZvg1GuszvXxsMB8sWw-XFNDsO0esbXo6T-R9v-iWIKWIBUtFSvLd7x1dA=@hughsie.com>
Feedback-ID: 110239754:user:proton
X-Pm-Message-ID: 66ddb3b94819f029853689f412f8f1e67e0dbb9e
Precedence: bulk
X-Mailing-List: lvfs-announce@lists.linux.dev
List-Id: <lvfs-announce.lists.linux.dev>
List-Subscribe: <mailto:lvfs-announce+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:lvfs-announce+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi all,

Although we got everything running again yesterday, today the LVFS will be =
unavailable again for 35 minutes at 1800 UTC for a server upgrade. With mor=
e RAM for the database I'm expecting fewer problems going forward.

Richard

On Monday, 31 March 2025 at 11:05, Richard Hughes <richard@hughsie.com> wro=
te:

>=20
>=20
> The LVFS has been down from about 5AM this morning; the machine the datab=
ase is running on appears to be OOMing. I've opened a ticket with the sysad=
min team at the Linux Foundation which will hopefully pick it up soon.
>=20
> No idea on the root cause yet -- debugging now. If you see error messages=
 from fwupd or when logging in then that's why. Some downloads may work, as=
 AWS is starting and draining containers like crazy. Apologies!
>=20
> Richard.
