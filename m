Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808473;
	b=OssLSP7sJQvuxeKat9jnHRu8uYDf1+rGrdAssYPYRubMEJhnL/c5UHmETGOuaskwz2s3
	 TsXbHS2baypFJCd7vP5yW0vhLsmzSEbPVTCojps9wIj3YEjpN1eg7PK/HV6a/ZGm4nrv2
	 n3rEymbMuMntJz0eAXniqioU5knvoKtDPvrZwSxnZIVZLJIiryljzBMFbfp5TQn1uNGzu
	 mhXKXDSW+tp1t+yDdH9rkrHmc65fNZYJu1D3130nRAPv93wjhtchEv2cCX1s2Uw1etLi2
	 1CPVNA/ST4ymF8Qy6kBZF2D47flkq8cvfuJMYSQ/KrBqOxaMiEyQ0p1O4dqPT9iR8Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808473;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=C6wP7zke1vMQZ9bqKLpftg3trNNItQAP1mheQ+94FYU=;
	b=S+fC5dQxmM/DaZBNWx3JrZFWlKtWS2O99MoFIOvYJeCVphDg5ftoERK8VPQy5aC18tIL
	 OndEVOaweodJr9qx4LCvsSLEsC5+Gge5uag0/2GNpPaMH8+0AChsvWysRhO2WVNoppFw/
	 7mkIjZ8GVJYa4IT26FYuD8BZnSPClvuvT/Cc4FRjl/2NaiQB8nWFW1zKYvYFBaeRhd3Fl
	 N3MCb2i7pBySVwpV5qNkaEU6rgAnabEKI0ozFM2LAGLnW7luv4Vrpv5dlSpPa6MllcojN
	 eFzMjgomM3iEmPTXcZUz4KtMiRjNJDa8kG71aTKU6VS5kisr7JZNZeuXW34DE8z5cGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hughsie.com;
	spf=pass smtp.mailfrom=hughsie.com;
	dkim=pass header.d=hughsie.com header.i=@hughsie.com header.a=rsa-sha256 header.s=protonmail3 header.b=iN+yjRWK;
	arc=none smtp.remote-ip=109.224.244.22
Received: from mail-24422.protonmail.ch (mail-24422.protonmail.ch [109.224.244.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90F0D606A33C
	for <lvfs-announce@lists.linux.dev>; Wed,  9 Dec 2026 09:27:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90F0D606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hughsie.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hughsie.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hughsie.com header.i=@hughsie.com header.a=rsa-sha256 header.s=protonmail3 header.b=iN+yjRWK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hughsie.com;
	s=protonmail3; t=1796808469; x=1797067669;
	bh=C6wP7zke1vMQZ9bqKLpftg3trNNItQAP1mheQ+94FYU=;
	h=Date:To:From:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=iN+yjRWKrEV3EeP5kG1c178/tud/+bcAeqGHZ6UV08/x6q1rhP/2MIp0aq17z8Rib
	 6dhQco8yFh+ZAf6/RS5cbYfXXXZfAVLkKrkFNDIY23NCU7/yDFqKKxGDFhUul3CAKm
	 HR18flWFejV1pGtWXLfOcn2WQ6QgDdYGm/NfQ0R4wDKeHrT1X+cf1M+eQIH52hXqhg
	 5yAq1p1ytRysJ6ZV8YYtjllMLtLbFxrUg1B4ukYOxYFsWWIRjEAODCVThk8XQx6O63
	 H9+KKMs7DYJwRWMZ50SWSR49BhZHhg6uX9dQP9V/DRN7jhANQUNyv198sB/QCLTvup
	 FKfwwRCzaJcuQ==
Date: Wed, 09 Dec 2026 09:27:45 +0000
To: "lvfs-announce@lists.linux.dev" <lvfs-announce@lists.linux.dev>
From: Richard Hughes <richard@hughsie.com>
Subject: LVFS summary for 2026
Message-ID: <0SeTU8FlMeXBptEFZ1wmFWsB72r41QXUj001GYv_r4qiaO-SPXC4PZOjb28p2SMh-wPUOWkyiYyfOcqashbkU6hQJhSRIDbtE7lXOhGXlhg=@hughsie.com>
Feedback-ID: 110239754:user:proton
X-Pm-Message-ID: e883a3ad5eca43859e7605b76d7beb1aa7ebc824
X-Mailing-List: lvfs-announce@lists.linux.dev
List-Id: <lvfs-announce.lists.linux.dev>
List-Post: <mailto:lvfs-announce@lists.linux.dev>
List-Help: <mailto:lvfs-announce+help@lists.linux.dev>
List-Subscribe: <mailto:lvfs-announce+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:lvfs-announce+unsubscribe@lists.linux.dev>
List-Owner: <mailto:lvfs-announce+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi all,

This year has been wonderful for the LVFS; we're deploying over 3 million f=
irmwares per month to end users, uploaded by hundreds of ODMs, OEMs and ISV=
s. We're onboarding at least one new vendor per week now. LVFS is being spo=
nsored by 4 premier sponsors (and a few more startup and "engineering suppo=
rt" sponsors too) which allows the LVFS to pay the hosting bill and start p=
lanning to add additional people. In the new year we have more than just me=
 working on both development and responding to support tickets. More to ann=
ounce about that later :)

I also wanted to share some of the LVFS work we've been doing under the cov=
ers. Some of you may have noticed that older firmware has been "resigned" t=
his week, and this was so that the entire archive (which includes older fir=
mware versions) was available with RSA-3072 *and* ML-DSA-87 signatures. Alt=
hough I don't think the P-256 issue affects RSA-2048, old firmware also did=
n't have the Post Quantum signatures included which means clients _only_ tr=
usting the PQ cert wouldn't be able to deploy older firmware -- and re-sign=
ing fixed that.

From a UI point of view, the observant of you will have noticed a few more =
"History" tabs showing up for both firmwares and vendors. This is an audit =
log of "who touched what" which is perhaps overdue, but means I can sleep a=
 little easier in this age of AI-assisted and agentic hacking. This is on t=
op of the AI-assisted hundreds-of-commits from a proactive security review =
earlier in the year. Not all user levels get access to all the history for =
obvious reasons -- but this is also hopefully useful when firmware teams ar=
e working together and want to know who changed a specific attribute. It al=
so means that there can be more than one LVFS "admin".

Some of the public pages are also now behind a Cloudflare bot protection sc=
reen; this isn't what I wanted but AI crawers were downloading the entire d=
ataset for all firmware shards, from all archives, for all vendors -- billi=
ons of requests from thousands of IPs. The RSS pages remain public for now,=
 but may be deprecated in the future depending on AI bot load.

I've also tidied up a lot of the page layouts and put some actual design wo=
rk into the vendor, firmware and component pages, and if anyone has any mor=
e usability suggestions I'm open for ideas.

Thank you all for your continued support, it's most appreciated.

Richard

