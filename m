Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796359911;
	b=U3U5fy+j4oPrFLTmI6JiC5wBN/w5+dNMcDpcosig+L3swFi6eCsXeiMbJKqcSITVdomF
	 eJMy+6kYZZ9CCsHEq3Bq60x5UURhGbIiFizQZe8PqqxM5vnN1A3lLeI/9cEfLdv1zTLoz
	 4qFXdytHK3fHL7G/efFerCcpRB6ewSmXv0iEkSQtFd6GgQFFajEPHjqvnxF60vMTXOU6P
	 NjgH70VsYRl3pDxRaGSXx7dQLF8r+7j/0M1qLXGUqmJhAGjmrWJMID7OZNwAZDxM0IiAV
	 w5uB3fjVjZ4jZUlZ5WOf0a4anyf4HvlCYj3Azit2A/k+pJL9T8F5lJHz8rxTM4NS1Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796359911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=FAOOKo92Nkcjdfs2VW58YpyJptFbq4DkTlkWnNo1ZRY=;
	b=1JpUoEBEUIwU2mOStaB4NP62JYR3/qQys73RSKZ1VUk2KKj1ES2UEmfZsd8pqkv2yYvt
	 7u8K2ZlGOla/Xsm63svaHZH+c6HafBegmeTdSxfuzEoaRVB9xMEYyG4MYDdh/uwrC+qjZ
	 y4PLDdwf6Ox0ieIva3SV7P8fU5rWY/1j2HU8GnwT6wR7yLS/jYEXoySCUtiDuYucuyyq7
	 uSAMES42CmRRW2tq2y6nLGoRyhEcUsdqaQyvYDDwctV0xKPG43K0J+C/ylCGJ+ZwFbJhP
	 0vUXjeK30g263HDc2S8Oeg2NsoJk5vBpUG72zV4qf3zMB/UqauAJgzhcnxrmEwRP4Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OazD0RfA;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8933D606A695
	for <ocfs2-devel@lists.linux.dev>; Fri,  4 Dec 2026 04:51:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8933D606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OazD0RfA
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f0621eec70so2798835ad.2
        for <ocfs2-devel@lists.linux.dev>; Thu, 03 Dec 2026 20:51:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796359911; x=1796964711; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FAOOKo92Nkcjdfs2VW58YpyJptFbq4DkTlkWnNo1ZRY=;
        b=OazD0RfAmF7c+cXkkyrIAQsO5fVXt0aAYPZDT5UYoux8U3WvCDm+lXWjC3rk6l4tJP
         wIJraYld4rcE0j2rcpMBGIXyDqJQ4pq3nLoendROCNDJInaqo5BXhyEfMFIYiCtSa1xd
         vMIk511jaEvrfgVTjTCZvfeGYbtE14gFfHXNFQjyV8E/njXzef0XczzscsYky0/cSJ0j
         128e3xJp9cxQBT/hWojXzgddHDf+b1dQSfloG4g0xg/TtUEMSEUVfIN22ZHi76eIiYKo
         +p1ajzbiLDR5ExiH1Jf6LM//sCeLLzhC11cQ05cUUqC9N1VgjfBLwKy8RWBnQRv/X7vs
         lOwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796359911; x=1796964711;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FAOOKo92Nkcjdfs2VW58YpyJptFbq4DkTlkWnNo1ZRY=;
        b=NGiA0awN09CHTnyMkuCGIwPJBz/KBtDPfFrSQRKReZPAJ+N+O5BGaPmyWY25vFlJ79
         fUSiKGB+dJvkARx94aAlBlwkWoY+4aucbx3g5u67uTm4bp6TEi6sTZnAY+GRNTewpUFZ
         l5WmnUJw413U8wR7VZMRKSHikj+D35mKDf2/Xytu5gMaiulcYCVlvYc4iZs/X1RwhqQf
         GqCRUqaC2GVoL9EjNpX0LcfkCYEPhvA3in9ri+faIiREPZrINGuu1UUYRuhf3eF/R3Zj
         srEsvEq1TwJAaOr7xZzG5Pqqu8hKauw0giC1rg5S6t6+bgyQ0tj0li3IXJAn/tQ9tx5z
         yrMA==
