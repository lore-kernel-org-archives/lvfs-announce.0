Return-Path: <hughsient@gmail.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=mime-version:from:date:message-id:subject:to;
 bh=UpW9a383gOUdyrly36VwaNlFosbsGlOmBrOZGLlpE8g=;
 b=mR/dEsURc2l4GQelitiiaxQGQh4ycGSxb5emKc3M1l1XlvPOrirxu4VPKbU7ByrV7X
 dwdaqVlHW2/CjB4mp0q8zhoLiKMXBf2akgXkJ+WwZuP4Rc1p0LsgkXAQo0FIwLOECGX+
 9BzPxaOsS5IZK8wUpxjJVBS27JxgeZW8UArKwFTt4oT3/WaEEDuV9XUxAH6vg/DxGp8a
 9UXVNuR+ldDE8hXvcJAJOf8t1ZCOLPOM1o7hhezwJq8W2cBxu2o9atORSd+aVJRC8DwK
 uy+l3enhcWXQp5adUoAQaTMjKh1umIhA3V0vOp8H/WbyXE13Z96/MZ/V/FNbu2saU6A0
 Qdfw==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Tue, 24 May 2022 10:19:56 +0100
Message-ID: <CAD2FfiGBS3nKYabC7VsKU8MC72itXMSDp1BECq=vsMo+ZXSKBw@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Subject: [Lvfs-announce] LVFS 1.4.0 -- also partial downtime for ~15 minutes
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

I've just tagged LVFS 1.4.0 -- which is mostly artificial as we've
been using git snapshots on the production instance for some time now.
The release highlights can be found here:
https://lvfs.readthedocs.io/en/latest/news.html

While the deployment is happening there will be a ~15 minute window
where some ODMs will be unable to access firmware uploaded on behalf
of another OEM as the database schema has slightly changed. Once the
post-upgrade fsck check is completed then everything will be working
exactly as before (and we've tested this on the QA instance). There
will be no interruption to user downloads or automatic vendor uploads.

If you find you can't access a firmware you think you should be able
to access -- go grab a coffee and it should work when you come back.
As always, happy to answer questions on any of the new features, but
please send email to lvfs-general@lists.linuxfoundation.org not this
mailing list. Thanks.

Richard.
