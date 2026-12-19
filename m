Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797648041;
	b=p9CUY22lrf1SjAmzkbWWB1Ni8OZnhgtEfBJk9pIsxRUKyzxttHkHjGflRI4p5PlY1t0i
	 9azXTubUKvkdnHkJhL8YGTJqNfExd1XPNslb46MeLMQ2NSuTzWIL316D0lf/ls0Gyj2CI
	 TFbuOVR3GGzdwXiM2CYC2LAUYq4SzR4fBlHtDieXbyshO7+HVwLxfWu9OPLzkD4GbMm3Z
	 MbozKwMZmAeykBahtYo49FPL6GzOXJTXM1zDByleITr30O9/d1kEIbm/s+xuUjwfrSrGt
	 DZkSaWMLP1JaqyRVMAKD2LrhvS86RH9ODDyEB9CPAkpldr8SvrI1fBsc7CuOKL/TfmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797648041;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CWDi1trnV5t0WCSJEvkkNAiYzCYy526b+CzPQ2VzqH8=;
	b=WXXhF/iRgheeU8FgEUeOyqLUbRl3TFCyiT+BT7cXxesmyzhEeNKQ61HpgxVut+UdS1DD
	 8PxGQhVtOvXStHHvuV59/Q1tKG3tVJq4JjsZXuETGKEFSceWO+pWMYK5w676OJrnJ0BQH
	 i0l8tOdJvR5S7oRdF3tqBp4bHBPORh2KnpsSGvYMEBvnTnBu7GEHMaBJ2u6pds5Nf/Fld
	 L9kr2Fw6fP64CRKNIMukmi0MK25vc4c6nm4eql9fkMvo4CSqxuJ88HJTNukmfz7DJgI/A
	 sX19/dp/QcrWD5pzt6gO/hNUoXTLynOUUNw32VIG+UwqMxJOYzAVoBGhpS6IKSCGsKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=XzgMJRpA;
	arc=none smtp.remote-ip=115.124.30.118
Received: from out30-118.freemail.mail.aliyun.com (out30-118.freemail.mail.aliyun.com [115.124.30.118])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C89B3606A332
	for <ocfs2-devel@lists.linux.dev>; Sat, 19 Dec 2026 02:40:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C89B3606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=XzgMJRpA
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797648033; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=CWDi1trnV5t0WCSJEvkkNAiYzCYy526b+CzPQ2VzqH8=;
	b=XzgMJRpActrQUz9rlYxGCtfqFi7vKoQLoM4lFw2QAvGReXaQM3F7W4MGoOEY7PEchY7jkWGBTdqtWtR5FzPCdxIDqn7quL3FYrKgItjZtFAb4/gmoJknYd+Q/Gnc6eo8AiJy+BjcwxMLRTmO3erBQ4BhOz1+V2TF2eCVo3eR1sM=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R121e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=9;SR=0;TI=SMTPD_---0XHfmCSp_1797648031;