X-Gm-Message-State: APuU4Z9AMpit5BHSWk6Mxs1Q1I91JU8LOFeoLcyGpgE5tYPsf9mOMs0T
	sG1lYlXhAq1Spxe2O22Pay6RSLbVjbmxVv7FBU6jCwjAh5FpprcAXWtbIhYXJ+OB
X-Gm-Gg: AZFdTZcGBdBxjFTgDbBFUuTyoac/rbRHboV0vVZBDkyZJEizrhFQ3UgXoq4PPIfc/VG
	4DpCfia7HlpwdiE285t3CKKDGBTajFHYeNq3ehNYKKeW6xYn88+DsIl2ukSU8Kbo1/CRm6oHv2t
	+FVetFGxAOcNOpEGKuJc7efHLiLJRaw3QyYWKLsCon+mB5jI7UL6FAh7RoDsdgkOOX4Kfy7ca8G
	c0wXrtk2iCdeNTfzL/Wa63f7uHUT8bl/iTM1b1vHn5Z1ABc4g0sWVFDVXGu74O/6cagmT8q/Y9Q
	IEbA5nsV3/QK+n/tWmbwsDhHI/mhKq+SWLN7STI2oobb72JwmlNBKXl1wEZ6kf91MMauj/Zetxl
	2SnhhlysgLgRSk+ixlM4PSZQMa+UKewTtMgZTtoQZ6RJlQ8qbXi3bHsABr5biKQsuVkOmknrAGE
	/jHgYSnq+fAzCW/k6oD1ITbtoYkcyYVzY1qs8Vom3sTqUyulsENIKpaFKlAKVKWb3vpa3sZLpEe
	xUqovZwmzJRfT/98mgU9AfjoGJ6/1cjWVu6jfOVRVEcoiEYXeIggtbd0k7hw3sNMrMK48iRW0tL
	uoZeF3ZLU64sHNiyANyneRugUccba5lkY49IJQ==
X-Received: by 2002:a17:903:3905:b0:2ef:f37c:722 with SMTP id d9443c01a7336-2f1ba135620mr7560335ad.17.1796359910431;
        Thu, 03 Dec 2026 20:51:50 -0800 (PST)
Received: from ysq-QiTianM428-A376 ([111.201.209.250])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791c186sm4363065ad.31.2026.12.03.20.51.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 20:51:50 -0800 (PST)
From: Franklin-Qi <yusq77@gmail.com>
To: ocfs2-devel@lists.linux.dev
Cc: Franklin-Qi <yusq77@gmail.com>,
	Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	Joseph Qi <joseph.qi@linux.alibaba.com>,
	Heming Zhao <heming.zhao@suse.com>,
	linux-mm@kvack.org,
	syzbot+00969d07ff718daa64c0@syzkaller.appspotmail.com
Subject: [PATCH] ocfs2: destroy the jbd2 journal outside journal_shutdown_sem
Date: Fri,  4 Dec 2026 12:51:31 +0800
Message-ID: <20261204045133.110057-1-yusq77@gmail.com>
X-Mailer: git-send-email 2.55.0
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

ocfs2_journal_shutdown() holds journal_shutdown_sem for write across
jbd2_journal_destroy(). Destroying the journal frees its shrinker and
takes shrinker_mutex. That mutex is also held around GFP_KERNEL
allocations, so it ranks above fs_reclaim. ocfs2_evict_inode() takes
the same rwsem for read from reclaim, and lockdep reports:

  journal_shutdown_sem -> shrinker_mutex -> fs_reclaim
    -> journal_shutdown_sem

The journal has already been flushed. Detach j_journal while holding
the rwsem so ocfs2_clear_inode() skips jbd2_journal_release_jbd_inode(),
then destroy the journal after dropping the lock.

