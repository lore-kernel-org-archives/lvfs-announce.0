Received: from mail-24421.protonmail.ch (mail-24421.protonmail.ch [109.224.244.21])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 740CC2F066B
	for <lvfs-announce@lists.linux.dev>; Sat, 13 Sep 2025 14:29:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=109.224.244.21
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1757773768; cv=none; b=TtUKnAwIeNd0mxAwT5rb89ZmxGtZbo1OyYZhFU3S792KUE7h4/OysZjiWYndk3baAaHAXKdM81AAvLBjVv4n61r6yKy+eTQTcfLw3UfxUJi8xNFeatO1A8fp9R5t3MYGA1hn37xeeccXwR51aHoWCtvazRN1xBn8TLFltEAmHOA=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1757773768; c=relaxed/simple;
	bh=jQ1FdzBeIRfpbKF35ezdX0vgsUeL9gljU1aXYgMXAH0=;
	h=Date:To:From:Subject:Message-ID:MIME-Version:Content-Type; b=NH7Db6IHB2F9DaJNXTob/8vyG0E6AVXaFs54RVWU0FVZEvRMBZDhQ8fk/Vy9sPci/n+2YAOKN8WMah0bxslNfoSO8RBOQ//RPCo4d6WteGeIIWd3ZZwTWDA3F+Zxe0eepf00UssuokuhyZEqhgwg6X33p25AyimEJ3Ju31sGBG8=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hughsie.com; spf=pass smtp.mailfrom=hughsie.com; dkim=pass (2048-bit key) header.d=hughsie.com header.i=@hughsie.com header.b=G5TE45Lz; arc=none smtp.client-ip=109.224.244.21
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hughsie.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hughsie.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hughsie.com header.i=@hughsie.com header.b="G5TE45Lz"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hughsie.com;
	s=protonmail3; t=1757773757; x=1758032957;
	bh=jQ1FdzBeIRfpbKF35ezdX0vgsUeL9gljU1aXYgMXAH0=;
	h=Date:To:From:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=G5TE45Lz6DhUzp5rrBN5cHW+pz8P+GkKRhvlXn/i/EcA6AedH0vj190XhLsCvkLK2
	 UOSq+lT5nQd8bOVazCkK6/Ftoq6jlJjSsIhU4Pq0AF3GZVx4k6V0a0tssq8d0Cl7cA
	 UHGnX9XxPXGnclgfjPjpgM+zZuc+QZQH4iBuH0qlRu/9iw8TvTQGNVTer4fhNs8QiA
	 j/y0pP4rVWScO+MR8IZByvjtVyH+102f/WzC5GA6kkugn3A1ya1S+7U/PrLhH4fA7e
	 hEsYtE/fTeZRLqHxzvGCAN8nAist1xnblx6QLD6f2FmQOqpBi+8i2ehvFXwgHcbumW
	 l8UwDmGQ5oC7Q==
Date: Sat, 13 Sep 2025 14:29:11 +0000
To: "lvfs-announce@lists.linux.dev" <lvfs-announce@lists.linux.dev>
From: Richard Hughes <richard@hughsie.com>
Subject: Vendor IDs are now compulsory
Message-ID: <dcFO4y1Qvs1NWaWasgIGfv0K6xOl9lVh5gzKPG0br3rmNijVxK6pcRxOTEZoUg9kMZX3AJiXlY379rz256Kr0KMNwc-68zuZgiYpPQfJFBY=@hughsie.com>
Feedback-ID: 110239754:user:proton
X-Pm-Message-ID: 740a92bee620aa09311cad0cc9b507df24165d6a
Precedence: bulk
X-Mailing-List: lvfs-announce@lists.linux.dev
List-Id: <lvfs-announce.lists.linux.dev>
List-Subscribe: <mailto:lvfs-announce+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:lvfs-announce+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi all,

Further to my mail[1] on 2021-02-26 (yes, over 4 years ago!) I've now switc=
hed the LVFS to only build firmware into the metadata when the uploading ve=
ndor has a vendor-id requirement added.

If you've accidentally forgotten to tell me your vendor IDs, or if you need=
 additional vendor IDs added to your account please create a ticket[2] or e=
mail me. If you notice a firmware has been demoted from stable back to emba=
rgo today check in the "problems" tab for the firmware and check for a "Mis=
sing OEM restriction" item. If you see that then please send me an email wi=
th the output of "fwupdmgr get-devices --verbose" showing your device -- I'=
m looking for something like USB:0x1234 or PCI:0x5678.

I don't think this should affect many vendors (just 3 by my count) -- and I=
 don't feel too bad demoting these automatically as firmware without a vend=
or ID isn't currently installable on any non-EOL fwupd version.

Many thanks,

Richard.

[1] https://lore.kernel.org/lvfs-announce/CAD2FfiHmFXeqbXLZBiTF0xZmfV+Lo4zu=
KevqeA_0FOHczSdmmQ@mail.gmail.com/T/#u
[2] https://gitlab.com/fwupd/lvfs-website/-/issues
