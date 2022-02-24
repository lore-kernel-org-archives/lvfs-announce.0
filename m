Return-Path: <hughsient@gmail.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=mime-version:from:date:message-id:subject:to;
 bh=kq/H4hXrwc05MGJ/FxOwzUG5Hxui4mp2+TVarxSZAV0=;
 b=UrOgi4kl7s+aNb24Yaom/0hzpSlYiJISa9SCUXnwBIRsqL3+lHwhJIdTDR6S2y7HnK
 i+eZI47J+a/oSLPmfFpZQUvCtCCRLjC6psL74v+Zvtw7hFzskFwOn9gCqGscfOeWNsXM
 Z6EbltlXysWc/aLKbMzjuXiW5mpSSYOvuneyGsTGxURyMzKC0Z9XWS6Jhf8Z4zn/qpX3
 X/BmyYh9IryJfNKfqgAJzYv8j/bvgVoP4yw399438Z2AkgonlM1/DucjYXPADBhI/FQl
 74EldadhFYxKzyvtHz5T0PfyV4Sdg1ce3Mt6ydiBfZT/JVWnOo8GN5QMzzkVI91S3P5R
 NZRw==
MIME-Version: 1.0
From: Richard Hughes <hughsient@gmail.com>
Date: Thu, 24 Feb 2022 22:14:33 +0000
Message-ID: <CAD2FfiHc6_D+R78zK=aLTcyyBZvh70qQsgdY+Efbjq-nuNTzJQ@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Subject: [Lvfs-announce] Possible EAR changes required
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

I was notified a few hours ago that the US government implemented new
license requirements and policies to their export administration
regulations[1]. As some vendors on the LVFS are already limiting
distribution of firmware to EAR countries (e.g. Syria, Afghanistan,
etc) these new changes might affect the countries required to be on
the vendor-specific ISO-3166 export control list. Most vendors should
probably check with their legal teams and ask them if any countries
should be added to the EAR blocklist for their firmware updates. A lot
of firmware isn't covered by the EAR and so this change is not
relevant or required.

Vendor managers should already be able to control the per-country
blocklist without my involvement, but If anybody needs any assistance,
please let me know.

Richard

[1] https://www.commerce.gov/news/fact-sheets/2022/02/us-department-commerce-bureau-industry-and-security-russia-rule-fact-sheet
