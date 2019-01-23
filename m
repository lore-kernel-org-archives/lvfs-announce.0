Return-Path: <hughsient@gmail.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=NLqRfItiQKbb5Lu15nUk0qCMeUXhHgQIhz41c9jLHko=;
	b=pvBp7Fphd0T9S7NNcyqUIILkLa+MTeTZyaYANegCcXjl3XoH4xvN6j/m5Z8qbNdJ6m
	dXVmQeg5jQtZTWCU2+ldbD3W0a73y2bjJ8IodPfZGFEVzRVtCQaFn/HEUQe51F0fHdOf
	yIWQNeazsLJ2Ite2B33mfR3BjFy9tYVLgMjDLK12E2mo9WwuMZI1Gz0jMSNa6bu2YEub
	jQUuu0Tc4tiBJ4oxZ5wDQDjbp0VUacQhIFHOvCe8OpStaDfEpoxE7NNfNFJZeLrogi41
	vtQJE+F4XuxtSl4HyJZPkKuhuCJa6l6QCkTMN7Nz16xf3CYaobYoRmv33B8LOG0vqyXH
	h8Ew==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Wed, 23 Jan 2019 15:36:36 +0000
Message-ID: <CAD2FfiG-rTUTWQ_uxNX2Rr1YTb=KC=d0h9Xp4a2yXyvqofmc6w@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Subject: [Lvfs-announce] New security enhancements on the LVFS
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

I've just deployed two security enhancements to the LVFS. It's
important to note that is is *proactive* in response to suggestions
from OEMs, and there has not been any security issue with the service.

* All passwords will be upgraded to a modern PBKDF2, in our case using
SHA256. By logging in to the LVFS your password is automatically
upgraded and no manual action is required. Any user accounts that have
not been used by this time next year will be sent an email to remind
them.

* Local users can now optionally secure their accounts using two
factor authentication, in our case using OTP. Users can opt-in to 2FA
in the usual "Profile" menu once logged in to the LVFS. In the profile
section you can test your OTP PIN before enabling it for your account.
Two factor authentication is considered a very good way of securing
your user account and it probably a very good idea for administrator,
manager and QA user access levels. Although 2FA isn't required for all
account types at the moment, in the future we might tighten the
security policy a little bit when we know it's all working for
everybody.

As a consequence of these changes, the login dialog for the LVFS now
looks a little different. All the same buttons are there (forgot
password etc) but now the login process is a 2-step process rather
than a single process. For vendors using OAuth, nothing much changes,
and if required 2FA should be enabled by your domain administrator
rather than enabled on the LVFS.

If anyone has any problems, please let me know.

Richard.
