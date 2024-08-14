Received: from mail-0301.mail-europe.com (mail-0301.mail-europe.com [188.165.51.139])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B3CB1B14E5
	for <lvfs-announce@lists.linux.dev>; Wed, 14 Aug 2024 13:59:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=188.165.51.139
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1723643945; cv=none; b=VynaO89Nr+iDSbpyDrT1VLc2TNeXqb081PiIWAOT3BJzPDC1M1KRoan6ZNjG5bZI9ndsNCsb5RIMe3NK1aouFq+P/xLUNTdpl1ly2Jau1QqCyZqFDK75twjIEu3MPyhPkYNgJaTclik5ppU5ObitoT/m4ZTqGAipbYD/SQIG7MQ=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1723643945; c=relaxed/simple;
	bh=TAYaxBs+EcWO0eJ/ROXv7qSA21jO+v5qR+kI9XEme+w=;
	h=Date:To:From:Subject:Message-ID:MIME-Version:Content-Type; b=bEmvTpxgzbJdKZOpMlDtJtl81CylQaEdGaRAiUP/CZTV3+eR48vdjcHwMRUvNennqTGjK/J8txNCgSApSFjOIThwXjJopeAF7Rm+s0WuBQHsnUAw2Lyvx82cx21Er2AdxrsbJ5BEhZSK9JH0PQjo06DmwGtbBAigbC8P4pVUXTw=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hughsie.com; spf=pass smtp.mailfrom=hughsie.com; dkim=pass (2048-bit key) header.d=hughsie.com header.i=@hughsie.com header.b=rvsF2lUw; arc=none smtp.client-ip=188.165.51.139
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hughsie.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hughsie.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hughsie.com header.i=@hughsie.com header.b="rvsF2lUw"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hughsie.com;
	s=protonmail; t=1723643930; x=1723903130;
	bh=TAYaxBs+EcWO0eJ/ROXv7qSA21jO+v5qR+kI9XEme+w=;
	h=Date:To:From:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=rvsF2lUwpKn3bUOkduTS4ZhT57vBdVEt97agkm8FcinDy50TJ0AB1fmceX2Rzh2t8
	 NtvtGMBkY3EiZFXuPoegAruJcmgWbcQlLANNzh37rtEUs2l/M9TW8uIrKL8Zu086SQ
	 41Zj9498GsYQYyKsttfYgaJzC3TJ3agdROsLUFwA9/Cq79ycmT1Lw3DQH1sk+pt3Io
	 OXtu44g8bEww4vX0kFA0eFlpZM4SOUlHxG59dY/Q7C18de51/DQBbuNg9BrrZeett/
	 RMKUhtmQKWUnuqzCdKBBehHSIJIRudzJaswNDNhas4uwzDbuiIXFUc/2OJxeNXfChi
	 WBGPeeGNx5uxg==
Date: Wed, 14 Aug 2024 13:58:48 +0000
To: "lvfs-announce@lists.linux.dev" <lvfs-announce@lists.linux.dev>
From: Richard Hughes <richard@hughsie.com>
Subject: LVFS Scheduled Downtime: 26th August, 2pm to 5pm UTC
Message-ID: <2Ju4Vr2uxjoQWkC4kUs8cy5I4GCahhbG-KMiysglDR66XmmdFcSVeGkJPG6uWuwG8NcQnBeD85YHc6uypEsLgctInpTlB668Ux1ReXl7i-s=@hughsie.com>
Feedback-ID: 110239754:user:proton
X-Pm-Message-ID: 9bcb437a4769a544ea41308618affd0a80040d33
Precedence: bulk
X-Mailing-List: lvfs-announce@lists.linux.dev
List-Id: <lvfs-announce.lists.linux.dev>
List-Subscribe: <mailto:lvfs-announce+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:lvfs-announce+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi all,

The LVFS will be unavailable for a period of scheduled downtime -- we're up=
grading the RDS PostgreSQL version and to do so means backing up, stopping,=
 upgrading and then re-starting the upgraded instance.

We've reserved a 3h downtime window for vendors, and for the majority of th=
at time the database will be read-only -- so clients can continue to downlo=
ad firmware. During that time, users (or robots of vendors) will not be abl=
e to upload new firmware, move firmware from different remotes or modify th=
e firmware in any way. Any action requiring an ACL will be met with a "perm=
ission denied" error as all user ACLs will be suspended automatically. Addi=
tionally the workers will be inhibited and so any scheduled tasks will not =
run. There also will be a visible warning message on the user-dashboard inf=
orming users that the server is in a scheduled maintenance window.

For less than 10 minutes of that 3 hour window user downloads will also be =
unavailable.

We've tested the upgrade of the database on a snapshot of production and we=
're fairly confident that everything will go smoothly, but we've allocated =
enough time just in case the upgraded database instance has problems and we=
 have to roll back to the old version. I'll send another email when the out=
age is complete.

Please distribute to ODMs and partners as required. Thanks.

Richard.

