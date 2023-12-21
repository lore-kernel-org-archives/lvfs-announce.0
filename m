Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 115DF7318F
	for <lvfs-announce@lists.linuxfoundation.org>; Thu, 21 Dec 2023 20:24:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.b="HxUWB8eD"
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6BD3283CE4
	for <lvfs-announce@lists.linuxfoundation.org>; Thu, 21 Dec 2023 20:24:18 +0000 (UTC)
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp1.osuosl.org 6BD3283CE4
Authentication-Results: smtp1.osuosl.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=HxUWB8eD
X-Virus-Scanned: amavisd-new at osuosl.org
X-Spam-Flag: NO
X-Spam-Score: -2.101
X-Spam-Level:
Received: from smtp1.osuosl.org ([127.0.0.1])
	by localhost (smtp1.osuosl.org [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id gLfxaYk2g69I
	for <lvfs-announce@lists.linuxfoundation.org>;
	Thu, 21 Dec 2023 20:24:17 +0000 (UTC)
Received: from mail-vs1-xe32.google.com (mail-vs1-xe32.google.com [IPv6:2607:f8b0:4864:20::e32])
	by smtp1.osuosl.org (Postfix) with ESMTPS id 8F85083CD7
	for <lvfs-announce@lists.linuxfoundation.org>; Thu, 21 Dec 2023 20:24:17 +0000 (UTC)
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp1.osuosl.org 8F85083CD7
Received: by mail-vs1-xe32.google.com with SMTP id ada2fe7eead31-46699fec18fso235646137.1
        for <lvfs-announce@lists.linuxfoundation.org>; Thu, 21 Dec 2023 12:24:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1703190256; x=1703795056; darn=lists.linuxfoundation.org;
        h=to:subject:message-id:date:from:in-reply-to:references:mime-version
         :from:to:cc:subject:date:message-id:reply-to;
        bh=RkEeVWTJVetGC2c4Fp+TwCHYMpMhhC7MtjcKwAzPZ7c=;
        b=HxUWB8eDhsJTkNnBqoswz4hSHFf1iUex9xGhiu3pAtPxjZ89c+ga5ZiVx1PC3Xh2st
         UePrQjrmlTUxj1+DVFw6wabQ5hp9EBtaEPlvm72ZYFd/T3ZKyXBM+9xPWvde9qaPv57F
         ppr65SmSgPA4z0y1/ZVU8ulRiXLGQxC6FUboU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20230601; t=1703190256; x=1703795056;
        h=to:subject:message-id:date:from:in-reply-to:references:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
        bh=RkEeVWTJVetGC2c4Fp+TwCHYMpMhhC7MtjcKwAzPZ7c=;
        b=I0nHgsRTJNUpFfDUWEOYbUV8Jk5EZezpFcvQVIK+jobGVkkDh0PCaDr6yMXxXbsghF
         tHxyX1Sq4obcbs56kmfE0oS6sy2IvM6qCgtcDzXK6S9no+MvZIlmALsL6P1Pk+7jP88Q
         aBW4c3OwvIDOrWZ0NMI+VvX2rfqlLyT1Z/uZWCpROtb3Hr0JjSZ1Husxi4LoSmrg8jrI
         kJVAVr31jgpqHMQpMkYe/qkO8xTc0FXl1u/Lvy0gPxh0ROE1UTVy38HdoDvUUbUbT0Am
         WhqO7eesfiCPiDsdBdimKkFDZAbeO+xaSs1vYl0yJyZTG9BIyljbLgwCwb/tAQ3CuY8V
         W/Ww==
X-Gm-Message-State: AOJu0YzJ+WfsI1dDKZ44GilOrsZuf9vOCEoOhffELOArk5AYE34iCbnl
	iVNZnZaS/p7jaPQzthREbDI+Rz76YhSuCvSQ6qcn2xjL1X5HpvkH7fpAFIiSZuI=
X-Google-Smtp-Source: AGHT+IEZywJEW9OQO1Hq70VYx57Pb3j/B1WsbFHXbgxiD4l8AEAuUZQOg9kaXg1+l05owkVs8OVBh2JtAMBYn68PeIs=
X-Received: by 2002:a05:6102:f07:b0:466:8e0a:c9c5 with SMTP id
 v7-20020a0561020f0700b004668e0ac9c5mr182459vss.7.1703190255425; Thu, 21 Dec
 2023 12:24:15 -0800 (PST)
Precedence: bulk
X-Mailing-List: lvfs-announce@lists.linux.dev
List-Id: <lvfs-announce.lists.linux.dev>
List-Subscribe: <mailto:lvfs-announce+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:lvfs-announce+unsubscribe@lists.linux.dev>
MIME-Version: 1.0
References: <20231218-scrupulous-handsome-gibbon-fed8cb@lemur>
In-Reply-To: <20231218-scrupulous-handsome-gibbon-fed8cb@lemur>
From: Konstantin Ryabitsev <konstantin@linuxfoundation.org>
Date: Thu, 21 Dec 2023 15:24:04 -0500
Message-ID: <CAMwyc-TG3qQ1dgAeshMfO-e--vp=7uMJWD3og2BWcRSxXzdxtQ@mail.gmail.com>
Subject: Re: PSA: this list is moving to lists.linux.dev (no action requried)
To: lvfs-announce@lists.linuxfoundation.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 18 Dec 2023 at 17:58, Konstantin Ryabitsev
<konstantin@linuxfoundation.org> wrote:
> The mailman-2 system running on lists.linuxfoundation.org is being
> decommissioned, so all lists currently hosted there will be found new homes.
>
> This Thursday, December 21, at 11AM PST (19:00 UTC), this list will be migrated
> to live on lists.linux.dev, but the impact of this move should be minor:
>
> 1. The new canonical list address will be lvfs-announce@lists.linux.dev.
>
> 2. *The old address will continue to work* for the foreseeable future, so any
>    existing conversations can continue and any new messages sent to the old
>    list address will be properly delivered to all subscribers.
>
> 3. All members will be automatically subscribed to the new list, so no action
>    is required on anyone's part to keep receiving list mail.
>
> 4. The list will be archived on https://lore.kernel.org/lvfs-announce/ with
>    all prior archives automatically imported.
>
> 5. The List-ID header will change, regardless to which address the message is
>    sent:
>
>    before: List-Id: <lvfs-announce.lists.linuxfoundation.org>
>     after: List-Id: <lvfs-announce.lists.linux.dev>
>
>    You will need to update your filtering rules if you filter based on the
>    contents of that header (on or after the migration date).
>
> 6. The mailman footer will no longer be added to message bodies and the
>    subject will no longer be modified to insert [Lvfs-announce] (because this
>    violates DMARC).
>
> 7. Subscribing and unsubscribing will be done using the mlmmj supported
>    commands, documented at https://subspace.kernel.org/subscribing.html
>
> Please let me know if you have any questions or concerns. I will follow up
> on Thursday after the migration has been completed.

Hello:

This work is completed and this message acts as a test to ensure that
everything is working properly. The archives will be moved later
today.

Best regards,
Konstantin
