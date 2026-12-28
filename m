Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798467989;
	b=AkcziTUCluphSA6GgnAzkPZrBXr1DEnMjpdA0jAPddY8oTCZmaOrbhwcxuUwRBaZMs0F
	 6RgS/Ch94xu+2f8MiKotWZ+eVvcwWNd43tWMlr3DobvTq+EcAAv8V+6N1Ab95BiBFSWVG
	 UIH4e7oJ1/O5Ik3/8ZXqa8J6UuxShEX3yRw4XlTsMINLxgdLwz6z49gp4eGVrcBjx5vzO
	 zv+HB4VoVpTwnovapyiei4CBwjFoJu3KFSPmnVqc1yuR19C/rAIfISXjvo99KK34n1c/k
	 tU0mffptuNOHRHqnScc7Kk05Tei8dOUtWLniYlnLRnCofjHFjxZXGVX71hMfgZfjylA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=+25qH9fjJERcanoMApszuyuu6nWPTUWmZERHUIoFYgU=;
	b=OqjO8msN7YjPpHdQ+NSu9W0wSEWY8wea/Ro120zR8wq6txF7/VC/IXGcVYKPuw/DXm0a
	 WeJ6Tdf2aK1UTwqdFdWAGawXdNqXBWgm2EeqL2uynAEOyvZ2D2WHb3JejyzPKNAOeTBBr
	 o+55AKVPrrgKAM0hMmF+bHvwPXG7ggb4DqHJ7ms/wy+r91sJxrQNgRt361AASxmLjWlCf
	 Hp8RXuyeeERZPyACGAOHPOU9uxG/jT975uMW2x8p+JVvEgGVVU9FFwHjkHcu73r67H6dJ
	 31Nq1oXC/a4kpMC9Y4DYZFwJ7AHl2xvDyqcKBVyqYIWsHy4PUsjZcwQbpfN8BRbredw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UyL4AtdL;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4172F606A696
	for <ocfs2-devel@lists.linux.dev>; Mon, 28 Dec 2026 14:26:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4172F606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UyL4AtdL
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-953020da262so811682885a.2
        for <ocfs2-devel@lists.linux.dev>; Mon, 28 Dec 2026 06:26:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798467987; x=1799072787; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+25qH9fjJERcanoMApszuyuu6nWPTUWmZERHUIoFYgU=;
        b=UyL4AtdL8YSPL++SiaWSegOzYwB6rDyF9otRNeamtTr4qxW/BiVAJJWbStA7f5Fqko
         HP5G6RyDeG3S4bCvB1XfeLsEriD4jczk9VdsvPZxXQKDHCbYzCJPd9Xvwybn2TZQgTdq
         RJWtyfOu/maOKwquKF+f8BdbG+obu6fVMkcUMpW8GrdFVMzBYmz5LoNDBsc3NhrzHNsb
         WnFADBDaTyEJ6p4sxJh9LYLp3c3hMWcdfia2TWawVPxfX4qwi94oCKtUv40moxNc/WdM
         yrUNFUXhUr0hJcfAthpvnWDEpoS969oWzz+Br5XL89LxTjq+IyAsgqJ3qRie2Idk7KtN
         h+wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798467987; x=1799072787;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+25qH9fjJERcanoMApszuyuu6nWPTUWmZERHUIoFYgU=;
        b=NQRjvZXLKoVzhBhFtjByBg1nU0EWVv6RxZbtW7VwJBXvYtXNTm5o4gHV+52A7k+hS2
         BmkRKgT46QIEnVwZlMDS6hZefflvocXacx03UBdSot759dyr90dTItNzaEO4Dq/h+C0Z
         Bkq0aY5uXHHTp1138l+GhzAFSbcoB+XBFarzjevwEjGemsXtaXFevk8uVF1S/vpTu6f6
         VLconrORJ788fPwcFUs4xro4cxhAWvcAnn+KBkPPny79mP9wV1Yka4vD/qBE/t/csNbK
         mPWEXaGxoGUm4L8FmDspdWaa02Z937RsmnA6o+qZ62e5B7mJe//Kmn4ERmm/H2yotdd5
         8R8Q==
X-Gm-Message-State: AB4q+uFON4a/Z0X4Bgwvp8w2KXnou/Pk5Z2T+yKBl6wW3fQDBKwwXd1L
	agkDh+oCsznahm7REdeD6Nh0va7WkjRWSkTDJdyiKtvt9N/g+UFbPhv+TZ+yUvvKyDs=
X-Gm-Gg: AZFdTZeUedtiTmCXMLcXJq6H2A8Bkh8I7yZFHNyHYohHpTMk9sM3ifiPE8Bgy3XSqKX
	cuYjHwkqEzjI/hIkIgEkQYYi/OMUvACc9IIWO8dr0Srb9GUH/SCWJS2enhv9IcSVbMk+FFUOIby
	9HCe5f28x5XhLdCnq2DSfYyhM3c7NoirdbiO8SXEzE8+v6hY7FnoME3ksa98DfYZ/yJISBWuB7s
	zbWS1MDWEZqfdJu4+OWisBF+h8MCkuYKK7eRSN1kQeSyiaxn77A3QpwGzZSvyKygV/AKNHALITJ
	wlGSSud/EfAND2r1C4zQxbVV+/xLQQWoNDEjoxyAQknAE5N2DFYskneTH/VndUtd3thqtv+VWjQ
	3gEoEhiDjiwbKLmZ0W7M2g/WZoarsXaCvtVHpxqPtY9GunBUKC3r71LU6arz+un9QH2SmFIOjAJ
	QQBqc1IV8iKt7YOjSBINkszw8Sbue08rvWzyD/k273fYv4/P/Hy9rJYxvQNAF06how2520kAtjx
	SWzXZtO/2umZhpsQ/x+uaPBbDc49mSyQ0up554vUV5SY5NJerGXRPmCKjgz4Ncgwk3Opxzyu6u8
	+Y+QsHX44ooCjOEzBsoJJ/7Vp5GA9EGNJDYO9eD9ie5FSw6190/A0urDaejL46VshRCWt8ToprZ
	sdztvraEjKE4aipf08meMO3Nk3wzXYjwg0z5B+KqeH8Q6zR7T9ZDfOv+k7g+FtFqMAtUIJaAJhk
	Qz1yrHxN1YslNHmsDgpn4GGZBXyZwzPOP0rn0fOfPcIg==
