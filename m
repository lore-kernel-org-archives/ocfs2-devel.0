Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798439597;
	b=mB/dGkdPWMLFdQsiOoEmm8+qrEoa7o+VjIRnvP2aCbqYlSmOTCHN1XVk/82+WW5bGg7v
	 CTFlyaP6YTYo7qICrLsk3PAKTCePLcZsPK8svBlkCkzPeC7ewFiUVutESCWpD8v/pKgK3
	 8E2ySzGXq5EBnpiVPRzHcUXBJJNES6HANgi5qOZAtrFL/ztA6jYRggN7v7lBeq4ScvwJN
	 DtalsV0ZjXl68rmHzL3OVnRrq6i3nDhkd21Gh/i4wiUK8VFHSnhrTA+uVXP6x4CFhdc18
	 ZvPaDCL9t7WijZaqsaXo1FpsFXglVhb2ARjqsPOSwgGO6GHwyU/uZea0/fgRTZj54Hg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798439597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=/WSr7C8EcdWhapnXgmFvgXg9Nf4xeGDcKXoqkVpaDjE=;
	b=kywz3gAVFCPnmwb8y7Cso2HQXV9b3Fr/H0PEhVVDHraYj2LHXoNWvH45D3PpsbiO/dTP
	 TwBQ7VVNc3u6B9d0JZHcdzSdvwC+hk8OTGDLopYG8nYTVsu19jS//kaWinWZ3t4sKs1z3
	 jwoIat+Djdqei/2J18SmPHm1JVvX9CjfCCwzaRWVg50HQnW0NwiuEV2L9AmimULVEkiOh
	 9C8YitxesSlo4RSNG1lARkGqqPtwEKP5fSQZPNU+jfCuj4ysPrG+F9RUo3g0rgyTEumcT
	 kMNxtYUtRNCz3HI8efV8b/7OPrFtq5euHRX1jOpi+V9DnesiRB1hmCmLvPNByzskm3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sm1ksHHd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.174
