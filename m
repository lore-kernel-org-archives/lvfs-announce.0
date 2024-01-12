Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F19FF6D1BF
	for <lvfs-announce@lists.linux.dev>; Fri, 12 Jan 2024 14:07:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="VF8ewgWK"
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-67faa97b74bso11626196d6.1
        for <lvfs-announce@lists.linux.dev>; Fri, 12 Jan 2024 06:07:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1705068453; x=1705673253; darn=lists.linux.dev;
        h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
         :date:message-id:reply-to;
        bh=20oIRX6Orj0YiykJnPdS6kssMXLNYFPo04ixV8dIEBs=;
        b=VF8ewgWKkAuKV4+eDp+tXjBr2tE7rnFGZmXrx78wRELJYm2Tw4ZVrkyPm63Rvd89xh
         V/542bhdDb5l6EWP5s1UDcUdTR/r6MljofpKQ5dBIQwq7k/0FxZEOOEQJmNjLqLuIcFo
         g8f6Wp5nvI9EPT/eltTMWnAxVNwGS5k2WBIzQLblRfGVwoU8UmnHDilp9lkwNlhEWUgf
         Ty51OcscSUQs/QHglZNkHvskEFHo6AhzVUYU+ZbwWZNoB5Ew4HcvnTNc5JeiOTFW7RP3
         IUKYSq1OjL4xBabsxkvTtjcU5+nhRruEeXIukgVHhgmlNuuBXN2HOdpIrzo8s66Kn4Rq
         OPhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1705068453; x=1705673253;
        h=to:subject:message-id:date:from:mime-version:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to;
        bh=20oIRX6Orj0YiykJnPdS6kssMXLNYFPo04ixV8dIEBs=;
        b=N8h3fJ/0IJPDjdruSqTGNUJQyXb2TSYJU+Fsir7fPVjfA27RoQINvPXbPwD7fz14fs
         nnlUyTXasE7lITuxgtyvnG1/ZxZiKzVhOt8M3zv6uCoe6AAQ/6I4BJONy/G/gUlk7lNe
         G7fA7B7+KPK9q9/cmHHCtFdnS7JBJKQDaHqrVMyJzOYY8Qe2rFb4y4eSiFsPo4BLvyFG
         qkeswd/CmWOl/QNP6YW5bPJW4cvGZezqfglTeN6fxPfPJvXePcvipl6r/2+SZVKGDCNp
         SJ76nWJcWERyX9N83SAQ8dYHX8S8nwVHZeDgftI1rM7Y+gzMNApoIfhLt4+eGU8UdB6u
         0inQ==
X-Gm-Message-State: AOJu0YwP2E/bAriOloZ4Lfvr94/B1EBa1yuiZQJWQZw1oKoh9zzmSoVF
	m2isXHOpa/KyjgUrR4scW3Ajicl3Oq4EV1LuD3K55zSDfPDxlg==
X-Google-Smtp-Source: AGHT+IHcKvZtU+tFUAwfmwXhHX4Rl5CnEsOLPI4wvXXCkaqP7H1yKcfwvx5ad6t9HlE7e4hrvhvyYQqoT6gtD45A8Fs=
X-Received: by 2002:a05:6214:2387:b0:681:2faf:1c46 with SMTP id
 fw7-20020a056214238700b006812faf1c46mr1767781qvb.2.1705068453541; Fri, 12 Jan
 2024 06:07:33 -0800 (PST)
Precedence: bulk
X-Mailing-List: lvfs-announce@lists.linux.dev
List-Id: <lvfs-announce.lists.linux.dev>
List-Subscribe: <mailto:lvfs-announce+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:lvfs-announce+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Fri, 12 Jan 2024 14:07:20 +0000
Message-ID: <CAD2FfiFRa+m_L4pTXbNpBb0=Mf9vSE7OY6m36ps=rcBoYLAt1w@mail.gmail.com>
Subject: fwupd 1.4.0 is now required
To: lvfs-announce@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi all,

I've just merged the changes to the LVFS so that we refuse to supply
the firmware to fwupd versions < 1.4.5 which was released in 2020:
https://gitlab.com/fwupd/lvfs-website/-/commit/e9a0fbd20b28ae230ff283cbc0915d2ea065f161

Additionally ~1% of users using fwupd versions < 1.7.0 (released in
2021) will now be nagged to upgrade. The only branches getting
security fixes are 1.7.*, 1.8.x, 1.9x and of course main:
https://github.com/fwupd/fwupd/blob/main/SECURITY.md

For Debian, specifically this would affect Buster which is
oldoldstable and went EOL over a year ago. For RHEL-7 the workstation
product is EOL and EUS (Extended Update Support) is not available.
Nobody is testing firmware updates on these long-EOL versions, and
raising the required fwupd version allows us to delete quite a bit of
compatibility code and complexity.

Richard.
