Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798510696;
	b=4l46N6pDyyWDcbe/Nj4zGRaeQCaPjAW9gL0lkgSNh68J7UjhH6RtAqXbXpLzz0tBDylz
	 RZsquWiv6yLcpY6D4OVUm8CjvUrMgUvsiWZ1qkrwnVcmrbu8u8yndr2SpcF3jouIau2Fl
	 crvq9KHjR5l92KRI8UCbRp+0JOgtrXYupJBto7E2p0tY7mtFuaYfCIXZGrVbBWcZC9rec
	 fvwFgsPi61iYQavRB85D/wan8cueygDuP65USJOjyV33q5VNq+lFjkUQCJQ3puVaLU7DG
	 x4u5mqQ6TYBIP8Fteauz5KNxhDTGwl46j2g8S+nCtSwgeZVFhJoaLJzEGlbUM/APizg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798510696;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jCy/pU2Hf83BgcagJQGRVOLlg5zY6YmTVmwpZzAZoss=;
	b=OL5sAWsmzVj9O84nz3/cmRjB+h7rVGatac4z9I94WvA80RNAVcaCqK2VQYYzWiylgC+V
	 a+5lgZRhnLWACCBWwvaHH+Y268qcfgNGhrn54UJFg1CoFTzXKmXFC10xpY2EgdtiVNBDE
	 Dy3q4nN8NxcnU9k7KgnvD/fev4nabmc/5YOsokETJ8BsH4HX2ise8jHL0545hRZ2eQAZ8
	 6xUWs0C74MQnjvkXGu60bZ9Ii7ONfHEQu+y8J8ffa11jyxIL4+j5uecwRaqqEG7lbxLuH
	 FPsv0dEkWYX8rGnLGJDPfnpccBYpI9Q0bPKU9LeUbnMqUdf18Fai+lbg44ZjqM6nB7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vfr6QLMc;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEB6B606A685
	for <ocfs2-devel@lists.linux.dev>; Tue, 29 Dec 2026 02:18:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEB6B606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vfr6QLMc
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-930c0f9c1b1so799109685a.1
        for <ocfs2-devel@lists.linux.dev>; Mon, 28 Dec 2026 18:18:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798510695; x=1799115495; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jCy/pU2Hf83BgcagJQGRVOLlg5zY6YmTVmwpZzAZoss=;
        b=vfr6QLMcDtAfSfWpfJzlTyfA3QNWTzNvDEOJqIfYB4zWOgYEROcOZNi0UjHB29OPo3
         r079J3GpyZIgnjyev85KNV9YsAO+9DLfxt+XKio+cDRvMD0HQVFF2bkqRsgv1oskcBf7
         KhflzrWiOJM/A/rPgPW6AkEzAFpCRhGKkaRFr2X871LWIKFJ/3xYmUUxatYAdsDnuOuh
         QaO4TW5nedW+iHKYmLB1at/pOM3+hjA0YeAz9dBtskELYA4MBb7aJYp7NYp0V0TLrtwB
         k/OyHP37/mv3KhiBxjc1mnZOn403sGhxJli5H+0EfhKERk3weiV553DjLsaFGp++bCPD
         7Rhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798510695; x=1799115495;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jCy/pU2Hf83BgcagJQGRVOLlg5zY6YmTVmwpZzAZoss=;
        b=JXJ/WZl8UHza5BottBnKjqE0uX35EIiNgZz3mHT/X+Z/iokd3JjOMY7bVWv3MPqLxD
         zpC9OXA+tbmysPOuZ3UK7Li9CyymMXMfMkzkCyRT8ytR/kHceIu26T95lyvSbNUDTSaL
         mhRGONNq5tPN3ZbGcRq3CiROrDPj9bDfUi0kuvfqrZUAZe0meTRfOP0VD7+y0hjiHi4u
         cy6AT8o20exw2bCJK1McpmLkwKhLsz+I3d6Hl3H9so1g5DuxQRTLZOvU7rR6Ng+ZItXS
         ajDd48o3SGIiWR6Lz9/9tX5FRRf7OH+BJMS5/tZKI8QT0Bl5u+uMfgLu/mKk+XbxPoBJ
         RXfA==
