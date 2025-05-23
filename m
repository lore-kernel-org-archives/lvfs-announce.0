Received: from mail-4321.protonmail.ch (mail-4321.protonmail.ch [185.70.43.21])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58C41E56A
	for <lvfs-announce@lists.linux.dev>; Fri, 23 May 2025 12:40:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=185.70.43.21
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1748004046; cv=none; b=XRtyoF6jnM9HIRj33CBLL6Ha1DdPMm5L5GIiNvJgB73HxStiXyFUSPtwqGk9XBPupRx8cDcWNvaLdLFIAKCBOChS4/OKxLtoT1wZolxSE7/zgy7mHU40d3+JRX6XNidOGBwvoEmNkrgEzax0iYfWLQe/X9Fbc9UCcmv9GqrwYuE=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1748004046; c=relaxed/simple;
	bh=Dy+yqD91icUsrVzE6QjGpEOgft3qJar+0gHjMbGx+LU=;
	h=Date:To:From:Subject:Message-ID:MIME-Version:Content-Type; b=HEqfS13qcknM8n5RbLmtTwN4OCkfTOuDFCLhByx1J557J9cjh0lX+Gs4vQVjpBjfdgCG/SSIeY3MEj41ZUf5N/BQ0DhJroNTaPagJMI5kjD2ysbSu6VPU5Fmrx0+MspzvGPfI0Y6CczB4cV7DE/Mc00Ek7wol3eCw96NTi+p+lA=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hughsie.com; spf=pass smtp.mailfrom=hughsie.com; dkim=pass (2048-bit key) header.d=hughsie.com header.i=@hughsie.com header.b=BYu2AOL8; arc=none smtp.client-ip=185.70.43.21
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hughsie.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hughsie.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hughsie.com header.i=@hughsie.com header.b="BYu2AOL8"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hughsie.com;
	s=protonmail3; t=1748002926; x=1748262126;
	bh=Dy+yqD91icUsrVzE6QjGpEOgft3qJar+0gHjMbGx+LU=;
	h=Date:To:From:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector:
	 List-Unsubscribe:List-Unsubscribe-Post;
	b=BYu2AOL8bLPEC3u/qp2211ID8zRz3BlBueJq/JeLz/25smDXMymVofF77b3R86WBJ
	 AxV9Lsevm3K9R6SKLOvTwviSVgAfzDMosDjJjaE0akz8jr/JQpfCoF2Oq/XckQ7zlQ
	 J5zsaYzKY41rsJ2rYjf6K1Qj++AizqMqMhxxJ+qUChF6rPSkALu6q/vJfp/e/DP0JW
	 6iHPAtAwthawMBVuYnvMcnzBja9HQoFoX0/lmgfQAPliVWWnZoUdIP+v0O5ul2sTKN
	 SSHiAHeDo096kqYX4jf7ih9NuPM3IKhwWZ1GNDvY1iCDDRe8L1MlpN1d1v8ibxiMXq
	 H9bpusuJ5xzQA==
Date: Fri, 23 May 2025 12:22:00 +0000
To: "lvfs-announce@lists.linux.dev" <lvfs-announce@lists.linux.dev>
From: Richard Hughes <richard@hughsie.com>
Subject: PTO all next week
Message-ID: <7kO5YeX9_TfHq2gv3CxKiXSn999CNVWYO9oGISG62AdZYi1_P4Kw6NB--YJapAmCUsRlNW46h2uxu4qNO5R7C4YDkRtMlVqMZRhPbWmKcs0=@hughsie.com>
Feedback-ID: 110239754:user:proton
X-Pm-Message-ID: 880adef2f1cf06bc977e0f5e968cbe79a4e6a710
Precedence: bulk
X-Mailing-List: lvfs-announce@lists.linux.dev
List-Id: <lvfs-announce.lists.linux.dev>
List-Subscribe: <mailto:lvfs-announce+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:lvfs-announce+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi all,

All of next week I'll be on PTO, hopefully a long way away from a computer.=
 I'll answer any emails or queries when I'm back on the 2nd June.

If there are any *emergencies* please contact rday@linuxfoundation.org -- a=
n emergency is "LVFS has been down for 3h+" not "I've forgotten my password=
" or "a firmware isn't appearing in the metadata". Please file anything tha=
t's not an emergency in https://gitlab.com/fwupd/lvfs-website/-/issues and =
I'll work through the list when I get back. Thanks!

Richard.

