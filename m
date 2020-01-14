Return-Path: <hughsient@gmail.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:from:date:message-id:subject:to;
 bh=EidYcznF8ezXq5iLE2qbGydzoxY/VTr5mSUZs07U2yI=;
 b=RJDCqGECsSoXESfCzD05bG3DtxHCaM5818TiaUlNb9yyUJcj0rScaCgtGQPNTh4obA
 4LPE9MEXaX7RdBANgguGDJkbsJRctfd+MAbkOpSk/ChXgzFSa/InS9Ia3VQAZBBX+xM6
 T0cfbOLWOf1O6OjJ13IyfnWHfT8QWZaMy5MCR1t8DttyL+0hXqgl1XgZoldG742Ljg2f
 yme78+UjQ5RHhJ2elVvIcDYFGY6fsB2fxNy9ZajFYgjN2BRpOufz9BJC00u0EKgNOUqA
 fJCbz3vuOPvNzFKgusuoPdW0XF3Rmz/VwYihS7sFIzu1h31Iw7k97thS9LJtAxKXEQom
 Mkwg==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Tue, 14 Jan 2020 17:31:06 +0000
Message-ID: <CAD2FfiEO6pwLp3c+i-wmy1WqB4Q+x6CZFu8DOcmzfc1Fd5r_tQ@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Subject: [Lvfs-announce] LVFS Downtime Tomorrow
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

Tomorrow morning (~10AM UTC) I'm going to migrate the production
database from a self-hosted MySQL instance to a managed PostgreSQL
instance. I have been fixing up the code ready for this for about a
week now. I've tested the migration and it takes 15 minutes to migrate
and upload 4GB of data, and then a few minutes longer to fix up the
schema and restart services. Whilst the migration is ongoing I will
stop the uwsgi services to ensure the databases do not get out of
sync, and therefore all access to the LVFS (and firmware downloads!)
will be unavailable. The advantages of moving the database are:

* We can do hourly off-site live backups, rather than weekly mysqldump's
* We free up some resources (disk/CPU/memory) on the server so we can
continue to grow
* The performance is much greater, so we can further reduce the
load-time of the various LVFS blueprints
* We can leverage some of the features of postgres in the future, for
instance using Full Text Search in the various search interfaces

If anything goes wrong during the migration or test process I will
roll back the changes and go back to the self-hosted MySQL database.

Richard