Received: from localhost(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XHfmCSp_1797648031 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sat, 19 Dec 2026 10:40:32 +0800
From: Joseph Qi <joseph.qi@linux.alibaba.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Heming Zhao <heming.zhao@suse.com>
Cc: Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	ocfs2-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Joseph Qi <joseph.qi@linux.alibaba.com>,
	Yifan Deng <cucdylandeng@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ocfs2: uncache and release quota block on extension error path
Date: Sat, 19 Dec 2026 10:40:24 +0800
Message-Id: <20261219024024.495494-1-joseph.qi@linux.alibaba.com>
X-Mailer: git-send-email 2.39.3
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

ocfs2_extend_local_quota_file() marks the newly mapped quota block
uptodate in the inode metadata cache before it starts the journal
transaction.  When ocfs2_start_trans() or a later step fails, the error
path returns without uncaching the block and without advancing
oinfo->dqi_blocks.  The i_size growth has already been committed in its
own transaction, so the next quota allocation maps the same logical
block to the same physical block, and ocfs2_set_new_buffer_uptodate()
hits

  kernel BUG at fs/ocfs2/uptodate.c:509!
  BUG_ON(ocfs2_buffer_cached(ci, bh))

This is the same bug class that commit 737f34137844 ("ocfs2: uncache
inode which has failed entering the group") fixed in ocfs2_group_add();
the local quota paths never got the same treatment.  It triggers on a
clean mkfs.ocfs2 image with no on-disk corruption, so the mount-time
count validation in commit b10ef5d2c208 ("ocfs2: validate chunk and
block counts of the local quota file") does not cover it.

ocfs2_local_quota_add_chunk() has the same stale-cache problem: its
error path releases bh/dbh but never uncaches them, so a failure after
ocfs2_set_new_buffer_uptodate() but before dqi_blocks is advanced leaves
the blocks cached for the next attempt.

Uncache the block(s) on the error paths of both functions, mirroring
737f34137844.  In ocfs2_extend_local_quota_file() also start the
transaction before caching the block, initialize bh to NULL and brelse
it on the success path (it was leaked on every call).  In
ocfs2_local_quota_add_chunk() brelse dbh on success as well; only bh is
retained as the chunk header.

Reported-by: Yifan Deng <cucdylandeng@gmail.com>
Link: https://lore.kernel.org/ocfs2-devel/20261218074937.3364500-1-cucdylandeng@gmail.com/
Fixes: 0e7f387bf386 ("ocfs2: Initialize blocks allocated to local quota file")
Cc: <stable@vger.kernel.org>
Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
---
 fs/ocfs2/quota_local.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/fs/ocfs2/quota_local.c b/fs/ocfs2/quota_local.c
index 5a241d465f46..18e3d0bc4241 100644
--- a/fs/ocfs2/quota_local.c
+++ b/fs/ocfs2/quota_local.c
@@ -1112,10 +1112,15 @@ static struct ocfs2_quota_chunk *ocfs2_local_quota_add_chunk(
 	list_add_tail(&chunk->qc_chunk, &oinfo->dqi_chunk);
 	chunk->qc_headerbh = bh;
 	*offset = 0;
+	brelse(dbh);
 	return chunk;
 out_trans:
 	ocfs2_commit_trans(OCFS2_SB(sb), handle);
 out:
+	if (bh)
+		ocfs2_remove_from_cache(INODE_CACHE(lqinode), bh);
+	if (dbh)
+		ocfs2_remove_from_cache(INODE_CACHE(lqinode), dbh);
 	brelse(bh);
 	brelse(dbh);
 	kmem_cache_free(ocfs2_qf_chunk_cachep, chunk);
@@ -1135,7 +1140,7 @@ static struct ocfs2_quota_chunk *ocfs2_extend_local_quota_file(
 	struct ocfs2_local_disk_chunk *dchunk;
 	int epb = ol_quota_entries_per_block(sb);
 	unsigned int chunk_blocks;
-	struct buffer_head *bh;
+	struct buffer_head *bh = NULL;
 	u64 p_blkno;
 	int status;
 	handle_t *handle;
@@ -1178,7 +1183,6 @@ static struct ocfs2_quota_chunk *ocfs2_extend_local_quota_file(
 		mlog_errno(status);
 		goto out;
 	}
-	ocfs2_set_new_buffer_uptodate(INODE_CACHE(lqinode), bh);
 
 	/* Local quota info, chunk header and the new block we initialize */
 	handle = ocfs2_start_trans(OCFS2_SB(sb),
@@ -1189,6 +1193,8 @@ static struct ocfs2_quota_chunk *ocfs2_extend_local_quota_file(
 		mlog_errno(status);
 		goto out;
 	}
+	ocfs2_set_new_buffer_uptodate(INODE_CACHE(lqinode), bh);
+
 	/* Zero created block */
 	status = ocfs2_journal_access_dq(handle, INODE_CACHE(lqinode), bh,
 				 OCFS2_JOURNAL_ACCESS_CREATE);
@@ -1230,10 +1236,15 @@ static struct ocfs2_quota_chunk *ocfs2_extend_local_quota_file(
 		goto out;
 	}
 	*offset = chunk_blocks * epb;
+	brelse(bh);
 	return chunk;
 out_trans:
 	ocfs2_commit_trans(OCFS2_SB(sb), handle);
 out:
+	if (bh) {
+		ocfs2_remove_from_cache(INODE_CACHE(lqinode), bh);
+		brelse(bh);
+	}
 	return ERR_PTR(status);
 }
 
-- 
2.39.3

