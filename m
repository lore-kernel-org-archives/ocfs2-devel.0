Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181345;
	b=zDjxTduExMUpu5UNG+aHnuBdV+7E8uJ6zI6kaHjkJYwWWg42SY30yRQE1HjWVpTJ0ZqV
	 bJrIWakblN9Y1LxK9FHwOxYXf8UEG8OEVYvIl1VPcIU8Bd4a+MkFqVCvkzwzZVkPm84pK
	 fpZbEUHN9sUrt5m7onSbAxGecBnoVtlNGM8PTqqo/nvxeyPnPEHGbEzZN8xHF0FrHi60T
	 AkL40495kGVrHdNDzdh0w20WItD/wA7Z9xR1od96yq76stix7e+LWkdZnL7VA+sf1kx9f
	 lQlDC6FhAypap5YGiXEqEqk5VSxZj1KkddzJ5M9nVEFrIDKWx9HW/gFHsSEZcndSyPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181345;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tN1RXXyqYDHY9ld0yVRuF3toORW8vYiLLgaOT51XP9U=;
	b=UMGKQwUnrIl+d6OZ6Bcw9/uKUMby+dBP9kq6iWP4+4klhrRRUsfi0fKEmGtMUJKBiwsd
	 CVPOSMeHQSvAdVRUuBQT8bD1GUbeiqSI6YLhvNOz7pWLcwD1PRm5/2zNVqdF2jQ+afyho
	 vBrx3BVnfZDb8/7PA94xp73iMRczHTjo2ofWLVNswxryomyQgH/5Dk5G/VMYInpmTmA7R
	 lu4/VNGWqnSkakR5GTTbCTzKT9nze0YFhE4MPCBfid0VhbYPC0WXR7Cz0RmlpRxgss3Ay
	 agnPINFl85tTqWQDpa1OhRgz7Gm9OKD6kkekZiEdlWNgh3v6Kq/tbvv1d9E0PFyrOeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KnaN54NG;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20036606A6A7
	for <ocfs2-devel@lists.linux.dev>; Wed,  2 Dec 2026 03:15:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20036606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KnaN54NG
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a9be758734so7948750f8f.1
        for <ocfs2-devel@lists.linux.dev>; Tue, 01 Dec 2026 19:15:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181343; x=1796786143; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tN1RXXyqYDHY9ld0yVRuF3toORW8vYiLLgaOT51XP9U=;
        b=KnaN54NGhlNuDY3bLgB7t18r6I6mun8pWjqk72YP0P+d2Wo9qJyxnGyOs4m4stbIKH
         p8jzvZz7LBoiduq4yBALvNMnxURdnDC8H3OQKjCZqA0AEIER9GrY+uOJw6/qewVambVt
         Tn6o76IihKxiVU6JOdaY0SUcV95w/7MAHjvgAnVA1MA3h6eO4ljb2wNhE968WgwBHzYC
         KH4R/92lwfSlsDP/shhzZieoOkPQQRDoDGL75U6a4shRc7rIDZ8Pe60eAV8z02wnsfRG
         /ukvEHL/b3IGEXtZNYGMPGgEDeLiyjE3sGkZXwx1e09CZnI92AVEzUiWxDhcQnWxcjid
         TnNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181343; x=1796786143;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tN1RXXyqYDHY9ld0yVRuF3toORW8vYiLLgaOT51XP9U=;
        b=YduRlaeT9qtV6iF/TPhODKnk6SF1IIqBa6vMmQQ1NEp7/67wT2RjCQOpeKNBfMsUeS
         WtGqgb5FR28fUpdi2PznuAoihY81qd5XE2HqptjhSY1OpLV6LY3xjJ7Vi6URVU5DMdFD
         bw4Bbs759lkA8OLMsgZZ5NMo6EThfSyqlhAWn7qOSp7i19/+rDF5kpcNFPRzCawjcxNq
         Buu0z6xgpc+gtPL0P0npOb4uJuSpmEpIn1bDMF6AS0pYH9OpYq0G5V7wI6t5lei/EIMW
         KDbJayrVxhrMZHkO+0ohgtbkXFBYCZjRa3Nv7y2e5D1WaiUe8Ysa5waN9XH0uk4ePpa3
         zh1A==
X-Forwarded-Encrypted: i=1; AL+hErE36LdxLWU8eUZf7hmRhxFg+7/3TB6TUh+AhjoWW3MQHUWW119HAOcYMMb9QMMa7nsLuH4glJ7RFPEBXQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z/vje0R93O04pJ4anfk1w6B+O4Os5kmNS/TPBOCD5TLsLhoW8nA
	r2OBG9MHsOeYdq9V/0hI+nxaY7sqL7l+UpppQwh4gL3w++tBcVTJmGQiCpbszTGHbRbkreFT
