Return-Path: <hughsient@gmail.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=nmBoamPfvLKdMkX9T9sC+7A+fI6MIZu7/StlfpIdgU4=;
	b=hCIsNdIBn08jM16g4vPtl2AgIPU+Y1thfYe/ULA9Dqnt1CtoADUziei1PoKOuzADfx
	jChoN9G7+E0WhQfSdhylq4jBF3KcC2qQoGta6SdWt0fiN7BTiWO66JgqB6fZx2g2ldZl
	Ct/2SKvxpwY9IKqBCs96VAY6yLTyqkyIRpOphajVAJpd2Tjx6poaV+mZoD+Wez4HF858
	JUZFfLQcPHyyQg8nkPyEvwo9j1WitWFuVv6BIpZgzbHBxMsnSk0zsnOjSu57GmPz9Iqn
	AFIGBkgroZeiAz3HDiyRlwNNuJmTuDhZsn0oYnkhEK02Qq8p81ysX6+XJOdLwcTrNpTx
	l49g==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Tue, 17 Sep 2019 14:02:09 +0100
Message-ID: <CAD2FfiFRHDBV6mEseXzz=U8qd3W3viNYg032uq9SYL5297FKtQ@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Subject: [Lvfs-announce] Changes in remote regeneration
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

At the moment we run the cron job to run every 30 minutes to
regenerate the metadata in each remote. The logic here was that we
don't want to "churn" the CDN every few minutes if there's lots of
firmware being promoted by many different vendors. This doesn't work
very well for some people; 30 minutes is too long for ODMs to wait to
see firmware in the embargo remotes, and 30 minutes is too short to
avoid doing lots CDN flushes each day.

From this afternoon, the cron job to regenerate embargo remotes will
be dropped to every 5 minutes, and increased for testing and stable to
4 hours. I'm happy to answer any questions, but this should be a
fairly uncontroversial change (and most welcome) for most people.

Richard.
