Return-Path: <konstantin@linuxfoundation.org>
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp4.osuosl.org 8C491405C4
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp4.osuosl.org 836A6404B6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=linuxfoundation.org;
 s=korg; t=1702940300;
 bh=JNLspR2cTHTt3A9oIvNHh+PCPfVTduguYcneCcqBDBQ=;
 h=Date:From:To:Subject:From;
 b=FubkNWEqq/L/f9uRD2rsxk+hfcJdOFdwIzEgJWO3Vem22eftYld8yi1vhQV8RUN+Q
 vkAd13pqkL2V0YiB3UElD43au/byh+XrAuv+KrNA1ZcbFo1wcGXrv0JcagYa/td+7T
 PNF9dAPSpLIRbzBd2TtYbWezdRonmVjRIQJ/TR4k=
Date: Mon, 18 Dec 2023 17:58:18 -0500
From: Konstantin Ryabitsev <konstantin@linuxfoundation.org>
Message-ID: <20231218-scrupulous-handsome-gibbon-fed8cb@lemur>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Subject: [Lvfs-announce] PSA: this list is moving to lists.linux.dev (no
	action requried)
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


Hello, all:

The mailman-2 system running on lists.linuxfoundation.org is being
decommissioned, so all lists currently hosted there will be found new homes.

This Thursday, December 21, at 11AM PST (19:00 UTC), this list will be migrated
to live on lists.linux.dev, but the impact of this move should be minor:

1. The new canonical list address will be lvfs-announce@lists.linux.dev.

2. *The old address will continue to work* for the foreseeable future, so any
   existing conversations can continue and any new messages sent to the old
   list address will be properly delivered to all subscribers.

3. All members will be automatically subscribed to the new list, so no action
   is required on anyone's part to keep receiving list mail.

4. The list will be archived on https://lore.kernel.org/lvfs-announce/ with
   all prior archives automatically imported.

5. The List-ID header will change, regardless to which address the message is
   sent:

   before: List-Id: <lvfs-announce.lists.linuxfoundation.org>
    after: List-Id: <lvfs-announce.lists.linux.dev>

   You will need to update your filtering rules if you filter based on the
   contents of that header (on or after the migration date).

6. The mailman footer will no longer be added to message bodies and the
   subject will no longer be modified to insert [Lvfs-announce] (because this
   violates DMARC).

7. Subscribing and unsubscribing will be done using the mlmmj supported
   commands, documented at https://subspace.kernel.org/subscribing.html

Please let me know if you have any questions or concerns. I will follow up
on Thursday after the migration has been completed.

Best regards,
-K
