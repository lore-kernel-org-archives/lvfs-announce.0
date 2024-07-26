Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD1AB73478
	for <lvfs-announce@lists.linuxfoundation.org>; Fri, 26 Jul 2024 11:56:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=140.211.166.137
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1721995005; cv=none; b=HgUyC118PHM6juVBwCZqdk7TninAwzB8sVogRKZwkda8l83Ab12KxR/WxBoTt8ZOF4qdcZQmYr0wwZMS+EerPs27uJc9m8z2/N3sSiolKvZl1cNH6xizua/QqavJvGfcMoruY4VMTBoWsFTj/w21X+OwSef07VQFLWSQ8WI96Oo=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1721995005; c=relaxed/simple;
	bh=NvIgML4lmGOWgB4P9856mmOSBCAVRL2UOUrNHmuVINQ=;
	h=Date:To:From:Cc:Subject:Message-ID:MIME-Version:Content-Type; b=jcmKVjyDhmmjzebqh3EeHqNswIVkOiSWtojXbFED5GMyHkC0TKpCzuxexLvKg4hfE3808wm5uNzEqADfiQgDJ7lAgbRKFsmSMvx2AzrjoU0jeeqNgMAhI/kD4i8oSWEWKBp435HX+FsLjV3eH4Vc6HwMkbYVK8sNXT8oWDM0vdg=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dkim=pass (2048-bit key) header.d=hughsie.com header.i=@hughsie.com header.b=GTCDL00+; arc=none smtp.client-ip=140.211.166.137
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hughsie.com header.i=@hughsie.com header.b="GTCDL00+"
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 513264095C
	for <lvfs-announce@lists.linuxfoundation.org>; Fri, 26 Jul 2024 11:56:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
X-Spam-Flag: NO
X-Spam-Score: -2.8
X-Spam-Level:
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id De2OOgvV8BRf for <lvfs-announce@lists.linuxfoundation.org>;
 Fri, 26 Jul 2024 11:56:41 +0000 (UTC)
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=51.77.79.158; helo=mail-0201.mail-europe.com; envelope-from=richard@hughsie.com; receiver=<UNKNOWN> 
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp4.osuosl.org 441D640950
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none) header.from=hughsie.com
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp4.osuosl.org 441D640950
Authentication-Results: smtp4.osuosl.org;
	dkim=pass (2048-bit key, unprotected) header.d=hughsie.com header.i=@hughsie.com header.a=rsa-sha256 header.s=protonmail header.b=GTCDL00+
Received: from mail-0201.mail-europe.com (mail-0201.mail-europe.com [51.77.79.158])
	by smtp4.osuosl.org (Postfix) with ESMTPS id 441D640950
	for <lvfs-announce@lists.linuxfoundation.org>; Fri, 26 Jul 2024 11:56:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hughsie.com;
	s=protonmail; t=1721994992; x=1722254192;
	bh=NvIgML4lmGOWgB4P9856mmOSBCAVRL2UOUrNHmuVINQ=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=GTCDL00+wSOLrAyH/EsdzueV+7A35haYkfQsS+nOJvTz03hGQmR/lr76p5YKDGb73
	 gwVn2DDDylZ2qSpAn63TZq8u54WJI64LdgGD48gbNOCaHWOo2Tng66z9YFARDzat4i
	 +Wpk3yTIxpJpQkAfTriiUGS3ijzjyhmAFaZGjC6eUPSUN7GQT99PCLTpnNkgO/JHth
	 X5QI8yLZNc8KJ/dtATDYU+GXqb1Lz9CiCsEfvBWtR9MKcQAAlL2V8lYO1M0S/nrGxd
	 +QJ5KP//wpl2zTP4O5/ZYrdzw13I2iFACWab7l0jn1axhOi8o21vXjrMXp/nRTwfcN
	 jsgJbTxbSAktQ==
Date: Fri, 26 Jul 2024 11:56:28 +0000
To: "lvfs-announce@lists.linuxfoundation.org" <lvfs-announce@lists.linuxfoundation.org>
From: Richard Hughes <richard@hughsie.com>
Cc: Ryan F Day <rday@linuxfoundation.org>, Jared Dominguez <jaredz@redhat.com>
Subject: Away next week
Message-ID: <18eIKso4RiMqD6wjPuDnHs3JLD2f-42ugNt5CUQDEixYFqComNfAxHvHL_nmsQgZv8IszsQRWrQQLna30M3igWMXq5Vkow-gM6fvNq3friA=@hughsie.com>
Feedback-ID: 110239754:user:proton
X-Pm-Message-ID: 6c3f271b3c11bc307438653073fab689dbccf6e4
Precedence: bulk
X-Mailing-List: lvfs-announce@lists.linux.dev
List-Id: <lvfs-announce.lists.linux.dev>
List-Subscribe: <mailto:lvfs-announce+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:lvfs-announce+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi all,

I'm going to be on holiday for 7 days from Sunday 28th to Sunday 4th -- and=
 hopefully uncontactable by email.

For *emergency* infra (i.e. LVFS website is down) issues please contact: rd=
ay_at_linuxfoundation_dot_org
For *emergency* firmware issues (multiple devices are being bricked by an u=
pdate in stable) please contact my manager: jaredz_at_redhat_dot_com

For routine vendor or user account creation or general help please file an =
issue in the issue tracker like normal and I'll get to it when I get back: =
https://gitlab.com/fwupd/lvfs-website/-/issues

Thanks,

Richard.

