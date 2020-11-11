Return-Path: <hughsient@gmail.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:from:date:message-id:subject:to:cc;
 bh=abRagwjWTnaW4qxb3qbqdnNE9rF6JmVRxUU9mXbaWdE=;
 b=mzY2o5VCeh0HQv1nHzaWbRR+ZyJK6FggniQyeQQ23TepDx3c+AIBoFJxFtX8Rlsh4g
 w0uzSY4/88etRdSe/dC1em9Aa2p5LLCiY43sITuNRo6nsYK2xB7AeGLVdzbwESugtZvO
 CdQ6dYSOK6c/OZ6a86wU6482rNpV1KfBFpa8Y+pnGBBUU6T40v9lg7HC6UXZ5qeuMsio
 2J0FzSNOmf8IcuC5uti4QHOUvr9lMCs1t7T6rvcLHRVBAiPkY//PZdp7qbZhtOlPHLeH
 zdqLLuzzECbkrF5wUIjnhFs58vZkgUbElsR0mQe5G+/iJCr7oTemZ/wGRm2hI+dGd4n0
 UbBA==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Wed, 11 Nov 2020 23:02:57 +0000
Message-ID: <CAD2FfiFM6FRwEg2Q_8tX+L4kC0PG0cardE1jzc4muNq5kiHWFw@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Subject: [Lvfs-announce] Server move completed successfully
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
Cc: DW Talton <dtalton@contractor.linuxfoundation.org>

Hi all,

Just a quick note to say that we successfully moved the server from
the single VM in AMS to a new multi-AZ deployment managed by
professional sysadmins from the Linux Foundation. We should send most
of the thanks to DW Talton who built all of the Terraform definitions
and most of the Docker container, and most importantly answered my
hundreds of silly questions about how to set this up as a modern
microservice. We've done several integrity tests with real firmware
and actual signing keys and it all seems to work correctly. If
anything doesn't work like it did before, please let me know offlist.

Richard.
