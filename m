Return-Path: <hughsient@gmail.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:from:date:message-id:subject:to
 :content-transfer-encoding;
 bh=G++GrJmHCJ7ZzEmtur//FUZipAHEHQy1jReMu5Aj4qc=;
 b=SYwiIa7XVz4/3qpClesqcVUxuEvDq6eRiGV3QKzOAKwAK3p77Fnos8ZG7st08xM3Qs
 PwsCDD8AnFtEsqYV4GkjLlkA0bIoWmKG0s8eNyuS5ll5PYF54IimXI+Q3BoFWm9HoXGM
 cYZvYGvSxaIWTst2jhWLa7rPJ9vQ48PEOLzvUq8G38Joe7EWOuzNA8/09IOO7/sWi0iD
 dLefqfmc5RXoq2vJv5I1Yftz8Vtu8RnMSe5xBbddyBBENu3Ku20NubOgQ3yuRzQfxU0v
 ARSTtzaB7JrB4KEnYv2wv+QoT0lDZIS33EIzh0617KcMmA61WUHscz8btX5iJtFoZAk+
 qqmg==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Tue, 3 Mar 2020 11:02:59 +0000
Message-ID: <CAD2FfiFUxE-9NAcvmWbGD5ZH+wSCvVM20MH4MG0YL8XYec-s+A@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Subject: [Lvfs-announce] LVFS and the new Jcat files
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

This is just for your information, as I know some vendors get worried
when extra unknown files get added to the cabinet archives. The
important thing to take away from this email is that no action is
required and that they=E2=80=99re harmless.

The LVFS is now adding an additional Jcat file in each signed archive.
A Jcat file can be used to store GPG, PKCS-7 and SHA-256 checksums for
multiple files. This allows us to sign a firmware or metadata multiple
times (perhaps by the ODM, OEM and also then the LVFS) which further
decentralizes the trust model of the LVFS. At the moment we are just
using the Jcat file to store the same detached GPG and PKCS-7
signatures we already generate. Nothing is actually parsing the new
.jcat file in the archive and the .asc and .p7b detached signatures
are still generated as before.

If however you are interested in signing the firmware with a
vendor-specific detached key before it gets uploaded to the LVFS
please let me know. The jcat-tool command line tool isn=E2=80=99t very full=
y
featured yet, but this is the kind of feature we=E2=80=99ll be working
towards. They=E2=80=99ll be no requirement for vendors to do this, and the
LVFS will of course continue to sign your firmware as before.

More information about the Jcat specification can be found here:
https://blogs.gnome.org/hughsie/2020/02/28/introducing-jcat/

Richard
