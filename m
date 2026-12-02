Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222122;
	b=hPVSuo56s1xn8EH+y64DF+A4OvaFNSsKe1LSettGRp4Gq03Kar6yr4oRvgZN1mqfABtx
	 h/WOHloKm2J5yObkmE7ZNu6F3qCaK723dLt7vfJs4ipUdxJVjhq6GgGSlW7iVknejWS5b
	 hZdvKako0jgvvY4m5Byl1x8cuuVIMznWdsdVkbz3vnFknRd+nPi2XNToEsezZ4EpGJ2Af
	 DgL1hokxzgUTse+ZEU80Ky5s7nbNtfu8CjzGZTu6Lr8KqJSaGH59/FLdInsCWODC6FKUm
	 zELa9kivWck/C3K7NkNA4+t+OQQ6QapLBUMYqFL4xTgraC1R1vWmS0RCD3G4sQzJwzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222122;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LP9a+G4CR1ngswfRAzswEWz95KT5xBQaWv6ZlOcryXg=;
	b=CqFts07WFin0NrMj1Gs36DqcQhmm8WyCyDhs0v988G/bP73HOpYMscw0ONoLvPKxzqgR
	 9Yw0sF+GbRAt+DSnoI1OeWeHlTekS0z80G3AMA7co8UOZxl5P013nkeAq7Lq0AJp+Dg1q
	 w+UVoNiimeHD2umaI+GT79pwH3YmkVoI4pLP+O0CztSpS0gWGEgGhoUbo3zXT+xidXnj2
	 ro/LRs6G+Ta8amnSmixElWiiRsJMvXdIuS6if8EPOYTLKFUINg2uX9pD1zvZoonNAP3Fk
	 ToFYR+CesQeo2j/U+IqbDePCbMja8AXtIw3oA7T/NNawyB3QYOILjfv0gTQI6H/r9sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=LrUQ0RbS;
	arc=none smtp.remote-ip=115.124.30.112