X-Received: by 2002:a05:620a:461e:b0:949:7acd:3c37 with SMTP id af79cd13be357-9562ba34309mr3630098185a.66.1798467987140;
        Mon, 28 Dec 2026 06:26:27 -0800 (PST)
Received: from t3-latman-hub.tail9874dc.ts.net (41.114.70.136.bc.googleusercontent.com. [136.70.114.41])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9525d587ff0sm2079881085a.21.2026.12.28.06.26.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:26:26 -0800 (PST)
From: Michael Latman <mlatman@gmail.com>
To: ocfs2-devel@lists.linux.dev,
	Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	Heming Zhao <heming.zhao@suse.com>,
	Su Yue <glass.su@suse.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	stable@vger.kernel.org
Subject: [PATCH v3] ocfs2: skip reclaim for discontiguous suballocator groups
Date: Mon, 28 Dec 2026 14:26:26 +0000
Message-ID: <20261228142626.193626-1-mlatman@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: ocfs2-devel@lists.linux.dev
List-Id: <ocfs2-devel.lists.linux.dev>
List-Post: <mailto:ocfs2-devel@lists.linux.dev>
List-Help: <mailto:ocfs2-devel+help@lists.linux.dev>
List-Subscribe: <mailto:ocfs2-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ocfs2-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ocfs2-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

_ocfs2_reclaim_suballoc_to_main() returns a single range of clusters
to the global bitmap starting at the group descriptor.  For a
discontiguous group, c_total includes blocks from all its extents.
Reclaim can therefore free live clusters between extents and leave
later extents allocated.  If the range crosses a bitmap group
boundary, the bounds check fails after the group has been detached
and OCFS2 can go read-only.

Skip discontiguous groups in _ocfs2_free_suballoc_bits() so the
suballocator can reuse them without queuing reclaim work.

Check the descriptor again in ocfs2_do_suballoc_reclaim().  A stale
work item identifies the group by block number, which may have been
reused for a discontiguous group in the same allocator.

OpenAI Codex assisted with log analysis, code, testing and the
changelog.

Fixes: 4a54331616b3 ("ocfs2: give ocfs2 the ability to reclaim suballocator free bg")
Cc: stable@vger.kernel.org
Signed-off-by: Michael Latman <mlatman@gmail.com>
---
Changes in v3:
- Restore the reclaim comment and list discontiguous groups among
  the exceptions, as Heming Zhao suggested.  No code changes.
- Trying git send-email this time.  Hopefully the Fixes: trailer
  stays on one line.

Changes in v2:
- Skip discontiguous groups before queuing reclaim, as Heming Zhao
  suggested.  Keep the worker check for stale work items.
- Shorten the diff hunk headers to avoid the line wrap seen in v1.

Tested v2 in x86-64 QEMU guests on mainline a79543c10b20 and with a
backport to Ubuntu 7.0.0-1021-gcp, which reclaims synchronously.

On each kernel, fsck.ocfs2 reported 1024 CLUSTER_ALLOC_BIT errors in
each of three unpatched runs and none in three patched runs.  A
separate boundary test on each unpatched kernel left the file system
read-only with 1024 errors.  Both patched kernels stayed writable
with no bitmap errors.

 fs/ocfs2/suballoc.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/ocfs2/suballoc.c b/fs/ocfs2/suballoc.c
index 8c7e7b5..3eed05d 100644
--- a/fs/ocfs2/suballoc.c
+++ b/fs/ocfs2/suballoc.c
@@ -2955,6 +2955,10 @@ ocfs2_do_suballoc_reclaim()
 	if (status < 0)
 		goto out_alloc_unlock;
 
+	/* A stale work item may refer to a reused descriptor block. */
+	if (ocfs2_gd_is_discontig((struct ocfs2_group_desc *)group_bh->b_data))
+		goto out_group;
+
 	main_bm_inode = ocfs2_get_system_file_inode(osb,
 						    GLOBAL_BITMAP_SYSTEM_INODE,
 						    OCFS2_INVALID_SLOT);
@@ -3121,9 +3125,10 @@ _ocfs2_free_suballoc_bits()
 
 	/*
 	 * Reclaim suballocator free space.
-	 * Bypass: global_bitmap, non empty rec, first rec in cl_recs[]
+	 * Bypass: global_bitmap, discontig bg, non-empty rec, sole chain rec
 	 */
 	if (ocfs2_is_cluster_bitmap(alloc_inode) ||
+	    ocfs2_gd_is_discontig(group) ||
 	    (le32_to_cpu(rec->c_free) != (le32_to_cpu(rec->c_total) - 1)) ||
 	    (le16_to_cpu(cl->cl_next_free_rec) == 1)) {
 		goto bail;

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.43.0
