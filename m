Return-Path: <hughsient@gmail.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to
	:content-transfer-encoding;
	bh=Gs5SNis9nOJ1WUfkTguXbL+CxykLOYPL/XW5s5Qk9As=;
	b=k5ekUAJzLEJaRACq9INPR96PpuLKAbW6xc2yljfELt4lD75unIXlt3ZJ6+hd8NpVqt
	rtnteBPDFseLSXMi79Uh2lOipt2kYTHWrYYQ0qRzMpmH1vdLR5Jxv+NjDEaDRv5ysc94
	V6rW0tCgIMYUWcLMEjif3Ag/0CL83EE0zZ9/eNR/ZsQnbg+0+1e3EIzn7BatWNqeIYA3
	cUnrHZ2taLwagsoD0wCxjTyEgpMJAYF/7uSkYTqV9ksFgc1b7rXxooGIW/Q6AjcXruu4
	+j1SX7DQwpco+Ix1YcUR/fFq1z+ty+6by+U6jyPdV2hRtAP4PRSY1G7ThaXjwZrcfgJ8
	Ph7w==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Tue, 10 Sep 2019 11:23:45 +0100
Message-ID: <CAD2FfiHeNq2_ZLXnzfQBo5uqYb4P6zU7Q49e7NyD3Qdyk-dv+w@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Subject: [Lvfs-announce] New functionality for managing ODM and OEM
	relationships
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

The LVFS previously had lots of hardcoded assumptions that the ODM
uploads the firmware, performs some testing in embargo and then
transfers ownership to the OEM which add update details, and moved the
firmware to testing and stable. This doesn=E2=80=99t match reality for a
number of large vendors on the LVFS (for example, where the ODM
manages all parts of the update flow), and so we need to provide
something more flexible. There is also the problem where sometimes the
ODM was being =E2=80=9Ccredited=E2=80=9D with the firmware upload, when we =
really
don=E2=80=99t want to leak out the ODM=E2=86=92OEM relationship even accide=
ntally.

To do this I=E2=80=99ve changed slightly how we assign the firmware on uplo=
ad.
Each OEM has a set of AppStream prefixes that match the <id> values
uploaded to the LVFS. The idea is that, for instance, Compal would
never own firmware with com.dell.* and only the Dell account can do
that. This would stop the ODM accidentally owning firmware that should
be credited to the OEM.

The user who uploaded the firmware is part of a vendor group, and this
is how we get the ODM vendor information. If an affiliation has been
defined between the OEM and ODM then the ODM can manage the firmware
on the LVFS. We can now define what =E2=80=9Cmanage=E2=80=9D means, with th=
e most
simple permissions being =E2=80=9Cjust view=E2=80=9D and the most complete =
permissions
being =E2=80=9Cview, modify, delete, move to testing, move to stable, etc=
=E2=80=9D.

For all the vendors on the LVFS I have assigned vendor prefixes based
upon existing values uploaded, and for vendors with no uploaded
firmware a prefixed based on the reverse DNS of the OEM homepage has
been used. For instance, the Dell account now has =E2=80=98com.dell=E2=80=
=99 assigned.
OEMs can have multiple vendor prefixes assigned where required, and
the vendor prefix doesn=E2=80=99t have to match the domain name in every ca=
se.

There are a lot of existing ODM<->OEM vendor relationships on the
LVFS. I=E2=80=99ve converted the existing relationships to be a safe subset=
 of
the existing permissions on the affiliate relationship. For vendors
who are currently managing the end-to-end flow the OEM vendor manager
will need to add extra allowed actions for the ODM. You may need to
ask your OEM vendor manager to do this, or me.

I=E2=80=99m aware this subtly changes the way some ODMs are using the LVFS
right now, and I=E2=80=99m happy to help both OEMs and ODMs choose actions
that reflect the current business relationship. There might be
firmware files that I=E2=80=99ve not fixed, or where affiliations need to b=
e
added or modified, and please email me if you=E2=80=99re suddenly unable to=
 do
an action that you expected to be able to do. I think I've chosen the
right settings for each existing affiliate.

Existing firmware in testing and stable isn=E2=80=99t affected by the new
rules, and this will only affect new firmware. I have changed the
assigned vendor for firmware currently in the stable remotes to become
the OEM vendor. I=E2=80=99m confident the new functionality will allow us t=
o
grow the LVFS even further and be more flexible as new OEMs and ODMs
join.

Richard.
