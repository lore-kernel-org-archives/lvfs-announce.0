Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1016D50280
	for <lvfs-announce@lists.linux.dev>; Mon, 22 Apr 2024 10:09:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.client-ip=209.85.161.50
ARC-Seal:i=1; a=rsa-sha256; d=subspace.kernel.org; s=arc-20240116;
	t=1713780593; cv=none; b=XX5EiHucW7LaZld8FNOLDT87jXKs28NCul0SXmHvbuwxn2bdl3lV5cUVlIrytcJNUSnL6PF/yQ2H1cWQN4sL9xwN4Dz8+OTJQcQlSwRv5Pk9FfNbI00ZGaaFdXZGkijRnRvG3A+cyN1j4aOcdce+aPJicXQQsKuwyii5QBWWBMQ=
ARC-Message-Signature:i=1; a=rsa-sha256; d=subspace.kernel.org;
	s=arc-20240116; t=1713780593; c=relaxed/simple;
	bh=ar26kzC/qR0K8uUpMr1aQeQ2QWIHlbCw5ftjdatIlBw=;
	h=MIME-Version:From:Date:Message-ID:Subject:To:Content-Type; b=ZcCFXwqM+cHIeNBvIGF7s7ZIM7WCl0sFJBsbNuug3ylgrAP+K2mv6prkky2HM9bkQ457WkdHx59rFxqHdTle0qrkHrVTPe0eO1p4a1LWjGJexhEvV64BSw8GpejimA6cCNEPS82Y9XRfA6ZnGEkFq2Jm64C1oJDgesy6fFAdSx8=
ARC-Authentication-Results:i=1; smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com; spf=pass smtp.mailfrom=gmail.com; dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b=GkhTNu8b; arc=none smtp.client-ip=209.85.161.50
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="GkhTNu8b"
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-5aca32d3f78so817870eaf.1
        for <lvfs-announce@lists.linux.dev>; Mon, 22 Apr 2024 03:09:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1713780590; x=1714385390; darn=lists.linux.dev;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :mime-version:from:to:cc:subject:date:message-id:reply-to;
        bh=ar26kzC/qR0K8uUpMr1aQeQ2QWIHlbCw5ftjdatIlBw=;
        b=GkhTNu8byYvS8wmLjYIf453JfYn0bCwwOuvTR8LTfduPS1gRkfzSEYPj1sFubWu/2T
         z+SCsweXRNnQ+SOavmCFnuUjS9ggZ2v6p9Oj/EkA0Q7NwnzIGXY3yOlDHV442RySc+6K
         M+jOHMZ5UgwtnoX6aLVmHKYZTFKGHdr7ob3ZKPKW+pgrG79CUaHmN3pDNAcuPDqAsgUg
         2yFP6adOjndh4sYXUAtli0S6T08AgnqvPSJud711I3PRjtJoSRSLll5GJp0Q/7aK13CU
         fcE+qRJw+RA1GZ8yqj76l86BQQffuM0nzpVZWrNkAqZug5a7GDby0zcvCsGp9EJUbtmH
         wTUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1713780590; x=1714385390;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to;
        bh=ar26kzC/qR0K8uUpMr1aQeQ2QWIHlbCw5ftjdatIlBw=;
        b=NQ5mJ9wXeL1xs3VBo4bb54vpC78F0U7N5nL4EtqpF+230Kt8OZUn7ggNuSXJZCLzn7
         v3mGDcjATyGXP5b/q4LM5stpcOyBPoVLb/O4th6TEixl7l0ZthmphxamlKIFFz5LobMi
         2WJKPR+SmCSI0cBk2gJndHp+uea3aCfHxc8CQYqumlwdxihHmGHj8alpFCUOYtHpfWZd
         RQt3Wqt4AzVKizJN16mCzrotTt3r8AGQOzoiZxc8AWCvTTVUjbahT2gFpSWsFAjd5O9f
         EuJsLHD8f9gN4GK4fO1eitExBKi8EtW9sDFNgem+N6EgD1/rdj/daHOqUdCDhjJxPfjs
         2ttQ==
X-Gm-Message-State: AOJu0Yyb+9eDpuzdZidzwH7zkUrERMulltUHbCg6uKULFfE1i6OSv+9w
	ikefMCAvEDRNOqkRFYCbshYv7T5bqO9lD/AZlPifj+ktiYqaTXdBH4Eu+O2TtiEF3S/p1LAz2Xl
	Mvd92XC/2hdnltEeTCTjpmloJxPWsEy85hHE=
X-Google-Smtp-Source: AGHT+IHEHC6ajQgTktQJZ8zUHjaBTHjqd3tMLxdi4HxQhwuXJ2UkKSMe8vjgflj/bWFgKx/O7nVLx+AURUYLHDoUzgA=
X-Received: by 2002:a05:6358:70b:b0:186:54b2:4141 with SMTP id
 e11-20020a056358070b00b0018654b24141mr10927867rwj.1.1713780590292; Mon, 22
 Apr 2024 03:09:50 -0700 (PDT)
Precedence: bulk
X-Mailing-List: lvfs-announce@lists.linux.dev
List-Id: <lvfs-announce.lists.linux.dev>
List-Subscribe: <mailto:lvfs-announce+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:lvfs-announce+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Mon, 22 Apr 2024 11:09:38 +0100
Message-ID: <CAD2FfiGy4z1Ld5Ym0VCZyRe=z5dtUdg47q30V+GyifhhD-TeLg@mail.gmail.com>
Subject: Firmwares with multiple payload licenses
To: lvfs-announce@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi all,

I=E2=80=99ve just merged a new feature to the LVFS which allows the firmwar=
e
uploader to indicate that the payload is under more than one license.
One example here would be when a GPLv2+ boot-loader is bundled up with
a proprietary payload and where the OEM legal team say both licenses
need to be indicated on the device project page.

Multiple licenses can be specified in a deliberately-reduced SPDX
grammar in the XML metainfo file =E2=80=93 so no OR clauses or brackets =E2=
=80=93 on
the logic we want to make this as simple as possible for clients
consuming the metadata. Valid examples:

* <project_license>LicenseRef-proprietary</project_license>
* <project_license>LicenseRef-proprietary AND MIT</project_license>
* <project_license>GPL-2.0+</project_license>
* <project_license>GPL-2.0+ AND MIT AND LicenseRef-proprietary</project_lic=
ense>

Invalid examples (that will not be parsed correctly):

* <project_license>GPL-2.0+ OR MIT</project_license>
* <project_license>(GPL-2.0+ AND MIT) OR
LicenseRef-proprietary</project_license>

In most cases no action is needed as most vendors are using
=E2=80=9CLicenseRef-proprietary=E2=80=9D (or its alias, =E2=80=9CProprietar=
y=E2=80=9D).

The only user-visible change for LVFS users is the disappearance of
the =E2=80=9CProject License=E2=80=9D dropdown in the =E2=80=9CComponent De=
tails=E2=80=9D section and
the appearance of a =E2=80=9CLicense=E2=80=9D tab in the component navbar. =
As QA users
do not typically change the license of the uploaded archive, no real
action is required, and this is just an advisory email about the UI
change.

Questions and concerns welcome, either on lvfs-general or by private
email. Thanks!

Richard.