Received: from mail-oi1-f174.google.com (mail-oi1-f174.google.com [209.85.167.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECA07606A31F
	for <ocfs2-devel@lists.linux.dev>; Mon, 28 Dec 2026 06:33:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECA07606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sm1ksHHd
Received: by mail-oi1-f174.google.com with SMTP id 5614622812f47-592db0bd7ddso465383b6e.2
        for <ocfs2-devel@lists.linux.dev>; Sun, 27 Dec 2026 22:33:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798439596; cv=none;
        d=google.com; s=arc-20260327;
        b=iV40YeWP7aByOQNOd0DCRIPgU13lIP6cgLYadK1VwPpsCGqcs6xo4Y07vnYDqrC2I4
         osSq7fyNXz7ZYOS3c424OIW/bNhWP5cps/fuzDzyY2liKYXgTXW6ZtIlXUHZ27wakeGw
         YySQrM8Vl2czkKzmLMLljjZcGRB2st4A/jJncFIi03HWS15MSsWMMqDd/GwFpSjxFVS2
         R9LNnMk2g0Qo786c6QNQREN9Gt9yru50vwhebWYmfaWW/TTFC8z4v8PBjnCwhUQiHZQQ
         xIN250XHJg6MvJmYy0he77/d31RL5IrDceWthV6wNPH1hkJZ4VvZS9Ajyml1l/cGkcVW
         g8QQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=/WSr7C8EcdWhapnXgmFvgXg9Nf4xeGDcKXoqkVpaDjE=;
        fh=O94ga/28Mjea20R2Oii4cpl1KxvGmd73BEjGJYPiTD4=;
        b=mLmU7n7fDH5L9z6cSmHnrq/hgj1RWFps7o2vld+yZ86SjHMkfXEjVgJaI5BN8Ac1Vx
         FOMNRv5PwwGFIINYje/VXDhrPNeUzSdSX7wPTJhOAbSsW8GhyKVv3+12GgxXVq9brMS9
         HCJjjWVLEbgDIwXjP3kTBETMTfE9sCjN0ZOdqz7BHTXDAOq4tseHysRFQAf2y7z2RMSx
         b8+VIlZpoo+b0DWtiMEDZrr88LLZbDhahKKOLXltBC8RkBjX3C+7Mmz/8truAztoC7Jx
         zluwcFaWssCrl/ud+ru9WmOsGJVchk/2HFM0MAdQ97ahFddXaUs7RroqeUEoYKbuJPXo
         Mnlw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798439596; x=1799044396; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/WSr7C8EcdWhapnXgmFvgXg9Nf4xeGDcKXoqkVpaDjE=;
        b=Sm1ksHHdYnEwuE8Hgrhv30A9EM3VyiuMMcPhO6v03Qh2WvwlsYcqXby3AuZVNDGIdw
         rqT7O6kYrAUWtc/tXDkjjJj0zuhj6T7uaC2iAU9KsG0VJZNpQGgJq4v82+QQjxNEmfeV
         yTzk9ZYfwur2ApFZUtJxBtAMVixl8vhfClDmb7oqRtL48+bKXShSbSJ3+Bm6HY3rfOuv
         cJ7UmcPCDkdNTGyNSM//7OPOUjhdPR3Zm4IiLZZ+Qrb19kaKU5iXfng8vcEcxT8s7ZV5
         8276pR9rJJX49E0BlIB1P6MJ85vWwcSV3euPBQyXfJXfInH2Fia4YFW8Q3ntECgWHct5
         QO/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798439596; x=1799044396;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/WSr7C8EcdWhapnXgmFvgXg9Nf4xeGDcKXoqkVpaDjE=;
        b=aM1R383U6a0dLppIJ+GGqfQ/5kGeISqvnkDIoHk4kuPlSXEuBbYhfnxuvepXDq5zOP
         ovH65/pySv//NU9noDMw66Ivito0gs8rhRkF/ZEFpE3zsGsAMrX4M5FY2ulGwe+mMVoB
         5hJeEnfsX/7xgQ5A0PKSAJN+CkoDfMbNvyZhcKaZ+CYkjyMyYlFbCmkKW00I15GgtI+l
         i9kiG4ypKmlJfLk685sDiqrtNZn+J9vTUUoST/VoZ+StxAfypPnj5IkotNhdvkqzjkQA
         puVeJg2SSdLe1yrO4jqY0oww6SsSeD3QpAyRPORH72Sbzmwt88tN0mLHyaVx1X3WcQ/e
         Jh0Q==
X-Gm-Message-State: AB4q+uF5vf2y1nOFZXne8PmIp3o3WhqEdAPcHkXi/wPXQI3yUZiyQ3Kx
	TU4viabVNHMeulhroeEh178nLMgRKl8l69cK+jLynv0p/zxc7BytVNSpWMu0uk1namvHzxVJlXb
	QyDi18AE0TMw6a/M1pj5Gk0lJT2UZnrwKHg==
X-Gm-Gg: AZFdTZfl89f1t6Z3p26Yrkou/qtYGwklnqt2U6FfkMmLdLKvKuf+uU0h6Po1hrBg0TD
	pVddcC9sVFXXpcHsH/vozr1taicXNErOBXrwt5oUh9fJp+nTROustTu/tEeCujF9qe5er82Ov9w
	Y5EdfgYOayrp4nMFOK11yKn8PJR4kxD8eBPzd7Jwh1pZWmT2n8zkdclSWSd7Ws0uXc6f9X9TQD8
	6ognBxi84fhjzUPBHbGWphEJrWNCNKZoD57xbt5hPmE9v4IY4tKtap7UvD7aT30vpgYTaV3XDZI
	w7Ge0MRxYEjdnvn/BjJrFJ6gtrBkflT+iwL3cPirG6boOajUv+4vBvwRrjtEQI1zRwYJyXUZrm2
	vXhRzKm4X6CE1JU8o+XtRG4Z1ENQPRoqTPBK4hpFjePOdK12gPtsJV92Wymncu0eqsCpt9pQLfT
	uX23cpuNWUTynkdWxV9anXghVV+goxXhooCJNu
X-Received: by 2002:a05:6808:6616:b0:586:429a:9e4a with SMTP id
 5614622812f47-5899d3b313dmr14714246b6e.49.1798439595936; Sun, 27 Dec 2026
 22:33:15 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 01:33:15 -0500
X-Mailing-List: ocfs2-devel@lists.linux.dev
List-Id: <ocfs2-devel.lists.linux.dev>
List-Post: <mailto:ocfs2-devel@lists.linux.dev>
List-Help: <mailto:ocfs2-devel+help@lists.linux.dev>
List-Subscribe: <mailto:ocfs2-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ocfs2-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ocfs2-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Michael Latman <mlatman@gmail.com>
Date: Mon, 28 Dec 2026 01:33:15 -0500
X-Gm-Features: Aa3M54rFHhz_j2AU8epr9FFPt5S0vIjqGDmLmc9t2uQoU_A-Za0e_9gS_1tzaMQ
Message-ID: <CAM6z+4KxoDQ6Jc4SPkT6LGwanNbOgw5dRGrFGrvxbhrbh2iy7w@mail.gmail.com>
Subject: [PATCH] ocfs2: skip reclaim for discontiguous suballocator groups
To: ocfs2-devel@lists.linux.dev, Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>, 
	Heming Zhao <heming.zhao@suse.com>, Su Yue <glass.su@suse.com>, 
	Andrew Morton <akpm@linux-foundation.org>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

_ocfs2_reclaim_suballoc_to_main() clears a single range of bits in
the global bitmap starting at the group descriptor.  It computes the
length from c_total, which counts blocks in all extents of the group.

For a discontiguous group, this can mark clusters in use between
extents as free and leave clusters in later extents allocated.  If the
range crosses a global bitmap group boundary, the bounds check fails
after the group has been detached and OCFS2 can go read-only.

Skip discontiguous groups in ocfs2_do_suballoc_reclaim() before
removing the group from the chain.  The suballocator can reuse the
free blocks in place.

OpenAI Codex helped analyze the logs, develop and test the fix, and
write this changelog.

Fixes: 4a54331616b3 ("ocfs2: give ocfs2 the ability to reclaim
suballocator free bg")
Cc: stable@vger.kernel.org
Signed-off-by: Michael Latman <mlatman@gmail.com>
---
Tested in disposable VMs running Ubuntu GCP 7.0.0-1021.  fsck.ocfs2
reported 1024 CLUSTER_ALLOC_BIT discrepancies in each of three stock
runs and none in any of three patched runs.

In a separate boundary test, the stock module reported a reclaim
length of 32538 against a bitmap group length of 32256.  The file
system went read-only and fsck.ocfs2 reported 1024 CLUSTER_ALLOC_BIT
discrepancies.  With the patched module, the same workload left the
file system writable with no discrepancies.

Mainline was build-tested only.

 fs/ocfs2/suballoc.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/ocfs2/suballoc.c b/fs/ocfs2/suballoc.c
index 8c7e7b50e..79cfa987f 100644
--- a/fs/ocfs2/suballoc.c
+++ b/fs/ocfs2/suballoc.c
@@ -2955,6 +2955,10 @@ static void ocfs2_do_suballoc_reclaim(struct
ocfs2_super *osb,
 	if (status < 0)
 		goto out_alloc_unlock;

+	/* Reclaim frees a single physical range starting at the descriptor. */
+	if (ocfs2_gd_is_discontig((struct ocfs2_group_desc *)group_bh->b_data))
+		goto out_group;
+
 	main_bm_inode = ocfs2_get_system_file_inode(osb,
 						    GLOBAL_BITMAP_SYSTEM_INODE,
 						    OCFS2_INVALID_SLOT);
-- 
2.43.0
