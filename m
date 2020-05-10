Return-Path: <hughsient@gmail.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:from:date:message-id:subject:to;
 bh=8SSvinWu9B2m4+DpMZDEbuOScRrxD9+NsfwdStV1u1Y=;
 b=OXqj5Qa15iXvCUAsDujCg60Tem7qGim3m1a/MG/OeIVzOOfbXMXgdOdM15xi2DS8Kt
 uerzt/5J4z7IJrh9t+h3ViZ3uXtaoca5mHIo6pl/Yh8gKxq3vMjS4ybibz/6cAeo1RX+
 dNQSM9+2qVimpqiOU1HuboFFD0UvOiUV+jCZzaFCfHJTQIh6RdkEQIhPev/me5c6EIuN
 PsA3Nh+6pRZ3r38dX6SourlGfhijG8pBVa3vjPJQUV6LA5BwBn5yosur1Crei/q5qj85
 ezUm3ZVR2zNaARCBQ/loVwHTO19DT9a/qRs92GKhGsybNy4dw3RNnlAyehlY9Q8kBh1p
 Ngmg==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Sun, 10 May 2020 21:14:20 +0100
Message-ID: <CAD2FfiGT5V86EBS5_mz603X0_OTYnNhcaQ0dcYp2hBznUsP+8g@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Subject: [Lvfs-announce] New GDPR account compliance requirements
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

Users with an LVFS account will now have to log in at least once per
year to keep their account active. If this affects you then a
notification will be sent via email on Monday. If you have not used
the LVFS in the last year you will need to log into the LVFS within
the next 6 weeks to keep your account from being automatically
disabled. If you have used the LVFS within the last year no action is
required.

We've made this small change on the LVFS primarily for GDPR compliance
reasons, but also because it makes the LVFS more secure by not having
accounts left active for users long moved to other companies. User
names and display names can also be considered "PII" and we can't
store them indefinitely without consequence. Disabled users cannot
login and will have their display name set to "Disabled User" but they
are *not* removed from the database, and any firmware uploaded by them
is also *not* deleted. Disabled user accounts can be re-enabled by the
LVFS administrator, or a new user can just be created with the
original user email address by a vendor manager.

As a reminder, as a vendor manager on the LVFS it is your
responsibility to disable users when people leave the group
responsible for uploading firmware. When users leave your company it
should be part of standard procedure to also deactivate their LVFS
account if you are also not using Azure AD for LVFS login.

Any questions welcome off list, thanks.

Richard.