X-Gm-Gg: AZFdTZcg7MsGfM9ySLVQTjO9BFYkyQJcSzGItUT9JSktd4dtmMONR0zef7+d4q7HT6i
	feYOklbodIC86iP/SKCty7f0XIXQu4TlSiQ7BVeu7ZNarTcKOXLbAmsYulBZeO6ZmdXDtlAYpuC
	wN73935eneozm+jJU0Vk7CT58WP03+QvIjfORd2Qo0j+wfWWtwSziPqLGkabHBZLceIJ8msbCnn
	id3ai7/osEZ0UF1iaAlEX4QJnF6voDv1CePFYbVWum1B/OShjbKJ9U1IE+qu6AXeFepQGU1vwf3
	ljgBEptAfTvZqs7mphwMB336mz+LBI4EqyB3daHIQCg54V1RxrEk0mKG62uMVU5p6MFSfYO3kZO
	BkfTJd3vs7swdtArTmm6YIhGktwAKMkr648rHS49Z43VbYq7Z3pLYxNtMDFYAdo+IVbQf1AoAlj
	zVCFKi+E4tspbnB92SR0VAFjoYL+pFoFx+U13AfMKLaVfzzbereI645UK5er6FaQ0eE8n+ZmF3m
	8+5XzI0g291KFxRt9vF+5jviHzbaPAacEB1RPBaRDCiDrNcGlN5Eblcx4vzjf8f+H6dVhJ+ltL2
	yCnKrs0K+3qiNvvRz9ORBfdGbysCzi3ardlETg==
X-Received: by 2002:a05:6000:470c:b0:491:ed89:a38f with SMTP id ffacd0b85a97d-4abb04b0a94mr71583899f8f.23.1796181343310;
        Tue, 01 Dec 2026 19:15:43 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm73334766f8f.4.2026.12.01.19.15.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:15:42 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	Joseph Qi <joseph.qi@linux.alibaba.com>,
	Heming Zhao <heming.zhao@suse.com>,
	ocfs2-devel@lists.linux.dev
Subject: [RFC PATCH v2 03/22] ocfs2: Use PAGE_SIZE_MIN/MAX for the page-count limits
Date: Wed,  2 Dec 2026 03:15:06 +0000
Message-ID: <20261202031533.1665444-4-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031533.1665444-1-ericcurtin17@gmail.com>
References: <20261202031533.1665444-1-ericcurtin17@gmail.com>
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

From: Eric Curtin <eric.curtin@docker.com>

With arm64 boot-time page size selection PAGE_SIZE is not a compile-time
constant, so it cannot be used in #if or in the macros that size arrays
in struct ocfs2_write_ctxt.

In aops.c, use PAGE_SIZE_MIN for OCFS2_MAX_CTXT_PAGES, since the
smallest page needs the most pages per cluster, and PAGE_SIZE_MAX for
OCFS2_MAX_CLUSTERS_PER_PAGE, since the largest page holds the most
clusters. In dlmcommon.h, replace the #if that selected DLM_HASH_PAGES
with a conditional expression, since the value is only used at run time.

No functional change for compile-time page sizes.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 fs/ocfs2/aops.c          | 6 +++---
 fs/ocfs2/dlm/dlmcommon.h | 8 +++-----
 2 files changed, 6 insertions(+), 8 deletions(-)

diff --git a/fs/ocfs2/aops.c b/fs/ocfs2/aops.c
index 4acdbb70882c..8c549de9035e 100644
--- a/fs/ocfs2/aops.c
+++ b/fs/ocfs2/aops.c
@@ -663,13 +663,13 @@ int ocfs2_map_folio_blocks(struct folio *folio, u64 *p_blkno,
 	return ret;
 }
 
-#if (PAGE_SIZE >= OCFS2_MAX_CLUSTERSIZE)
+#if (PAGE_SIZE_MIN >= OCFS2_MAX_CLUSTERSIZE)
 #define OCFS2_MAX_CTXT_PAGES	1
 #else
-#define OCFS2_MAX_CTXT_PAGES	(OCFS2_MAX_CLUSTERSIZE / PAGE_SIZE)
+#define OCFS2_MAX_CTXT_PAGES	(OCFS2_MAX_CLUSTERSIZE / PAGE_SIZE_MIN)
 #endif
 
-#define OCFS2_MAX_CLUSTERS_PER_PAGE	(PAGE_SIZE / OCFS2_MIN_CLUSTERSIZE)
+#define OCFS2_MAX_CLUSTERS_PER_PAGE	(PAGE_SIZE_MAX / OCFS2_MIN_CLUSTERSIZE)
 
 struct ocfs2_unwritten_extent {
 	struct list_head	ue_node;
diff --git a/fs/ocfs2/dlm/dlmcommon.h b/fs/ocfs2/dlm/dlmcommon.h
index 58b28dfa8d34..6e16291586b5 100644
--- a/fs/ocfs2/dlm/dlmcommon.h
+++ b/fs/ocfs2/dlm/dlmcommon.h
@@ -18,11 +18,9 @@
 #define DLM_LOCK_RES_OWNER_UNKNOWN     O2NM_MAX_NODES
 
 #define DLM_HASH_SIZE_DEFAULT	(1 << 17)
-#if DLM_HASH_SIZE_DEFAULT < PAGE_SIZE
-# define DLM_HASH_PAGES		1
-#else
-# define DLM_HASH_PAGES		(DLM_HASH_SIZE_DEFAULT / PAGE_SIZE)
-#endif
+#define DLM_HASH_PAGES \
+	(DLM_HASH_SIZE_DEFAULT < PAGE_SIZE ? 1 : \
+	 DLM_HASH_SIZE_DEFAULT / PAGE_SIZE)
 #define DLM_BUCKETS_PER_PAGE	(PAGE_SIZE / sizeof(struct hlist_head))
 #define DLM_HASH_BUCKETS	(DLM_HASH_PAGES * DLM_BUCKETS_PER_PAGE)
 
