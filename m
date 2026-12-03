Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796301651;
	b=kOHQ+7Pv9kDQzRAQ/hpiCvWr4F7UW3B09aypY55OrCMob7/K1xuwXL23yc/F8NHf7uvy
	 yDg6dL8LBzRihIiRPpzpMg8Db6hBI9twJfAUsz74GN3jIca2iaNXaPVh/E3Ay4t6OHqoI
	 9CZiAC7cIl+/eWckP6vkx0wmIgjlR96UBiR7Fyvn1IRhVtuJ5OBYqz8btDpd9rDmeJ7NK
	 k9bGmfw4Qy7IcFl0hJJJFknvJ0+jlm5Pm/wxNqk3aH23/mRUi+OLqnMiChje/cCWeCzo3
	 IS+3ogu1CttsGE40OZMuNm7w3VvXoshRF9z1o3hwH2Ms9lipJi1Fls2pDfIKU/5oQRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796301651;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=V/bYJE+xludLknIozzRAFtg8oAaSzFeuW/vGd7lp9oU=;
	b=1EeAcC1zLZr7znplgGPWzdBfC0fnIZMH4zgvsxGwC0MX67v8DJ14ueKyZAdIkIv7bkam
	 DLRj44EHuN1jAfuX1pAew5ti3YRjIzD65r9UxmLq+GkHverNbkdZZS4dfb6fIWAoAK/vQ
	 irFIgvVjj0DjY0T+mtU5AZvkUAFhrcm92ypi5Psibsjtw4gB7hTy0n1wwdWk9vIUuvBDZ
	 TdRm+YQQYELlNv/h2GxPHStdj1h+Ep3i9Nl5VK9Eh4NtF5QpaGdpm5kL7if/b14J7JMIc
	 gx9vElbzF+Dgns8i1EcAdBSNqf/vLo5l9gsDIvSXzMKpU5LWuVO0xwojQjcwk12pkZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=NV9zWH+Y;
	arc=none smtp.remote-ip=115.124.30.133
