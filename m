Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798510696;
	b=bJMr56JMDiEzpVtT6Hs2VLMHbQfvRbN2R+fPXBFOyk43zQLF7HjAmDkhcg7EgTLoTcld
	 d4AyWjRyUCukVXm4I82G48UHStxtssHnzjdVKIcUyzfSsT9gzbWSKkZgZwFaSEkXJWyXl
	 De4/N0WJQOe1m+Edg0dkIF2EUFApPiBVLq91v4EODXHya4e+WQC/at2o6r6oFtLIVd2pE
	 /lRMXFXLqCLWdr+nq1bxTjROejpWwQvmU1C+ps9JzY1xcEMtCByutcSjsIbw/tTWaf+A9
	 qvxmbSxg5sQpy2iVlXDollgoNXdShzoyUjP+rD7TtFg/cz6OWHWpNbXmw5A+4q3PDbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798510696;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6ym9v9Vx62h/eZEZicHRTTnFXvlbZq5XVPsr4Mnj27Q=;
	b=ORP07QYlVxuBZ3P0O+n8CJmHn95JVI65Az/L2tb3ZRyXSAwMXQMdkeJWXmxQTHfA3uNG
	 ivxWWaaomgfYtDYgD38OfIN+5xd6Ba0+L5K2023tO3LIe2gEfrVyQpPTSGxacbqSRDoQu
	 tB+eaHhMuKKL6jaKIoFHiXskMj0E2V/bW3M5GMUmC5IkhNKJIHgjyj4oRnQ62Ezh+EFkX
	 ygVX1yLKblugb2xTos8SYhNPkxnwlBTZtX5E3jeljBQiCXdQ/Az1L9gZFaXiwvTbKpryB
	 Sj827OXas0GAxg05B0qa5SfvSSEeRzBb2x7yDxAJIwPyRWSiZupL3NSusvatqVK/8mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UMF5QJ42;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 758CF606A689
	for <ocfs2-devel@lists.linux.dev>; Tue, 29 Dec 2026 02:18:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 758CF606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UMF5QJ42
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-56081eabd66so76704181cf.2
        for <ocfs2-devel@lists.linux.dev>; Mon, 28 Dec 2026 18:18:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798510695; x=1799115495; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6ym9v9Vx62h/eZEZicHRTTnFXvlbZq5XVPsr4Mnj27Q=;
        b=UMF5QJ42sE9IMYy1PSv+GgK5aJIQw1eOsXuADXfQWAVw/i58w4Jgu56nJ3ne2hpX5p
         POYXBr+kDwTd3NGNtnzj8brZC7u0gnqZlffCmXaGGMe2mn2QoIQvB6r5eJtntEVA6aF7
         hY+AEVxRP74Kaw5ftENPzB2VWz5l6J9cDkJ/8o43fkPH+BsdxwO/+aDc4RNkTVa3YBrn
         53gdMOi+z4iI/30pCx1aZIy0S6goheVvBhN8QHSKinqZmMpN/FK6si4LqKK/d0tJ6N9h
         /BJZ8yuMu8N2pQLpQmt6ykqFhGRBUZfU22w0vCJMfRKBhuLV00Pr7dKF7dE5gsE7EwXg
         EBIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798510695; x=1799115495;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6ym9v9Vx62h/eZEZicHRTTnFXvlbZq5XVPsr4Mnj27Q=;
        b=GCb2R+zpxpf7AgboftGDhr+B8PTmbB8IAZiZmOUA+XQxfpovUc8jZMFqwOa5fJ7Ggy
         HXWu/yIO/7llNPpioTcNNMqZCJLiU5fkNtYKtFGiWL4gHD0905q7Dvj3gbqvf/fLfT/I
         DQi4FoHx7/oWClWBYtcRlxOq/tARhiNJLyzkMw8MPG/9toS627DKv+FzvpiPvlS53fhd
         fMTJRc2Qhr3XQ41G1znkiV4uRJmYoYAZl9Bq3U9pCiN19luaVcTL+6n683Lp4U6Hjwau
         lDlVr/+MHV0jPYmmTZqroz3zcJHumRXpmAfNgPrXdn2DGUV3Njbg4lOS2auncX6N+k+i
         jt2Q==
