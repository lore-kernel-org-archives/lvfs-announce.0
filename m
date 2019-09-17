Return-Path: <hughsient@gmail.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=qtA5TCjuwLpU+R6ZNy1M63kLCTHbrTM+R+KArh1lQRk=;
	b=R0PO9EH+KroFJOZbN6gXRCkXgRZJZRmvLaQEukGeJsuuywa2XI4Y97XvlrQqsMtUw5
	dDxMofWWTtvQM+0qd1fje/6ff7xfEMM88TCSnWPMTec8UM7JAyaWcm3tqwxykE6vgsnG
	KCmsYmc8wQf2ne0JytQ8iuydkyXW6KEnuuMmTvfMUoTYGqvngrWio9Z1AyahMfOS207e
	LqTyVQ6Ma7N7jogvE1JMFw+lc1PDrGyN63AvXGo+D+9cYxdu78KzfEkHOaEZkBs4DX//
	r54G4Opt5UhqwKVlQLLnWGjey7SKLoEjxFOkhyS5lCstGctjF7oveiccvPoEMEPaRaFa
	lxwA==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Tue, 17 Sep 2019 14:21:35 +0100
Message-ID: <CAD2FfiH0WsCXsBYv3E69Jwqgi4idxnS+R=YcVt74cy8s5CJ7=Q@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Subject: [Lvfs-announce] Adding CVEs to firmware updates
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

At the moment a lot of firmware updates reference CVEs in the update
description. This is a broadly a good thing, as users can which
security issues are fixed with each update.

The problem with putting the CVE items in the update description is
that you can't very well search for the update that fixes a specific
CVE as it would be an untokenised free text search across all firmware
on the LVFS. The update description is sometimes 70% CVE-XXXX-XXXXX
values, and this also makes it very hard to show it in a nice way for
end users. You also can't display the update description with
clickable links to the CVEs when it's plain text.

This afternoon I'm going to deploy a new version of the LVFS that
allows you to add the CVEs in a separate section to the update
description. You can paste in values like
CVE-2019-12345,CVE-2019-54321 into the new "Issues" tab in the
component view, or you can even import the CVE numbers automatically
from the update details panel. When they are autoimported the CVE
numbers are removed from the update description and some minor fixup
to the prose may be required.

For firmware not yet in testing or stable the CVE numbers need to be
moved out of the update text. This doesn't affect firmware already in
stable, although I'll fix up the most popular firmware that's being
shown to users now. If you're including the update descriptions in the
metainfo.xml rather than adding them "online" then you can include
them like so:

    <release>
      <issues>
        <issue type="cve">CVE-2016-00000</issue>
        <issue type="cve">CVE-2017-00000</issue>
      </issues>
    </release>

Although the CVE data is stored in a different table in the database,
we are merging it back in to the update description during remote
generation at the moment. When most clients like gnome-software and
gnome-firmware are capable of processing the new <issues> metadata
correctly we can switch over to not adding it to the update
description. This will probably be many months given how slow some
distros are at updating the GUI clients and fwupd itself.

This should be uncontroversial and fairly easy to understand, but if
anyone has any problems or concerns, please email me off list.

Thanks,

Richard.
