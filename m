Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAF2E39D6EC
	for <lvfs-announce@lists.linux.dev>; Fri, 26 Jun 2026 16:18:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=pass smtp.client-ip=209.85.128.177
ARC-Seal:i=2; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1782490701; cv=pass; b=VvW3neAlVxMwiE/6b6Hubq+YD34DIfYBNh4IBegZvhO+P++1Yre8wxk3QDhut5QXLFSqiJDK+tf9HTdfnUt6QxTWJrIFWMLCkl7Ymr1wqb7j99z0uczcuLiNnXzuWJttSTVmLsHZFtMC7xuK8f7C542Ehh6DzTXVMyCgzVInH/E=
ARC-Message-Signature:i=2; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1782490701; c=relaxed/simple;
	bh=O0LLahi6aKsvPBNPp+IX3TXkWdvMLgq//j+Jc2So39g=;
	h=From:Mime-Version:Date:Message-ID:Subject:To:Content-Type; b=hnzXslQcA3VnlE1/GYMj1dnbOI/TGb7ycs+onA28rEjdIoEnUoB9U6V4Ov6ZiO1eO96bMGXFPfSTe3LUxRGGuiAadMmUyAm9nUUCmvoCGimbW3ceWOjo9nXZtaKzAUw6C3xgB74se5SQR4e6gBgPqB6cYIQZCpEYWYWga5rgmPA=
ARC-Authentication-Results:i=2; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=hKnuBE+D; arc=pass smtp.client-ip=209.85.128.177
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="hKnuBE+D"
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-804e46366d7so12955947b3.2
        for <lvfs-announce@lists.linux.dev>; Fri, 26 Jun 2026 09:18:19 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1782490699; cv=none;
        d=google.com; s=arc-20260327;
        b=tDKFl8qvEDmYzyOBqfsQmNu8NwmwcDjevMh2o1Blaaopn2ewerrKT7wc3B6VER433+
         UWqEeStymRT79KkjSJS8hDZaVAPxx9RRhjJuNiVPajTAgFMZBAtfZB8rJP6Es4rPcAWb
         T9P6xuwEOh1n0u0Vf0GOMtLQuY1Ak+eQtOg6LJ0mvdvzYDmz5MLytTc/Q4REMCuZZVNL
         obekkWXuIRJTmkDmic2HZZ+iHvXI6Gj4JaRc9+EYDrAj3q5346mUDZu01MJrTZqsQGdn
         XIk4KdayIck59cMhQa/QqfXFP9V5y62eTk92PLM2zQyI+wGchX5sFMJJHS9acHukHRvq
         sPIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:feedback-id:mime-version:from
         :dkim-signature;
        bh=O0LLahi6aKsvPBNPp+IX3TXkWdvMLgq//j+Jc2So39g=;
        fh=dzKkxMehsQYTBmGY+MvMbNs43nqbiShyGYSO7qd7EGw=;
        b=rg1B3uUQIy4K0ns7+De13fedmbhQoVQDusxeFxTr9ohcVRweDsXXXUqLEN0y4Dgv/w
         0kdJm+4qTJEl4k4y+n7arwmM3gU35c+ctp8RUrKyPwbztYGPq4YERRb2rSm5kQvlVCjf
         qgGOWPoz6cG8oUwegBNn1CTdqvErIQmcp0w6CDSqSgHW6WvInsWbg3vBwv3wWrWxPSAw
         VzZRXLBcnXZXbun7EcsvC7qw22MmhzlquHWOBcZHXuUMdp+YDVVCueAeaMZiNhEQezzf
         pKSzPd0UkpF+G3X7UuDcUukMZyWWRnHxd4hYx7K5w0FRK1aTrNKAAK7p45XPrg8lkQNe
         2diw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20251104; t=1782490699; x=1783095499; darn=lists.linux.dev;
        h=to:subject:message-id:date:feedback-id:mime-version:from:from:to:cc
         :subject:date:message-id:reply-to;
        bh=O0LLahi6aKsvPBNPp+IX3TXkWdvMLgq//j+Jc2So39g=;
        b=hKnuBE+DsB12eC5d+m0ZzJpsGnBv0keAZujJW58BKjF2wCD4tGfi31tLZ/+D9Bcbxa
         SuETfepX7jeAO2bm+xiWihxBHJ/xU5lQ8GNGBXbanZDK5c3luBceolrj0elhO/v+TzSZ
         tTPu/qF4Y7ttuDbtfufL8Xs4J7PgqXhTfQB5e2FeP5YSRiooEFtfo49J+gsf/lKdx7SQ
         e142yxPOsqzrV/H0Bsm5Yzp3aOiNF5o9ZMIGL72zSLKJ4qLvH93e66eP0OqOYyfxri9k
         Si+IpUMxFXs8wZt/O4NLfRCG5u2iZMSa4RwCVheEfofBJ5YmwL1/2oPy/tLWGWCZcCyD
         d4tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20251104; t=1782490699; x=1783095499;
        h=to:subject:message-id:date:feedback-id:mime-version:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
        bh=O0LLahi6aKsvPBNPp+IX3TXkWdvMLgq//j+Jc2So39g=;
        b=MmOfXMKaUXyyk1JECf/S4O0qqLPSOTxAOZGewf51r8X3OhAbm9KHh5Lg3vpEbKNvYJ
         OKoxc9eEDfIcfT2ODGQ740KNtozPxIekeOv/I7iBcKpljN94trZX+OD+kBqRAHIPKCz0
         8eKCVJQMbbt12HzMv7UnYhTvgJ+hYKzvxpnVC2GjytZzaVfwoELIkSWOpmqkHwDOs2Aj
         ewzpk0mUpmYLCR6Uewc610N5HyyISP6J/TPdQAYmSRKQ6iEiLGcikkHPItOZdFxTuEUy
         YKcW7lBSR6cbZun1rai0ZC+oRkimY/DCcY/+QJVm8FX24uP8kwLDKpm1MIPiWrTRz5y0
         uQFw==