X-Gm-Message-State: AB4q+uHlx0roCoHWg9LrkmT4NUPXkflw0Sg7lCbiJVeB1vgQBLtUNHOm
	wnTo4D6edllT26nHcRJ0afXdXj2eFC+blM0hyGlC3A86CwJMQf5sUrJ0y18PfDJ7
X-Gm-Gg: AZFdTZcYoDo3PhIqnLaLJioqDNRUU4VLMg/lmJAduWQZ9YKnTCGCmO4h/rwYT4F4Yxu
	Gek4AWnhaDuqhYLllZjtIDtL5ClVaRKtKa6blCJnumdEUPA3gR4XoBpFuXExoCfipkkevoqL9iV
	mwwUJ6CPAAOc4Q/40gMlNJniwslpL3//zFjZvYUMYkDemUbSHMG3oNlDTWx6PMBmjL7IbeyeMsr
	bH3Ddx4lh/qr+tMBKOIPxDwYV8qZK4IOfhg9az9Nmb60EkGnrs6/ZY4n9+Dmvt/XjYPICw6R63e
	qZLXoN+CgOuOq6379wUsv4Fo0DES6EuxbPl9qKBH8mK1Y/bqTTwnqlTJvdHua8ci1sZ7gjG8aBc
	0NuCm9StxodcnwRwp3ItKoYKrJS1er7ypIiZxSctzK5g9Ch//Ccyn1bW7Kkccs2SITaRxAF2vVh
	zbEGDm5iNYy/HMg/S2mw/mRQN+8JfQDOX8c/Y91X3AiaK2BLcPRcdGOhPPro/Y2riXA10VMcQdN
	o7roAmdIjaQPIM42IbCDzhpn1Szg/LCDm5Ml0932SeK5eh0gY2WDLBVtVshjIBYTi7DADONpXnq
	DfDGCMlaSBjbd04Jf8L67yLSfpQLf3H/jQ2wZxVULee+NM4TL7pMcvKThdgdU6iRVTWInB+hJ18
	aJVmVyt8PDcw1BHJNA46Nw2c37aQfDhqnBBSjPCwOmZ4hUyKqwyx48GwqjEjkLmVA2mhV/5PdhZ
	deOAY2TIX44m4m85EV7lWN
X-Received: by 2002:a05:622a:44e:b0:560:8b79:ee62 with SMTP id d75a77b69052e-5622cb3a6cfmr150747731cf.12.1798510695520;
        Mon, 28 Dec 2026 18:18:15 -0800 (PST)
Received: from t3-latman-hub.tail9874dc.ts.net (41.114.70.136.bc.googleusercontent.com. [136.70.114.41])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a66c3c0sm247700911cf.21.2026.12.28.18.18.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 18:18:15 -0800 (PST)
From: Michael Latman <mlatman@gmail.com>
To: ocfs2-devel@lists.linux.dev,
	Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	Heming Zhao <heming.zhao@suse.com>,
	Su Yue <glass.su@suse.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	stable@vger.kernel.org
Subject: [PATCH v4 2/2] ocfs2: recheck group layout in the reclaim worker
Date: Tue, 29 Dec 2026 02:18:13 +0000
Message-ID: <20261229021813.506729-3-mlatman@gmail.com>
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

A queued reclaim request identifies a group by allocator inode and
block number.  If a group is freed, reused and freed again before
the worker runs, two requests can refer to the same block.

After the first request reclaims the group, the allocator can reuse
the descriptor block for a discontiguous group.  The second request
can then find the new group on the chain and mistake it for the old
one.  Reclaiming it as a single range can free unrelated clusters.

Check the current descriptor under the allocator lock and skip
discontiguous groups before taking the global bitmap lock.

OpenAI Codex assisted with the code, testing and changelog.

Fixes: b4cc0016f8ea ("ocfs2: defer suballocator block group reclaim to workqueue")
Cc: stable@vger.kernel.org
Reviewed-by: Heming Zhao <heming.zhao@suse.com>
Signed-off-by: Michael Latman <mlatman@gmail.com>
---
 fs/ocfs2/suballoc.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/ocfs2/suballoc.c b/fs/ocfs2/suballoc.c
index 00a82bd..3eed05d 100644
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
-- 
2.43.0
