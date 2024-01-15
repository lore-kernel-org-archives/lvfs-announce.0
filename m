Received: from mail-vs1-f42.google.com (mail-vs1-f42.google.com [209.85.217.42])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAD4F2C695
	for <lvfs-announce@lists.linux.dev>; Mon, 15 Jan 2024 10:51:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.b="jZt18Mcm"
Received: by mail-vs1-f42.google.com with SMTP id ada2fe7eead31-46736bd359bso455270137.0
        for <lvfs-announce@lists.linux.dev>; Mon, 15 Jan 2024 02:51:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20230601; t=1705315902; x=1705920702; darn=lists.linux.dev;
        h=to:subject:message-id:date:from:in-reply-to:references:mime-version
         :from:to:cc:subject:date:message-id:reply-to;
        bh=Za1r8bgC/GooaZWyXFH4Wd+SLo9YOyPnw7eOY7OS5Hs=;
        b=jZt18McmEiorqQOJO088MFNLgE6ARJJGnil40Z844Lp7XjMZq9wl3X1Y5loZuqqA3l
         nOLpC5KvP1CPfMBQzx+Jmk2vCfBqY86fR7IwTPqFiw8i20EqUnFg2USoOLb9UmH7kk5o
         h2PnaKiodx/rlzrbRYJegn8f220Bzt9bir/QC9QGx7GThdZMJsQ6B0UcWwI9FKlrLVoy
         n/o+Ck1IoRR8PiDe6u/Lmvgn6gVc5b0u14pU6ktPVH8MQuS1ILjMryg7xQ17+FN4cAap
         Qx8mEl3RZR7dVLClAgWYID3jvt96N6i9mNyirei1ISOw8ckD4gOrsbfWkbES/ywRUH4J
         s/OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1705315902; x=1705920702;
        h=to:subject:message-id:date:from:in-reply-to:references:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
        bh=Za1r8bgC/GooaZWyXFH4Wd+SLo9YOyPnw7eOY7OS5Hs=;
        b=AvKlIqruZu1ukQg1aZIr1dabnaIIIgrQG/85OTejKaSZpCNNpck4Po1LivRC6DPiQE
         zWqoTMrtjsWqc0dX0G8EBWI7w7aPNZqUjmAn7mpuNYZrBKE/iNGsflLxRG7GCxSQn5dZ
         rcU8K16+2bXiWI72XhqA1btz7LAQxGEmaZN+VvQzNvlBZshxY8RZfrA/A8ZQXpJDx42e
         NwPK61KVNzCvRJ62XL5UDOfbNwT7jkP8Q8917svzjkreQiqdHekCl7zkGF44LZv6bXFN
         XisFCparBnhE5UhrRHaIrUzb6KVHZ7nXhtHSx+5gFcz/4bUfRUBygHo5H4VakgFCjpOa
         sj6g==
X-Gm-Message-State: AOJu0YzZVqe/I2pU2F0vE9v8wkJdLrzU/+1lXDqQwwW1bzrjLYuJ+hOC
	Ybk0cezMw/Dj1oZrbbsiZgGWqdkn8GrrfcXJ7vi9um1wtvU=
X-Google-Smtp-Source: AGHT+IFTbtDTBDoMPzve+n9cV7QC3jEsdGK30Pl7/eDdXylbHKxXABkzd5oDqVtsz0wiVydDT6/gF9l1o+5nnPTIkhI=
X-Received: by 2002:a05:6102:1504:b0:467:f74a:8f25 with SMTP id
 f4-20020a056102150400b00467f74a8f25mr6062371vsv.0.1705315901958; Mon, 15 Jan
 2024 02:51:41 -0800 (PST)
Precedence: bulk
X-Mailing-List: lvfs-announce@lists.linux.dev
List-Id: <lvfs-announce.lists.linux.dev>
List-Subscribe: <mailto:lvfs-announce+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:lvfs-announce+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <CAD2FfiFRa+m_L4pTXbNpBb0=Mf9vSE7OY6m36ps=rcBoYLAt1w@mail.gmail.com>
In-Reply-To: <CAD2FfiFRa+m_L4pTXbNpBb0=Mf9vSE7OY6m36ps=rcBoYLAt1w@mail.gmail.com>
From: Richard Hughes <hughsient@gmail.com>
Date: Mon, 15 Jan 2024 10:51:30 +0000
Message-ID: <CAD2FfiGty1wtcjaRMZXaW8LAEQ_-mchOeEAtKN48kX_O_i5_NQ@mail.gmail.com>
Subject: Re: fwupd 1.4.0 is now required
To: lvfs-announce@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Fri, 12 Jan 2024 at 14:07, Richard Hughes <hughsient@gmail.com> wrote:
> I've just merged the changes to the LVFS so that we refuse to supply
> the firmware to fwupd versions < 1.4.5 which was released in 2020:

One important thing I forgot to mention is that the legacy .asc file
inside the cabinet archive is no longer being included as 1.4.5 and
newer does not use it. If you have scripts looking for the *.asc file
as a QA checklist item check you need to use "*.jcat" instead. Thanks.

Richard
