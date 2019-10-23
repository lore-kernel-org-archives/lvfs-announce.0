Return-Path: <hughsient@gmail.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=GYjJj8cKPzM5wEuLMiItFE6ZKp6bnatTZNufTHfGtTk=;
	b=r9OgI7IZK0dpbcFt8hvrgZIUqI74gSKLupwDCbDPp4TFj5+UZhimrTzB8/jqe4jZAj
	8NR2qEcPZiSqn6Wp590z2Npt1oHi841ouUfnvPU75pCGntzgGygjByYrKc3brehYPGX/
	sUf5eFIBIeWvWtClkLjQ5LZ6avDA2S6OvJniTAJ2bSElHWSe+YnmlLxqtZCMZzCp5NDT
	8ffPDlrx1OJCYKpQRKcn2siOSDbUsN7lkeFjiFoNxdBOwwk7ApaNupNAfCuxUWwSAHco
	In++IJMQ9uWvY4I8hk+srTekblgUjEd2G8yVCpqhyXRWjA/pbrgdW56Jq+CFE+c7/Cx4
	MgoQ==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Wed, 23 Oct 2019 09:27:33 +0100
Message-ID: <CAD2FfiH7FFNaz7sLe8R9WWf0U77k7cQJWxRv3bRug2bi_9vCYQ@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Subject: [Lvfs-announce] Proposal to drop UEFI UX Capsule generation in fwupd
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

Hi,

We're considering dropping the UX capsule support in fwupd. None of
the OEMs seem to be using it, and nobody has told me they're planning
to support it. Dropping the code would reduce the fwupd plugin
complexity quite a bit and so a proposal has been put forward to stop
doing something that nothing seems to be using. If you're using the UX
capsule, or am planning to use it, please reply to me privately
off-list. Thanks.

Richard.
