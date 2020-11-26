Return-Path: <hughsient@gmail.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:from:date:message-id:subject:to;
 bh=/6s13YZo/htwz8F9ISmYoLTfmq67ah1y+ZMKbb3eLNs=;
 b=K87lzEVU7mfCAAJgsMdRVcW5WvO9EPF/TgvfGpRS8AO/JlANDR8EhfyMmwoGYFcUqV
 FPowFHHLg/pqqXgY6TCXX0iz00OIDK3Yu4bTCCZjp3BXPDStgEDI9+UjkabnauNZo7ks
 KIDDiLf/m3hRAZOjG4kYwwK+WXbSUTnS1bpgkBUSx0X8wZLw+mYoViqi7oim5Ly8YMxp
 1zap+YZ3nXuyGw/Oh2vlC28FFYrIy6G9Og1X20C/9dnY6LTLIXH0Hs80RwRAqiH0JTcK
 viLmfhegDmjvwcfu0dcx79d+kkWrTLJKvmNZspjEAafg0725iz+3hTw4ehqhS6Ep76/A
 HZeA==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Thu, 26 Nov 2020 16:20:51 +0000
Message-ID: <CAD2FfiFeJv4TaDmbR9B7M+sUBDVToxn61_AyKtcgi4_D6RzsQg@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Subject: [Lvfs-announce] Back up and running
List-Id: Linux Vendor Firmware Service updates about downtimes and new app
 features <lvfs-announce.lists.linuxfoundation.org>
List-Unsubscribe: <https://lists.linuxfoundation.org/mailman/options/lvfs-announce>, 
 <mailto:lvfs-announce-request@lists.linuxfoundation.org?subject=unsubscribe>
List-Archive: <http://lists.linuxfoundation.org/pipermail/lvfs-announce/>
List-Post: <mailto:lvfs-announce@lists.linuxfoundation.org>
List-Help: <mailto:lvfs-announce-request@lists.linuxfoundation.org?subject=help>
List-Subscribe: <https://lists.linuxfoundation.org/mailman/listinfo/lvfs-announce>, 
 <mailto:lvfs-announce-request@lists.linuxfoundation.org?subject=subscribe>
To: lvfs-announce@lists.linuxfoundation.org

Hi all,

I know some of you have been frustrated by recent LVFS instability in
recent days, and for that I apologise. Two issues were identified and
both were fixed today. One was dealing with a socket timeout between
the load balancer and the webapp and another was dealing with how
asynchronous threads were not being used correctly. As you can
appreciate neither were trivial to track down and debug. We didn't see
this on the old instance as we used nginx as a proxy which masked the
problem, and didn't identify this during pre-go-live testing as it
only happens when the server is serving a huge number of slow clients
rather than a synthetic test benchmark.

If anyone gets any further 502 or 503 errors from the webapp please
let me know, but fingers crossed it all seems to be working as I hoped
it would.

Many thanks to the sysadmin team at the Linux Foundation, especially
DW who put in the long hours putting all the pieces together so that I
could do a quick code fix.

Richard.