X-Gm-Message-State: AB4q+uHBu0ddj1qnzcwSbVwiEg0jzqzWf4I0NIn9kiax/EUQNKEYSeQ9
	OwDD9Q3YohNIaAz6YxqsdPY/ojiCDZoCSrtpIhEb+FykAC/qQqislxJXW7uJmMBQ
X-Gm-Gg: AZFdTZf4B8FzWmZBPLPkzYKx7SHJf5p49WnKy1tGzzv7ZvoacQSadEBeTIr8D4FnN5l
	dwmPP8996ncQUk+1tpE0XK/ja6lFcZqB/1L1bjxJgDEG65VwQRDP58s8MopJOzIu8/SIf3oMVA6
	p1lg4YzdruA3+5NENit4ydM8ZKDCUhm1F/nf+z57qxX+tNAXEmRvFzt+in6Dz38bN0/Gcr7aFjO
	D//wmgbPikambYhO8ypYHHhpovFbJ00gVh3K+joOr8wKK5GeGkXbNl2hE5PM705ZbWflcKW50h2
	EW1MTPpk6Ig5fsaZerAFYOY2kKAaKszBNmryqwh1CD2BMowg80H7MlMim1o063hEe1uAyDKM2M+
	hLe4UuhdUd5/2FqpWgxw72f4cJLrBK8jLuNQ77nVtSF7Q/jReeMHyZGHSqQpjjf3cbGwqXlmeX2
	/pH6kunEhmgn4bCADaFmKB5tMo0kkR5BwMHam8xGKnTAFhAknWixpvmk70ypFzubOqFKsdvtqPw
	nKUQ0Kw2rpvCsLTrvsy7S3nw0gKiusgwgrtrdu9hJverd8zQ9Cp2B9+l4tf7qayh3p7A2T+uu/R
	WL1XqIOTQmLunCwc67PeM52scSNRoh275WvGpvGFMeXvaGcsHMdfmf2uIzL/lntvVWRcS9RkQSm
	cW6hCWk4LOt9CTgZwWYYmK1SM7IQQR/rZw6P+vx78jRKR9b5Br5GbotAApWS0gORalskLZzzj6o
	WrRZjZf3B9xheHx6Fsi/XA
X-Received: by 2002:ac8:5e47:0:b0:560:4aa9:ad41 with SMTP id d75a77b69052e-5608f526058mr365090261cf.65.1798510694904;
        Mon, 28 Dec 2026 18:18:14 -0800 (PST)
Received: from t3-latman-hub.tail9874dc.ts.net (41.114.70.136.bc.googleusercontent.com. [136.70.114.41])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a66c3c0sm247700911cf.21.2026.12.28.18.18.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 18:18:14 -0800 (PST)
From: Michael Latman <mlatman@gmail.com>
To: ocfs2-devel@lists.linux.dev,
	Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	Heming Zhao <heming.zhao@suse.com>,
	Su Yue <glass.su@suse.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	stable@vger.kernel.org
Subject: [PATCH v4 1/2] ocfs2: skip reclaim for discontiguous suballocator groups
Date: Tue, 29 Dec 2026 02:18:12 +0000
Message-ID: <20261229021813.506729-2-mlatman@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229021813.506729-1-mlatman@gmail.com>
References: <20261229021813.506729-1-mlatman@gmail.com>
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
suballocator can reuse their free blocks in place.

OpenAI Codex assisted with log analysis, code, testing and the
changelog.

Fixes: 4a54331616b3 ("ocfs2: give ocfs2 the ability to reclaim suballocator free bg")
Cc: stable@vger.kernel.org
Reviewed-by: Heming Zhao <heming.zhao@suse.com>
Signed-off-by: Michael Latman <mlatman@gmail.com>
---
 fs/ocfs2/suballoc.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/ocfs2/suballoc.c b/fs/ocfs2/suballoc.c
index 8c7e7b5..00a82bd 100644
--- a/fs/ocfs2/suballoc.c
+++ b/fs/ocfs2/suballoc.c
@@ -3121,9 +3121,10 @@ _ocfs2_free_suballoc_bits()
 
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
-- 
2.43.0
