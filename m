Return-Path: <hughsient@gmail.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:from:date:message-id:subject:to;
 bh=W1kBhRkKPNE/RRoCCTnu0NLWWyWVesmilvmbcgvwc+U=;
 b=QPeq3bkO/iLTy6VpmeNMI/9tK0xFg0/c0POso7WvoVhSEcrVG6IwR4qnCdHKQ99lcc
 0KxgtXgrMHa8nnqUXEZ6464IZItthsr/dlMOE1Wry9i0tF6tEFysotlQeU0r7D+4NnuF
 9jJZ449tCqsd6s4Ey2oNIo+CKeAs8/evhOVHhNhU4iHHdl+N8lPC++BDZ/mL0xDU+S7J
 V1cG0EkWtRBLcHtkJDm+q4IY48JyVbzwgtp/Vq/0JM392oP2BnjsSxjrxvgha5CStPTj
 7wrNZr+VNcWWtoDgxRqAqOgfraPN4m9G1nPsozX/qgZrvkW+cdQFyxKRit7TGAuZCCQr
 SVBw==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Tue, 22 Jun 2021 10:09:37 +0100
Message-ID: <CAD2FfiEokh7GjgB6LkWUjrhPHaxonCkGX0_5PhRvrT2Tv4xo6A@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Subject: [Lvfs-announce] LVFS 1.3.2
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

As usual, most of these changes have been "live" for some time, but I
thought it would be good to recap on some of the new things that you
might have noticed. One highlight is the new "soft-requirement"
feature which allows vendors to recommend that requirements are
followed, but allowing users to ignore that suggestion if required
with --force on the command line. It's only available on the
as-yet-unreleased fwupd 1.6.2 so think twice before you start using
the new feature. In general, hard requirements the user cannot ignore
are preferred in almost all cases.

1.3.2 (2021-06-22)
==================

This release adds the following features:

 * Add an optional PSIRT URL for each vendor
 * Add a plugin which uses uefi_r2 to add shard attributes
 * Add support for component soft-requirements
 * Allow exporting the embargoed firmware using PULP_MANIFEST
 * Allow searching for files by checksum on the internal dashboard
 * Allow vendor managers to purge firmware without asking an admin
 * Do not overwrite when resigning and use unique filenames for each revision

This release fixes the following bugs:

 * Be more helpful when failing to load invalid XML
 * Dedupe the component requirements where allowed
 * Do not allow the update description to contain the firmware name
 * Do not autodecode content when mirroring using sync-pulp.py
 * Explicitly set the CDN Cache-Control to be 4 hours by default
 * Ask vendors to provide 10 useful release description words
 * Include the update images in the PULP_MANIFEST file
 * Resign any files that do not include the PKCS#7 certificate

Comments and questions welcomed off-list.

Richard.
