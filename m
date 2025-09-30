Received: from mail-4317.protonmail.ch (mail-4317.protonmail.ch [185.70.43.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F98A8287E
	for <lvfs-announce@lists.linux.dev>; Tue, 30 Sep 2025 16:25:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=185.70.43.17
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1759249540; cv=none; b=pVxO/dYlPpg+LIvO8IKi+Tl/VloT33fYxtN2bsoOHfc+ntEf1dlHNfYl3OxydrGQZf3LgpZLkgDgsuV8Ft8kz4WrWI7p+TeWklM8LlpZPWRZgN2Fui3Mq/zB2+tqV7MFsICJUGUKFbI9YJxWCAiYgi3+dFtEBM6iTtKXGObP2bg=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1759249540; c=relaxed/simple;
	bh=jFXvNrkP5PJF3ZNu96rbaGGImD+4IiwzVAAcH+RTIq8=;
	h=Date:To:From:Subject:Message-ID:MIME-Version:Content-Type; b=RwJ475ndduBn+VTepim0cRDpCLBhRGjrxe7LC95yOMrGEK+ZXdCf7jgVjYE4aXwDn/NA8oFHNZH0P65s/PFUM25t49KyR2dkBYpATFtt5Z6r86YGSowTdmFKVxAdKRcdA8749tYMDtwVkF+aF37iHEzVF0XUKccwMa4DCaQgiZQ=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hughsie.com; spf=pass smtp.mailfrom=hughsie.com; dkim=pass (2048-bit key) header.d=hughsie.com header.i=@hughsie.com header.b=PCrwPp59; arc=none smtp.client-ip=185.70.43.17
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hughsie.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hughsie.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hughsie.com header.i=@hughsie.com header.b="PCrwPp59"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hughsie.com;
	s=protonmail3; t=1759249528; x=1759508728;
	bh=jFXvNrkP5PJF3ZNu96rbaGGImD+4IiwzVAAcH+RTIq8=;
	h=Date:To:From:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=PCrwPp59zUuyZAgY6vXjO1ZfDnCR59ffqZmOdU8ndSuUH7w3z9vGOeBsCIrLvapHG
	 GLDOUVbfdzyuOM+ynaMlFb5rG9Wzc0OF+3j+U/YazvoYTITvuk6MovUBV8jENzwyri
	 rQ7b8XZpidKXrmdK2AjCi5q3hU0XzLSHqT8LR/eyzPMreq+SSZt4SAafNoYV9j6IeR
	 f7MB7MItAcIL6Ch89DHdUMLCcrjinSZJysTxwTRJ4whG4+kpctBzaM1WN/jb2nbZle
	 GpXF8auiFR1KfLbHwHvooTXaulQl5imjPBYBkn/B6pTV40W4mL+sCU4RnOhtImra/9
	 4gUeeXUQU0EvA==
Date: Tue, 30 Sep 2025 16:25:23 +0000
To: "lvfs-announce@lists.linux.dev" <lvfs-announce@lists.linux.dev>
From: Richard Hughes <richard@hughsie.com>
Subject: New Signing Keys
Message-ID: <d0QYp0aLyL0XJp1N36zpzlKxtLWIZELlg2GnQ-Vz434W3kOPDm2FLeKbvR8AEc_5YUeGfyN4k8301qdaiWN7Cu77oxEeaitu1ZFOSZphWYs=@hughsie.com>
Feedback-ID: 110239754:user:proton
X-Pm-Message-ID: 42e09d1b1188414b71a7c061fc585339f56c84ba
Precedence: bulk
X-Mailing-List: lvfs-announce@lists.linux.dev
List-Id: <lvfs-announce.lists.linux.dev>
List-Subscribe: <mailto:lvfs-announce+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:lvfs-announce+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi all,

Just a quick PSA: The LVFS is now signing with the old GPG and *two* new PK=
CS#7 keys:

* A new fwupd.org MLDSA-87 PKCS#7 certificate which is signed by a new LVFS=
 2025 PQ (Post-Quantum) CA.

* A new fwupd.org RSA-2048 PKCS#7 certificate which is signed by the existi=
ng LVFS 2017 CA. This was going to expire anyway in 2028-01-16, but it seem=
ed a good idea to reissue it considering we needed to upload a new PQ cert =
anyway.

Although the new PQ key needs a new LVFS-CA-2025PQ.pem to be deployed onto =
the client (which will be included by default in the next fwupd release) th=
e old CA is still good until 2047-08-01.=20

Some customers have a requirement to *only* trust the PQ signatures and for=
 that use case fwupd now supports OnlyTrustPostQuantumSignatures=3Dtrue in =
fwupd.conf

From a vendors-uploading-firmware and users-downloading-firmware points of =
view, there are no additional actions required. The .jcat files embedded in=
 the .cab files have got slightly larger, as did the .jcat file for the met=
adata. If you need some help with testing the PQ support please let me know=
.

Richard
