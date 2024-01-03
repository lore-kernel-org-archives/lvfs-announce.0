Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E94821B26C
	for <lvfs-announce@lists.linux.dev>; Wed,  3 Jan 2024 15:25:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="Myy/O8NJ"
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-680b191d6bfso5955376d6.1
        for <lvfs-announce@lists.linux.dev>; Wed, 03 Jan 2024 07:25:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1704295543; x=1704900343; darn=lists.linux.dev;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :mime-version:from:to:cc:subject:date:message-id:reply-to;
        bh=CKpaWU+aZLxZTFXUjVHlcUWiM+pyC3nSym2bhfCXGzw=;
        b=Myy/O8NJVMQqNT6VvzC/CJKFZ+RsTexQgNb3StUzKnrIQNnqa++apwQACyVHiY2ppI
         fEXt8dYpZAi595z6lw9hat7sgHTZGMMZKSIpwMkyAeAB+mlr0QS2riEpBxOV34oA+8Qd
         syOkQPLVzFPnWEzVuzOgX6DJSMUgFHZG3evP14O2UlGWOFfU+IOsd6yBd9usSIZBYwbn
         ZC6+TggUOOLUgCzF/a46w149GTUIhHyI5oMNfqy6e2Qc0jWGK5A0P69eyxW7wQdJOfSP
         rWn/i5uy3QKXOIr42igS8JvBOGPIRiShvpBbLzaV5Xt/+FpAwcfpgLhHaolHGR1u9k+0
         f0oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1704295543; x=1704900343;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to;
        bh=CKpaWU+aZLxZTFXUjVHlcUWiM+pyC3nSym2bhfCXGzw=;
        b=gKKkxi4bVzvIAovWMx0Omf8wpPMqTdFJm8KmqHY+e8naBRVgkKxhzVqZvsL7a7P6hW
         hSzy3msPzL4QTJH9CCBnYo6GgPsgLxGUhhN91XBvTvHQ73yKFXeQj6TgLNO2S+90XWfw
         XhVtWfl620dmWULlXEiBU/KEhiF6EEy+n9X3xSwNkPHOQ7W62UCjj2jRJvS1HmmkSofK
         SB0doywPTCHpBx3PxbQ81HK/tWwrO57a0aXo2eD4C4zzov3tRgNwK37X4QRJDqm8QzHU
         NUyR3MviOFMKHNT1vl+8y+UTtRy1TX+PbjwOxYg6KM3/pf25vl3sagbHGKe6dSXEzb7p
         qUUQ==
X-Gm-Message-State: AOJu0YygkALwD4GGcy9upbSU1IkOn18t4ZSetsJKxhajU+iQEIN4uR3Q
	SrePQjE7+DseoN0D69/GdECPO1xjO9FN3YxDE51psJ8fQoA0Vg==
X-Google-Smtp-Source: AGHT+IGAoQkkwn35pP8Ma+RNoEV/fCx4PfWismCj1k6sq7d1643EPPVlYlpcn3FPKbJGB3Aa1/NLnroHU9FKuBRm4mw=
X-Received: by 2002:a05:6214:48d:b0:680:b1b8:9a8c with SMTP id
 pt13-20020a056214048d00b00680b1b89a8cmr9973073qvb.4.1704295543282; Wed, 03
 Jan 2024 07:25:43 -0800 (PST)
Precedence: bulk
X-Mailing-List: lvfs-announce@lists.linux.dev
List-Id: <lvfs-announce.lists.linux.dev>
List-Subscribe: <mailto:lvfs-announce+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:lvfs-announce+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Wed, 3 Jan 2024 15:25:30 +0000
Message-ID: <CAD2FfiGxP6SB2kA-Bg=hAEKzKOYmFQTuZOJjpcp7JLiPJ_jrnA@mail.gmail.com>
Subject: Offline Reports
To: lvfs-announce@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi all,

I've just merged code to fwupd and deployed a new version of the LVFS
that allows generating and uploading a detached test report that can
be used when the test machine has no public internet connection.

When fwupd >=3D 1.9.11 is installed, the offline user can do:

    $ fwupdmgr install filename.cab
    =E2=80=A6reboot=E2=80=A6
    $ fwupdmgr report-export --sign
    $ cp *.fwupdreport /media/YOUR_USBDISK/

Then on a different [internet-connected] machine, log into the LVFS,
navigate to the specific firmware page and click the *Reports* tab.
From there the ``/media/YOUR_USBDISK/*.fwupdreport`` files can be
uploaded.

There's more details and a screenshot here:
https://lvfs.readthedocs.io/en/latest/testing.html#offline-reports

It may be some time before some distros update to the
recently-released 1.9.11 version, but if it helps it's already
available for Fedora 39:
https://bodhi.fedoraproject.org/updates/FEDORA-2024-237c69f13e

No action required, but I figured it might be helpful to some of you
struggling with the signed fwupd report requirement.

Richard
