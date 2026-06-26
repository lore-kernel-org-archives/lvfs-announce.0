Received: from mail-05.mail-europe.com (mail-05.mail-europe.com [85.9.206.169])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 662FE3FA5CE
	for <lvfs-announce@lists.linux.dev>; Fri, 26 Jun 2026 16:09:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=85.9.206.169
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1782490186; cv=none; b=TrkMVsmwo5aI2pAgIjWIcGAxaiHDWdlQg/xVauEVw5TxHyjpQLN2YLtFgLRO5ErthCA80o8bZQJFrUbZF+6Jl/+MpmSon5Sq6stf+m9f5q3pJPm2/TOcmhsTGK5EGwRZn4/pJULHu+k1AQD6CnTxNlBKgy2y8i+TAgMN+ERhN+c=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1782490186; c=relaxed/simple;
	bh=Nd7O4eSA2DZhLyHbQA9/TZkx3aWjf/cZkc/m54aKqw8=;
	h=Date:To:From:Subject:Message-ID:MIME-Version:Content-Type; b=CpBYwYOoWpLKLmeUWNo5h09TfyMctLAoWk18Rr/UKmoV+xJQ4dFx4t6Imx+m3mC8bJphxXUU5oILnHq3LY3QwDzcyBseM1FlS2HCQxsh1DZrQtPUe5ikSFtEdJaiqJxvogRbsX2voH1K7inlmUNaxF8cWSAiJrhhAOVd2+lapqg=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hughsie.com; spf=pass smtp.mailfrom=hughsie.com; dkim=pass (2048-bit key) header.d=hughsie.com header.i=@hughsie.com header.b=Eo+bDr8m; arc=none smtp.client-ip=85.9.206.169
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hughsie.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hughsie.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hughsie.com header.i=@hughsie.com header.b="Eo+bDr8m"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hughsie.com;
	s=protonmail2; t=1782490165; x=1782749365;
	bh=Nd7O4eSA2DZhLyHbQA9/TZkx3aWjf/cZkc/m54aKqw8=;
	h=Date:To:From:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=Eo+bDr8mnwpzL2Wf5ToV2StOkJ819aPrfXtHg5tJKHIHCi0r/9y2mJ/97ZcV8Tw9X
	 bYiDqcTIAFp4ngWuos6UJDK7rP+ICp2o1RJwQFniOvpZ1GGc28c5ZD8BqznlTzujdJ
	 sww08wt76oeuDIW6CxKqSQYqT5vRf+pTE3fTWOBboSUkPANYwsShKJ5en2dv/wMQpU
	 XK2jdkIAesZI4OUV2tKwtJrR2wACrgTm7/04e9i51MOleKT9JhZcA7YX3FzEzh1XEA
	 0lUP/xBw3s8aIbZ4S64xbr5Ai94R3/XJVyzdNyA75G2fc2z9pKQ2TdnnXuT1E2Q1IN
	 CWVK4KPlgz9YQ==
Date: Fri, 26 Jun 2026 16:09:18 +0000
To: "lvfs-announce@lists.linux.dev" <lvfs-announce@lists.linux.dev>
From: Richard Hughes <richard@hughsie.com>
Subject: Mandatory 2FA for all LVFS vendor managers and trusted users
Message-ID: <NlwmQLbB95nmf0eIpJV_-nWFD5sJxdPWBJLUrSuzg8iXSuCsLb30XahnazDs1iDSiWek-0uMAFGUqdO8fsr32RSQMoAP4W6oJIZ41I8faz4=@hughsie.com>
Feedback-ID: 110239754:user:proton
X-Pm-Message-ID: 65c87fd3387072c26c43f740902ef64842394f51
Precedence: bulk
X-Mailing-List: lvfs-announce@lists.linux.dev
List-Id: <lvfs-announce.lists.linux.dev>
List-Subscribe: <mailto:lvfs-announce+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:lvfs-announce+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

tl;dr: If you are a vendor manager or a user with permission to push to sta=
ble on the LVFS you'll need to set up two-factor authentication on your acc=
ount.

Over the last few months we've seen a various supply chain issues in other =
ecosystems. These have been catastrophic for security and not something I w=
ant to repeat with the LVFS project. Passwords alone just aren't good enoug=
h anymore, especially when some of these accounts have the ability to push =
firmware to millions of end users.

Starting from the 1st of August, all vendor manager accounts and users with=
 permission to push to stable will be required to have 2FA enabled. Until t=
hen you'll be gently reminded on login and on *every* firmware page. If you=
 have not set up 2FA up by the deadline you'll be unable to push firmware t=
o testing or stable or add ACLs for other users until you do.

Setting up 2FA takes about 30 seconds; go to your profile page, scan the QR=
 code with your favorite authenticator app (Google Authenticator, FreeOTP, =
Aegis, etc.) and you're done.

I know adding an extra step for login is annoying -- I find it annoying too=
 -- but the alternative is me getting a phone call at 3am because an ODMs c=
redentials ended up on the dark web and now there's a malicious unsigned fi=
rmware update being deployed to millions of people. I would rather not get =
that phone call.

If you have any problems setting this up or your organization has specific =
requirements (hardware tokens, SSO, carrier pigeons, etc.) then please get =
in touch and we'll figure something out. If you're logging in via Azure thi=
s doesn't affect you, only "local" LVFS logins can set up 2FA themselves.

Thanks,

Richard.