Received: from out30-133.freemail.mail.aliyun.com (out30-133.freemail.mail.aliyun.com [115.124.30.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14295606A68D
	for <ocfs2-devel@lists.linux.dev>; Thu,  3 Dec 2026 12:40:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14295606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=NV9zWH+Y
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796301644; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=V/bYJE+xludLknIozzRAFtg8oAaSzFeuW/vGd7lp9oU=;
	b=NV9zWH+Y1h+NdllYFvsX9U5Wd6d8gyFdV6FYVPRv8xM6M66AWYnZ/3hBo5C6/N/PvTwOkuplbxbVmaTSJjSrPbjeh26cobM5apHX8+nIDy02nnlh/AYzSZhDK40GHOKarV8R6ufJJTk/ysWTfJBO3LTMXBuwJmd7X98OVLtdmFc=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R441e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XGEFrD8_1796301643;
Received: from localhost(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XGEFrD8_1796301643 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 03 Dec 2026 20:40:43 +0800
From: Joseph Qi <joseph.qi@linux.alibaba.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Heming Zhao <heming.zhao@suse.com>,
	hch@lst.de
Cc: Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	ocfs2-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Joseph Qi <joseph.qi@linux.alibaba.com>
Subject: [PATCH v16 04/10] ocfs2: refactor ocfs2_lock_allocators() and add a dio variant
Date: Thu,  3 Dec 2026 20:40:31 +0800
Message-Id: <20261203124037.4112319-5-joseph.qi@linux.alibaba.com>
X-Mailer: git-send-email 2.39.3
In-Reply-To: <20261203124037.4112319-1-joseph.qi@linux.alibaba.com>
References: <20261203124037.4112319-1-joseph.qi@linux.alibaba.com>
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

From: Heming Zhao <heming.zhao@suse.com>

ocfs2_lock_allocators() derives the worst case number of extent records
from clusters_to_add + 2 * extents_to_split, which assumes the caller
inserts one record per cluster.  A direct write does not: it allocates its
whole contiguous range with a single ocfs2_add_inode_data() call, and
ocfs2_add_clusters_in_btree() makes exactly one ocfs2_insert_extent()
call, so at most one record is added.  It does not split an extent either,
because unwritten extents are converted when the io is done.

Factor the reservation into __ocfs2_lock_allocators() taking
max_recs_needed directly.  ocfs2_lock_allocators() keeps its current
computation, and ocfs2_lock_allocators_dio() passes one record when there
is anything to allocate.

Reserving metadata is still driven by ocfs2_num_free_extents(), which
counts the free records in the rightmost leaf - the same block
ocfs2_figure_insert_type() tests - so a tree that needs to grow still gets
a metadata reservation.

No functional change for existing callers.

Co-developed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Heming Zhao <heming.zhao@suse.com>
---
 fs/ocfs2/suballoc.c | 50 +++++++++++++++++++++++++++++++++++++++------
 fs/ocfs2/suballoc.h |  5 +++++
 2 files changed, 49 insertions(+), 6 deletions(-)

diff --git a/fs/ocfs2/suballoc.c b/fs/ocfs2/suballoc.c
index 23c9fbb31cbd1..8c7e7b50efbc9 100644
--- a/fs/ocfs2/suballoc.c
+++ b/fs/ocfs2/suballoc.c
@@ -3242,15 +3242,20 @@ int ocfs2_release_clusters(handle_t *handle,
  *
  * File systems which don't support holes call this from
  * ocfs2_extend_allocation().
+ *
+ * @clusters_to_add is the number of data clusters to reserve.
+ * @max_recs_needed is the worst case number of extent records this
+ * allocation can add.  It is not always @clusters_to_add: a direct write
+ * inserts its whole contiguous range with one ocfs2_add_inode_data() call.
  */
-int ocfs2_lock_allocators(struct inode *inode,
-			  struct ocfs2_extent_tree *et,
-			  u32 clusters_to_add, u32 extents_to_split,
-			  struct ocfs2_alloc_context **data_ac,
-			  struct ocfs2_alloc_context **meta_ac)
+static int __ocfs2_lock_allocators(struct inode *inode,
+				   struct ocfs2_extent_tree *et,
+				   u32 clusters_to_add,
+				   u32 max_recs_needed,
+				   struct ocfs2_alloc_context **data_ac,
+				   struct ocfs2_alloc_context **meta_ac)
 {
 	int ret = 0, num_free_extents;
-	unsigned int max_recs_needed = clusters_to_add + 2 * extents_to_split;
 	struct ocfs2_super *osb = OCFS2_SB(inode->i_sb);
 
 	*meta_ac = NULL;
@@ -3314,6 +3319,39 @@ int ocfs2_lock_allocators(struct inode *inode,
 	return ret;
 }
 
+/*
+ * Reserve for an allocation which may add one extent record per cluster.  A
+ * buffered write inserts each cluster separately, and splitting an unwritten
+ * extent can add two more records.
+ */
+int ocfs2_lock_allocators(struct inode *inode,
+			  struct ocfs2_extent_tree *et,
+			  u32 clusters_to_add, u32 extents_to_split,
+			  struct ocfs2_alloc_context **data_ac,
+			  struct ocfs2_alloc_context **meta_ac)
+{
+	return __ocfs2_lock_allocators(inode, et, clusters_to_add,
+				       clusters_to_add + 2 * extents_to_split,
+				       data_ac, meta_ac);
+}
+
+/*
+ * A direct write allocates its whole contiguous range with a single
+ * ocfs2_add_inode_data() call, which inserts at most one extent record, and
+ * it does not split an extent here (unwritten extents are converted when the
+ * io is done).
+ */
+int ocfs2_lock_allocators_dio(struct inode *inode,
+			      struct ocfs2_extent_tree *et,
+			      u32 clusters_to_add,
+			      struct ocfs2_alloc_context **data_ac,
+			      struct ocfs2_alloc_context **meta_ac)
+{
+	return __ocfs2_lock_allocators(inode, et, clusters_to_add,
+				       clusters_to_add ? 1 : 0,
+				       data_ac, meta_ac);
+}
+
 /*
  * Read the inode specified by blkno to get suballoc_slot and
  * suballoc_bit.
diff --git a/fs/ocfs2/suballoc.h b/fs/ocfs2/suballoc.h
index 6042abc032f96..b1b725857fc6e 100644
--- a/fs/ocfs2/suballoc.h
+++ b/fs/ocfs2/suballoc.h
@@ -203,6 +203,11 @@ int ocfs2_lock_allocators(struct inode *inode, struct ocfs2_extent_tree *et,
 			  u32 clusters_to_add, u32 extents_to_split,
 			  struct ocfs2_alloc_context **data_ac,
 			  struct ocfs2_alloc_context **meta_ac);
+int ocfs2_lock_allocators_dio(struct inode *inode,
+			      struct ocfs2_extent_tree *et,
+			      u32 clusters_to_add,
+			      struct ocfs2_alloc_context **data_ac,
+			      struct ocfs2_alloc_context **meta_ac);
 
 int ocfs2_test_inode_bit(struct ocfs2_super *osb, u64 blkno, int *res);
 
-- 
2.39.3

