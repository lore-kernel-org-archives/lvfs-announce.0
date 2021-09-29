Return-Path: <hughsient@gmail.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=mime-version:from:date:message-id:subject:to;
 bh=96Gdcu2fRAhaBPrlnKOzuNgdj7u5MKSrAomGaNhK5Gc=;
 b=Lml/+DkqAH5/RZe0x7q9DZganJKOLTViah+lfp2EWBM1uQzitb+pguLLz9K8DxKXM9
 qelD+8x5DwDiZqK+PWkp4rDma2L8ot8zJ2paRtP82GxBan2YaeR6fWW32VIhqN0gSMHY
 8D7YhSgV7Jq1gVVsb01zSiJk47897X+XW0S13JMrJT8MnhtOxZibwqabiq/rCLIdFBUa
 j0hMEjBuobBuKW1eflLfg1b5GbqP5Xx4Br4ljnDFZIJUOLkrqA5eiu5H9Vkx8hI89gQG
 DsnoxdcF1VHxQ2ZTYdwD4dghHAFWDFVmyukgQhvHhBsw+GSS8HyWIHLkthya5oOta1Xa
 TAnw==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Wed, 29 Sep 2021 09:38:59 +0100
Message-ID: <CAD2FfiH6GQWzuNig-TC+ibPL3-sz62qHvSubZZ_8qMvTgzyNUA@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Subject: [Lvfs-announce] Larger firmwares on the LVFS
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

I've just deployed a new version of the LVFS that raises the allowed
size of uploads to 1GB. A few devices (such as 5G modems) have
firmwares larger than 100Mb and we needed to move most of the upload
actions to the celery runners. Now we've done this, uploading large
firmwares will now complete much faster but will not be available to
edit for a few minutes while all the compressing and signing happens
asynchronously. The only change to the UI is that there's now a
"Previous Uploads" section in the "Upload Firmware" page, but in most
cases this can just be ignored as the upload process will complete in
a few seconds anyway. Any failed uploads will be deleted after 30
days. There is a screenshot on
https://gitlab.com/fwupd/lvfs-website/-/merge_requests/1099 for the
curious.

Uploads using the API are completely unchanged, and the action is
completed synchronously as before. Any problems please let me know.

Richard.
