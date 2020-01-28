Return-Path: <hughsient@gmail.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:from:date:message-id:subject:to;
 bh=wPUspuq0rmznIRfbrWz/vjggQs7E66y0ksMarZWepJU=;
 b=fouHhrzWK2uphGpjrePmlhVNN/TrsR+J8zXW+R+kwRKgyRNhAU0Sxpz8LiiXAlIo6J
 E+U4m4pwZ6XT5aH4F87Ga1Nfcgos3c/l5xXs03jeqNDa70eaMI86w6vx8Ya2xYQfnTaC
 +F49hv0bp4MiWQFPLHdEYmkwrgxeARh6AJmjAFlH+eFXhXPjvnWWdL0yuJubgl5NmAG3
 qvJ3QSbzj35ibAXK32Ki6ihtB96SrxLmFBKprZrCohsyO95gHBlR6HdkET3rdrRSdQf+
 nhfVwbRpa66k1RNb7DeQr3A7nFavxJBlbvbbvaGikAToyExEcPi9dFB09C4TAAT/VsdO
 uFpQ==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Tue, 28 Jan 2020 15:35:20 +0000
Message-ID: <CAD2FfiE1uto8CWdo8JNEPvLrV-mBJa3rH6X=ezppF0FyD1qh+A@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Subject: [Lvfs-announce] LVFS 1.1.6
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

I've just tagged and pushed a new LVFS release. This release adds the
following features:

* Add a atom feed to public device page
* Add a claim for systems supporting Intel BiosGuard and BootGuard
* Add a ``dell-bios`` version format
* Add a page to list consultants that can work on the LVFS
* Add a plugin to add component claims for specific shard GUIDs
* Add a release tag to store the vendor-specific firmware identifier
* Allow adding component claims based on the hash of a shard
* Allow syncing with other firmware databases
* Move the formal documentation to Sphinx

..and fixes the following bugs:

* Add many more database indexes to improve performance
* Add some missing vendor checks when proxying to the user ACL
* Allow vendor managers to see a read-only view of the restrictions page
* Always use the vendor-id restrictions of the ODM, not the OEM
* Fix support for multiple ``LVFS::VersionFormat`` tags
* Include a vendor ID by default for testing accounts
* Make more queries compatible with PostgreSQL
* Never include firmware in private in any embargo remote
* Only show vendors with LVFS users on the vendorlist
* Reduce the memory consumption when running cron and doing yara queries
* Update the firmware report count at upload time
* Use SHA256 when storing the upload checksum
* Use the correct filename for a PKCS-7 payload signature
* Use UEFIExtract rather than chipsec to extract shards

Richard.