Reproduced with the syzbot C reproducer in QEMU (PREEMPT_DYNAMIC, KASAN,
PROVE_LOCKING, 4 GiB). On 007722b8211f, lockdep reports the cycle. With
this patch, the same reproducer completes both unmounts and does not
report it.

Fixes: f277230d002d ("ocfs2: serialize inode journal access with shutdown")
Reported-by: syzbot+00969d07ff718daa64c0@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=00969d07ff718daa64c0
Signed-off-by: Franklin-Qi <yusq77@gmail.com>
---
 fs/ocfs2/inode.c   | 10 +++++-----
 fs/ocfs2/journal.c | 17 +++++++++++++----
 2 files changed, 18 insertions(+), 9 deletions(-)

diff --git a/fs/ocfs2/inode.c b/fs/ocfs2/inode.c
index e225a96d3753..8f8db3528414 100644
--- a/fs/ocfs2/inode.c
+++ b/fs/ocfs2/inode.c
@@ -1318,13 +1318,13 @@ static void ocfs2_clear_inode(struct inode *inode)
 	oi->ip_blkno = 0ULL;
 
 	/*
-	 * ip_jinode is used to track txns against this inode. The journal is
-	 * flushed before it is shut down, so an inode cleaned up after that
-	 * has nothing left to release. Hold the shutdown lock so a journal
-	 * found here stays allocated until the release has finished.
+	 * ip_jinode tracks transactions against this inode. The journal is
+	 * flushed before shutdown and j_journal is cleared under this rwsem
+	 * before jbd2_journal_destroy(), so an inode cleaned up after that
+	 * has nothing left to release.
 	 */
 	down_read(&osb->journal_shutdown_sem);
-	if (osb->journal)
+	if (osb->journal && osb->journal->j_journal)
 		jbd2_journal_release_jbd_inode(osb->journal->j_journal,
 					       &oi->ip_jinode);
 	up_read(&osb->journal_shutdown_sem);
diff --git a/fs/ocfs2/journal.c b/fs/ocfs2/journal.c
index 9c4a48887c9a..f11bc8967a6a 100644
--- a/fs/ocfs2/journal.c
+++ b/fs/ocfs2/journal.c
@@ -1067,6 +1067,7 @@ void ocfs2_journal_shutdown(struct ocfs2_super *osb)
 	int status = 0;
 	struct inode *inode = NULL;
 	int num_running_trans = 0;
+	journal_t *jbd2_journal;
 
 	BUG_ON(!osb);
 
@@ -1116,13 +1117,20 @@ void ocfs2_journal_shutdown(struct ocfs2_super *osb)
 	}
 
 	/*
-	 * Exclude the final JBD2 inode cleanup in ocfs2_clear_inode() while
-	 * the journal is destroyed and freed.
+	 * ocfs2_clear_inode() takes this rwsem from reclaim and releases
+	 * ip_jinode only while j_journal is still set. The journal has
+	 * already been flushed, so an inode evicted from here on has
+	 * nothing to release. Clear the pointer before destroying the
+	 * journal: jbd2_journal_destroy() frees its shrinker under
+	 * shrinker_mutex, which is ordered above fs_reclaim.
 	 */
 	down_write(&osb->journal_shutdown_sem);
+	jbd2_journal = journal->j_journal;
+	journal->j_journal = NULL;
+	up_write(&osb->journal_shutdown_sem);
 
 	/* Shutdown the kernel journal system */
-	if (!jbd2_journal_destroy(journal->j_journal) && !status) {
+	if (!jbd2_journal_destroy(jbd2_journal) && !status) {
 		/*
 		 * Do not toggle if flush was unsuccessful otherwise
 		 * will leave dirty metadata in a "clean" journal
@@ -1131,7 +1139,8 @@ void ocfs2_journal_shutdown(struct ocfs2_super *osb)
 		if (status < 0)
 			mlog_errno(status);
 	}
-	journal->j_journal = NULL;
+
+	down_write(&osb->journal_shutdown_sem);
 
 	OCFS2_I(inode)->ip_open_count--;
 

base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
-- 
2.55.0

