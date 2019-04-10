Return-Path: <hughsient@gmail.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=d+a/JH2U55O3zMZMa9G2TD3PoR5r6Wn5udsnwRbf4+U=;
	b=pTy5iIWbntLCoEdwMaCU8KHjR0ZnTBuqMsgHqz8M18VE6KmbQB3+tGxVk4AAOsM1RS
	8eat88fv3DSf0Z+o0EcT92vG2qHqQf3hy/vhyAhUGYpLfEoW8o6Me9ymyJ8+wN052SoA
	BZV6fjwlwjpPMpOr25z4MNsMUdNtbbpYcVA+iPXePmt5Ggw7NWUJpLGoZTR9y2FV7uDI
	govYGF0RHcvCiteC4RU/cZJoVajem/Ljxa3pklRdHyHM1eFeMMBwM9R5+HomXz7FKdH9
	JeoTFrTaLlgwnTolZ1+OUMG3f2WPoJq70Lifi6lz2HAhsDLY28WH9m/kbBZcERE2PLEW
	Q9PA==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Wed, 10 Apr 2019 21:21:21 +0100
Message-ID: <CAD2FfiEHK0E9v_1c5-GJpHraURzd=MuW6Y6Ew6iRg0Vzbzfztw@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Subject: [Lvfs-announce] PCR0 requirement for UEFI Updates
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

From September I'd like to make the device checksum a requirement for
UEFI capsules that are identified as system firmware (rather than ME
or EC updates, for example). This requirement would work in the same
way as the update severity, in that the firmware could not be pushed
to testing or stable without the attestation information provided.

The attestation checksum can be used to verify that the installed
firmware matches that supplied by the vendor and means the end user is
confident the firmware has not been modified by a 3rd party. The PCR0
value can easily be found using tpm2_pcrlist if the TPM is in v2.0
mode, or cat /sys/class/tpm/tpm0/pcrs if the TPM is still in v1.2
mode. It is also reported in the "fwupdmgr get-devices" output for
versions of fwupd >= 1.2.2

The device checksums can be included in the metainfo.xml file or added
using the LVFS website manually. It can even be set on the LVFS
automatically if the vendor client certificate is uploaded and a valid
report is uploaded. See
https://blogs.gnome.org/hughsie/2019/04/10/using-a-client-certificate-to-set-the-attestation-checksum/
for more information about the client certificate feature.

More details about setting the attestation checksum in the metadata
can be found here: https://fwupd.org/lvfs/docs/metainfo/protocol

If anyone has any comments or concerns, please let me know. Thanks.

Richard.
