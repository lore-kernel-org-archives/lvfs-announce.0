Return-Path: <hughsient@gmail.com>
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp2.osuosl.org BC82340114
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp2.osuosl.org ECCCE4002B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1695299072; x=1695903872;
 darn=lists.linuxfoundation.org; 
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=hBzkcC5YOxX9EinsSBpTigy+ebFdE96EjdRwWrK/3vE=;
 b=LDCjn09d2j+zoCeFYws4lz2cfgpzKQequnkbwwuPohVv6XGsprzkwXlDTUm2uIrlNu
 vtZIRznpLjD2Qi9JJSAi+MgpEuHiUcI4kNi5PgfLiSxRzoAjNRpS85U3l+GnF7ABM1Jh
 Rel7CnH9Gt5XqCOhDElwqhdcSU2rU5fAnJ5zCIKZkFX43uRCF+5LUSK70pR0WQ0koee3
 y/8DkrFZi+6auMCKLkJ28VQ2DsggPTB02/3kF6eVp+pH0WBIU1H30pP1nxKgZaiL0rlb
 A+cO90TVhsiDCmw3oR7PDUlnfLosPjbil+eP+iuIW7PB7XPJ8ERiDMcdTm+GkSxv7uTb
 XhTw==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Thu, 21 Sep 2023 13:24:19 +0100
Message-ID: <CAD2FfiGiW6q7q31bjD+sxNjMju7QdXyc_PyVsFZ9jt8u0aGEtw@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Subject: [Lvfs-announce] LVFS::DeviceFlags for no HDMI/DP update failure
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

We've recently had a bug reported to fwupd which told us that [on some
hardware], the UEFI UpdateCapsule process would fail because there is
no HDMI/DP display attached. I've added some code in
https://github.com/fwupd/fwupd/commit/a71d595759717516a197c9fde918e2686eeae148
which adds this check, but it will require firmware to "opt-in" to
this new requirement. If a firmware opts-in then the user will be
warned *before* the update is scheduled that a display must be
connected to continue -- which is a much better user experience than
failing after the user has rebooted to deploy the update.

To use this, the metainfo device flag can be populated from the
firmware metadata:

  <custom>
    <value key="LVFS::DeviceFlags">display-required</value>
  </custom>

It can also be added on the LVFS website for existing firmware using
the "Update" tab of the specific firmware "Component". The flag is
used for all versions matching the specific AppStream ID, and so only
one stable firmware needs to be modified.

If anybody has any concerns or questions, please let me know offlist. Thanks,

Richard.