Received: from out30-112.freemail.mail.aliyun.com (out30-112.freemail.mail.aliyun.com [115.124.30.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6716D606A681
	for <ocfs2-devel@lists.linux.dev>; Wed,  2 Dec 2026 14:35:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6716D606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=LrUQ0RbS
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796222119; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=LP9a+G4CR1ngswfRAzswEWz95KT5xBQaWv6ZlOcryXg=;
	b=LrUQ0RbSu6bjswub6lUqs2wzNnkhYQUZXSAdJXCGx8Nb9O18neWAStwtUH1gURqADf/B2Sr/Yy13l7bCfI6eMAKRHVNLJJJ2z6HZGxx1fg6hE4yb4bZPCAT9/GvEeJqeU85OHw6ENA4reG6chRnjy/Ft5maFGvOU+Jwr+4lSRzQ=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R101e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XGBGYuq_1796222118;
Received: from localhost(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XGBGYuq_1796222118 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 02 Dec 2026 22:35:18 +0800
From: Joseph Qi <joseph.qi@linux.alibaba.com>
To: hch@lst.de,
	Heming Zhao <heming.zhao@suse.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	ocfs2-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Joseph Qi <joseph.qi@linux.alibaba.com>
Subject: [RFC PATCH v15 10/10] ocfs2: make buffered writes wait for in-flight direct writes
Date: Wed,  2 Dec 2026 22:35:07 +0800
Message-Id: <20261202143507.1754776-11-joseph.qi@linux.alibaba.com>
X-Mailer: git-send-email 2.39.3
In-Reply-To: <20261202143507.1754776-1-joseph.qi@linux.alibaba.com>
References: <20261202143507.1754776-1-joseph.qi@linux.alibaba.com>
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

ocfs2_unwritten_check() lets a buffered write skip zeroing and unwritten
conversion for a cluster that an in-flight direct write has put on
ip_unwritten_list, on the assumption that the dio will convert it.  The
dio only converts the range it actually completed, and converts nothing
at all when it fails, so a dio which ends short or errors leaves the
cluster unwritten while the buffered data sits in a dirty folio.  Once
that folio is written back and evicted the data reads back as zeroes.

Wait for foreign entries on ip_unwritten_wq before taking any lock in
ocfs2_write_begin(), the same way ocfs2_dio_wr_map_blocks() already does.
The wait must be outside ip_alloc_sem and the inode cluster lock because
ocfs2_dio_end_io_write() takes both to convert.  Every caller holds
i_rwsem and entries are only added under it, so the set can only shrink
and no retry loop is needed.  The folio is not locked yet at this point,
so there is no ordering conflict with ocfs2_grab_folios_direct().

page_mkwrite is deliberately left alone.  It holds no i_rwsem, so entries
can appear between the wait and taking ip_alloc_sem, and it is reachable
through get_user_pages() from bio_iov_iter_get_pages() when the dio
source buffer is an mmap of the same file.  Waiting there with no owner
would match the dio's own entries, which are only removed at end_io, and
deadlock against itself.  The mmap window therefore remains open and
needs a way to exclude the current task's own in-flight dio first.

Fixes: 4506cfb6f8ca ("ocfs2: record UNWRITTEN extents when populate write desc")
Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
---
 fs/ocfs2/aops.c | 65 +++++++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 63 insertions(+), 2 deletions(-)

diff --git a/fs/ocfs2/aops.c b/fs/ocfs2/aops.c
index c2943bc339144..9e07a07db4fac 100644
--- a/fs/ocfs2/aops.c
+++ b/fs/ocfs2/aops.c
@@ -2582,6 +2582,39 @@ int ocfs2_write_begin_nolock(struct address_space *mapping,
 	return ret;
 }
 
+/*
+ * Wait for direct writes still in flight on [pos, pos + len) to finish.
+ * A buffered write must not defer its zeroing to a dio which may never
+ * convert the cluster: if that dio ends short or fails, the cluster stays
+ * unwritten on disk and the buffered data reads back as zeroes.
+ *
+ * Must be called without ip_alloc_sem or the inode cluster lock held,
+ * because ocfs2_dio_end_io_write() takes both to convert.  i_rwsem is held
+ * by every caller and all entries are added under it, so the set can only
+ * shrink while we wait and no retry is needed.
+ */
+static int ocfs2_wait_foreign_unwritten(struct inode *inode, loff_t pos,
+					unsigned int len)
+{
+	struct ocfs2_inode_info *oi = OCFS2_I(inode);
+	struct ocfs2_super *osb = OCFS2_SB(inode->i_sb);
+	/*
+	 * An extending write zeroes the gap from i_size, so wait on the
+	 * cluster containing i_size too: a dio there may still convert it
+	 * after ocfs2_zero_extend() skipped it as unwritten, exposing the
+	 * unzeroed tail below the new i_size.
+	 */
+	u32 cstart = min_t(loff_t, pos, i_size_read(inode)) >>
+		     osb->s_clustersize_bits;
+	u32 cend = ocfs2_clusters_for_bytes(inode->i_sb, pos + len);
+
+	if (!ocfs2_dio_foreign_unwritten(oi, cstart, cend, NULL))
+		return 0;
+
+	return wait_event_killable(oi->ip_unwritten_wq,
+			!ocfs2_dio_foreign_unwritten(oi, cstart, cend, NULL));
+}
+
 static int ocfs2_write_begin(const struct kiocb *iocb,
 			     struct address_space *mapping,
 			     loff_t pos, unsigned len,
@@ -2591,6 +2624,10 @@ static int ocfs2_write_begin(const struct kiocb *iocb,
 	struct buffer_head *di_bh = NULL;
 	struct inode *inode = mapping->host;
 
+	ret = ocfs2_wait_foreign_unwritten(inode, pos, len);
+	if (ret)
+		return ret;
+
 	ret = ocfs2_inode_lock(inode, &di_bh, 1);
 	if (ret) {
 		mlog_errno(ret);
@@ -2915,6 +2952,7 @@ static int ocfs2_write_end(const struct kiocb *iocb,
 int ocfs2_dio_zero_eof(struct inode *inode, loff_t pos, size_t count)
 {
 	struct ocfs2_inode_info *oi = OCFS2_I(inode);
+	struct ocfs2_super *osb = OCFS2_SB(inode->i_sb);
 	struct buffer_head *di_bh = NULL;
 	int ret;
 	loff_t isize = i_size_read(inode);
@@ -2927,9 +2965,32 @@ int ocfs2_dio_zero_eof(struct inode *inode, loff_t pos, size_t count)
 	 * volume there is nothing to do here and no need to take the cluster
 	 * lock. The non-sparse path below always has allocation work left.
 	 */
-	if (ocfs2_sparse_alloc(OCFS2_SB(inode->i_sb)) && pos <= isize)
+	if (ocfs2_sparse_alloc(osb) && pos <= isize)
 		return 0;
 
+	/*
+	 * An in-flight dio may own an unwritten cluster in the gap [i_size,
+	 * pos).  ocfs2_zero_extend() skips unwritten clusters, so that dio
+	 * would later convert the cluster to written with its tail past
+	 * i_size never zeroed, exposing stale blocks once this write extends
+	 * i_size beyond it.  Wait for those dios to finish first: afterwards
+	 * the cluster is either written (and gets zeroed here) or unwritten
+	 * and unowned (and stays unwritten, reading as zeroes).  i_rwsem is
+	 * held, so no new dio records clusters while we wait and the set only
+	 * shrinks.  Wait before taking the inode lock and ip_alloc_sem, which
+	 * ->end_io() needs to convert.
+	 */
+	if (pos > isize) {
+		u32 cstart = isize >> osb->s_clustersize_bits;
+		u32 cend = ocfs2_clusters_for_bytes(inode->i_sb, pos);
+
+		ret = wait_event_killable(oi->ip_unwritten_wq,
+				!ocfs2_dio_foreign_unwritten(oi, cstart, cend,
+							     NULL));
+		if (ret)
+			return ret;
+	}
+
 	ret = ocfs2_inode_lock(inode, &di_bh, 1);
 	if (ret) {
 		mlog_errno(ret);
@@ -2937,7 +2998,7 @@ int ocfs2_dio_zero_eof(struct inode *inode, loff_t pos, size_t count)
 	}
 
 	down_write(&oi->ip_alloc_sem);
-	if (ocfs2_sparse_alloc(OCFS2_SB(inode->i_sb)))
+	if (ocfs2_sparse_alloc(osb))
 		ret = ocfs2_zero_tail(inode, di_bh, pos);
 	else
 		ret = ocfs2_expand_nonsparse_inode(inode, di_bh, pos, count,
-- 
2.39.3