X-Gm-Message-State: AOJu0YydHgvWudWsRhF/LVgvpRdaNhQDWtmTN6E486FnHlZyVvFqaFfV
	CeZ8ib/bX0cUhYllWUQNhyCrcm0iY0jNDTDggKb9TgdYApwWSu8KnR8X+zs1NanJSV76pV45Il5
	ETnKxkZ+2qra8NOyMlSgb1yMGYSAI8dGzWg==
X-Gm-Gg: AfdE7cl6wobcvGeHpx9fwmNGKSAnmIQhsnPSrS/Zgg2ZyIbUYIH8TkOqqpGn98CT0tn
	9iYCUR0i9h1NH095f1J8gRFZOXCp3y71Gt0ZXht3LqNcDQA2+fmfnmsp/e80g+ivMLmajlElgjn
	ceaVs+Glz6fItUsmg3bfsVZOkCfdH++PAmRV8aoglNLeFrWvFpUIwxu21pGJDAaEJGA4Q5I0Hie
	VVvi2OPtfTzr6pRfVTPzGzcweBoftiQ/al4LExruNawB6g5K8Cz+TbhzpAulgEr8D0CS64=
X-Received: by 2002:a05:690c:9b0c:b0:7e8:a091:6c4b with SMTP id
 00721157ae682-80a6a99f595mr73332797b3.24.1782490698633; Fri, 26 Jun 2026
 09:18:18 -0700 (PDT)
Received: from 923746734024 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 26 Jun 2026 09:18:17 -0700
Received: from 923746734024 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 26 Jun 2026 09:18:17 -0700
From: Richard Hughes <hughsient@gmail.com>
Precedence: bulk
X-Mailing-List: lvfs-announce@lists.linux.dev
List-Id: <lvfs-announce.lists.linux.dev>
List-Subscribe: <mailto:lvfs-announce+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:lvfs-announce+unsubscribe@lists.linux.dev>
Mime-Version: 1.0
X-Pm-Classification: PERSONAL;model=mailcat--20260511.pt
Feedback-Id: 200074461:user:proton
X-Pm-Message-Id: 2b26de9facc44d94bb4e2821d08505c056138879
X-Pm-Byoe: vB35Sib6EtW_dEUpzxZhz2_aL0YtYy0ZS137NEE0wsvCa6JE_ShPLAX6ACXRcIRFCVCEkr6jQrFT30YxKSPxWA==
Date: Fri, 26 Jun 2026 09:18:17 -0700
X-Gm-Features: AVVi8CdWwXNqGHpXXzm1XwiOVgCLCP_Do2N1atnKYhQNyVSNx-fnobWBkkveRc0
Message-ID: <CAD2FfiF-Q06JwbnuT0k4gViqm3gnwGc43p9psNeCcaNrumDHFg@mail.gmail.com>
Subject: Mandatory 2FA for all LVFS vendor managers and trusted users
To: "lvfs-announce@lists.linux.dev" <lvfs-announce@lists.linux.dev>
Content-Type: text/plain; charset="UTF-8"

tl;dr: If you are a vendor manager or a user with permission to push
to stable on the LVFS you'll need to set up two-factor authentication
on your account.

Over the last few months we've seen a various supply chain issues in
other ecosystems. These have been catastrophic for security and not
something I want to repeat with the LVFS project. Passwords alone just
aren't good enough anymore, especially when some of these accounts
have the ability to push firmware to millions of end users.

Starting from the 1st of August, all vendor manager accounts and users
with permission to push to stable will be required to have 2FA
enabled. Until then you'll be gently reminded on login and on *every*
firmware page. If you have not set up 2FA up by the deadline you'll be
unable to push firmware to testing or stable or add ACLs for other
users until you do.

Setting up 2FA takes about 30 seconds; go to your profile page, scan
the QR code with your favorite authenticator app (Google
Authenticator, FreeOTP, Aegis, etc.) and you're done.

I know adding an extra step for login is annoying -- I find it
annoying too -- but the alternative is me getting a phone call at 3am
because an ODMs credentials ended up on the dark web and now there's a
malicious unsigned firmware update being deployed to millions of
people. I would rather not get that phone call.

If you have any problems setting this up or your organization has
specific requirements (hardware tokens, SSO, carrier pigeons, etc.)
then please get in touch and we'll figure something out. If you're
logging in via Azure this doesn't affect you, only "local" LVFS logins
can set up 2FA themselves.

Thanks,

Richard.
