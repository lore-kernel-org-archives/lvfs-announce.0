Received: from mail-24422.protonmail.ch (mail-24422.protonmail.ch [109.224.244.22])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05AE31531DB
	for <lvfs-announce@lists.linux.dev>; Mon, 31 Mar 2025 10:05:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=109.224.244.22
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1743415520; cv=none; b=Bek19TVSM3IaFPYQUNnbXG1Ewlae7rEPp2RdbR3WpBH3XRkstWvIHg360S6S7/tJ1fThZhap86U+EprTTiDESR+Csze5FwlfbtkHsv2fcG0q0c06iD/Dq5ZdTfl4IFRG1PI4SG3jSTxAE0x+qvCpyl94w1GWsua9M2EB7dGsCMI=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1743415520; c=relaxed/simple;
	bh=88yyZkrBgtcOA1GZcQYoWaHOT0FM+XOsa26vH4LvVeg=;
	h=Date:To:From:Subject:Message-ID:MIME-Version:Content-Type; b=qwlPnBSjbb2OVJtQWcy4Adl8P34SN8LZTNop5RMNxx4IH7b+iMeUQ+ZY9c1FaOQsrYsRZf6oSePmA8wQe86a/2S9js0HWn5sE+tONo+qWVx/M6dWhawNaCt90z9Y7SopSELCh3l7y/kIUu6ea0RJ1dfjSA6jK+teYADlTxJ2Rmc=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hughsie.com; spf=pass smtp.mailfrom=hughsie.com; dkim=pass (2048-bit key) header.d=hughsie.com header.i=@hughsie.com header.b=P/CGvRWt; arc=none smtp.client-ip=109.224.244.22
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hughsie.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hughsie.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hughsie.com header.i=@hughsie.com header.b="P/CGvRWt"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hughsie.com;
	s=protonmail2; t=1743415508; x=1743674708;
	bh=88yyZkrBgtcOA1GZcQYoWaHOT0FM+XOsa26vH4LvVeg=;
	h=Date:To:From:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector:
	 List-Unsubscribe:List-Unsubscribe-Post;
	b=P/CGvRWtiMvNKBg0vs2M+EVcJ4cVd/QDr8Yw9lZq7weETj8leyuGO8S88BDRUJLme
	 y66veJVBTOmHmepCMazeo7DlBnRteEz9k5TWK3dmJ1LUaSilNcpg7B1fBQmE5XkH8U
	 EXstV6CpyEso+8zLEcP0DJT0VyaFIeXRsaPOiGT+cEWSmGM9UNibbYmbX0JjMTEZEr
	 BtiS8T7s/4kM6j/uKIy+rtRQ0w4kHiONOYgbqh2JC4/ALpZOlT14P+YXYlUu+M59aV
	 08p29Cfm+8y2v3WjSWGOcK50ywVzNPdWgZoNPl0QDOy7dvume4niTSz7dS19WmgcBq
	 VCKyDkRoGhvog==
Date: Mon, 31 Mar 2025 10:05:02 +0000
To: "lvfs-announce@lists.linux.dev" <lvfs-announce@lists.linux.dev>
From: Richard Hughes <richard@hughsie.com>
Subject: LVFS is down, ETA unknown
Message-ID: <wLhhuBeNdNZlQSAmhBmEuWf4spVWNtNPeZH2IICBzHoVk8cGrrZvg1GuszvXxsMB8sWw-XFNDsO0esbXo6T-R9v-iWIKWIBUtFSvLd7x1dA=@hughsie.com>
Feedback-ID: 110239754:user:proton
X-Pm-Message-ID: f4c00d646a5d8eaf0f796e58646717928235407e
Precedence: bulk
X-Mailing-List: lvfs-announce@lists.linux.dev
List-Id: <lvfs-announce.lists.linux.dev>
List-Subscribe: <mailto:lvfs-announce+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:lvfs-announce+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

The LVFS has been down from about 5AM this morning; the machine the databas=
e is running on appears to be OOMing. I've opened a ticket with the sysadmi=
n team at the Linux Foundation which will hopefully pick it up soon.

No idea on the root cause yet -- debugging now. If you see error messages f=
rom fwupd or when logging in then that's why. Some downloads may work, as A=
WS is starting and draining containers like crazy. Apologies!

Richard.

