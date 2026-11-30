Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.110
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032973;
	b=ND1i7brwUbsS4yLdEQDGwnwMJ/8ykDEk958jpUS/kQNWesR+fSkBHr0He1qNpBdfNYbN
	 7J+i/YKAm5PnoqteBUNE0j3QmcWsLH3Lt6zoixrHkfLFso26EiSEKWHXyhv/6tK5ZyVFa
	 zwmczHSuxbSLXW2GOisBxay+AC5p+UkMXKP4GB6im5D0egvY6pCM2trQCpyQBpwFJGVGN
	 1+J+O6gZxAMud0OeDI8hFDVDTO/8AKcxJgycUD9aHzsffPHQ0i67EW1vJtHMPqlGzuQ8/
	 y2HaQ6jMGxf6jkE7bKI6OEgijW8Z6y+9MK7tHpNHVSEEBSqijZP7l6LQ9XyUqh7GzOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032973;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PeXjSo1MaLQ2R0Pa19ZQp0jeN0BCY5fIVf+g3cHG6oU=;
	b=z0JVOazHDtyo6Vymzf5WVvJNjZMWREp3Haxi++CWW1VFchEq5ZS3gx2Zs2BMDkB2gkiW
	 E9xPgaubJqnAlPyQd5UEAHyLXthKVq5xkxqjvISkICEb2OMvCqRRY9GAFuen+2MxQCwtz
	 dqlwaqZtsBfccwNTftwk+fcarPYITaXwjwjP1+LX1iJUVAe7tkIePAtKqAuaqsVax0Yrb
	 IB33DJ89BjNHRaXO8tZNw3Vt0s0CEQaAUaZ0NDVfo6HMdpDjxvu0qg1SZOAPnJGpswsVW
	 CBhEU6q35BhYdhLjF54KxfxaGEjEINWXDLaEh+XWMTYQ1LjoOMkZll8nSusKq1SU/6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=qQMPQvhq;
	arc=none smtp.remote-ip=115.124.30.110
Received: from out30-110.freemail.mail.aliyun.com (out30-110.freemail.mail.aliyun.com [115.124.30.110])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D5AE606A320
	for <ocfs2-devel@lists.linux.dev>; Mon, 30 Nov 2026 10:02:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D5AE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=qQMPQvhq
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796032964; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=PeXjSo1MaLQ2R0Pa19ZQp0jeN0BCY5fIVf+g3cHG6oU=;
	b=qQMPQvhqOCfCRjvN8dHFJN8TKXVskCke+ZgMwidKylDwoA6pTqtk2WEvRd84BEDV0ejXnKvmzkxGOwhutzzetJcksJgz6mKYR/A+ueXDXKSj4IZGkaLBjafg3qWhB0Fox9P4jF+MqUTHgLUaS85/bQdIXwXQNd19SS9RavxMlAY=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R101e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033032089153;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XFjErQT_1796032963;
Received: from localhost(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XFjErQT_1796032963 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 30 Nov 2026 18:02:44 +0800
From: Joseph Qi <joseph.qi@linux.alibaba.com>
To: Heming Zhao <heming.zhao@suse.com>,
	hch@lst.de
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	ocfs2-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Joseph Qi <joseph.qi@linux.alibaba.com>
Subject: [RFC PATCH v13 08/10] ocfs2: keep sub-page overwrites of written blocks on direct I/O
Date: Mon, 30 Nov 2026 18:02:01 +0800
Message-Id: <20261130100203.383093-9-joseph.qi@linux.alibaba.com>
X-Mailer: git-send-email 2.39.3
In-Reply-To: <20261130100203.383093-1-joseph.qi@linux.alibaba.com>
References: <20261130100203.383093-1-joseph.qi@linux.alibaba.com>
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

ocfs2_should_use_dio() demotes every non-page-aligned write to buffered
I/O when i_blocksize(inode) < PAGE_SIZE.  The zeroing hazard it guards
against only exists when a partial block at either end is a hole or an
unwritten extent, or the write extends the file; a pure in-place
overwrite of already-written blocks needs no zeroing at all.  On 16K or
64K page kernels every ocfs2 file system has blocksize < PAGE_SIZE, so
all sub-page O_DIRECT overwrites were taking an exclusive rw lock,
failing IOCB_NOWAIT and going through page-cache writeback.

Probe the partial blocks at both ends with a no-create lookup and demote
only when one of them is not already mapped and written, or the write
extends i_size.

Do this only at the second ocfs2_should_use_dio() call site, after
generic_write_checks() has resolved O_APPEND and clamped the length and
ocfs2_prepare_inode_for_write() has refreshed the inode.  At the first
site ki_pos and count are not final, so the range cannot be probed
there; leaving it undemoted is safe because the buffered path upgrades
the rw lock later.

That second call site is added here.  A write demoted after
generic_write_checks() has already been handed a PR rw lock by the first
evaluation, and the buffered write it falls into needs EX, so it goes
through ocfs2_dio_upgrade_rw_lock() like the other fallback paths.

The rw lock is held across the probe, so no other node can punch or
truncate the range underneath it.

Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
---
 fs/ocfs2/aops.c | 42 ++++++++++++++++++++++++++++++++++++++++++
 fs/ocfs2/aops.h |  2 ++
 fs/ocfs2/file.c | 46 +++++++++++++++++++++++++++++++---------------
 3 files changed, 75 insertions(+), 15 deletions(-)

diff --git a/fs/ocfs2/aops.c b/fs/ocfs2/aops.c
index 66be8ae74b6f6..6e5d5a4f976f7 100644
--- a/fs/ocfs2/aops.c
+++ b/fs/ocfs2/aops.c
@@ -2828,6 +2828,48 @@ int ocfs2_dio_zero_eof(struct inode *inode, loff_t pos, size_t count)
 	return ret;
 }
 
+/*
+ * A direct write which does not cover whole pages leaves the rest of the
+ * page untouched, and iomap only zeroes the padding up to the file system
+ * block size.  That is safe only when the partial blocks at both ends are
+ * already allocated and written; a hole or an unwritten extent there would
+ * expose stale data once the cluster is marked written.  Let buffered I/O
+ * handle those.
+ *
+ * Called with the rw lock held, so no other node can punch or truncate the
+ * range underneath us.
+ */
+bool ocfs2_dio_subpage_needs_buffered(struct inode *inode, loff_t pos,
+				      size_t count, bool nowait)
+{
+	unsigned int blkbits = inode->i_blkbits;
+	struct ocfs2_map_block map;
+	int ret;
+
+	if (i_blocksize(inode) >= PAGE_SIZE)
+		return false;
+	if (IS_ALIGNED(pos, PAGE_SIZE) && IS_ALIGNED(pos + count, PAGE_SIZE))
+		return false;
+	if (pos + count > i_size_read(inode))
+		return true;
+
+	map.lblk = pos >> blkbits;
+	map.len = 1;
+	map.flags = 0;
+	ret = ocfs2_lock_map_blocks(inode, &map, 0, nowait);
+	if (ret || !(map.flags & OCFS2_MAP_MAPPED))
+		return true;
+
+	map.lblk = (pos + count - 1) >> blkbits;
+	map.len = 1;
+	map.flags = 0;
+	ret = ocfs2_lock_map_blocks(inode, &map, 0, nowait);
+	if (ret || !(map.flags & OCFS2_MAP_MAPPED))
+		return true;
+
+	return false;
+}
+
 /*
  * The most a single mapping handed out for a direct write spans.
  * It bounds the memory of the write context, one descriptor per
diff --git a/fs/ocfs2/aops.h b/fs/ocfs2/aops.h
index c3e5df96fca47..b036736e7777a 100644
--- a/fs/ocfs2/aops.h
+++ b/fs/ocfs2/aops.h
@@ -51,6 +51,8 @@ int ocfs2_size_fits_inline_data(struct buffer_head *di_bh, u64 new_size);
 int ocfs2_get_block(struct inode *inode, sector_t iblock,
 		    struct buffer_head *bh_result, int create);
 int ocfs2_dio_zero_eof(struct inode *inode, loff_t pos, size_t count);
+bool ocfs2_dio_subpage_needs_buffered(struct inode *inode, loff_t pos,
+				      size_t count, bool nowait);
 void ocfs2_dio_clear_orphan(struct inode *inode);
 int ocfs2_map_blocks(struct inode *inode, struct ocfs2_map_block *map,
 		    int flags);
diff --git a/fs/ocfs2/file.c b/fs/ocfs2/file.c
index 2e4973db105f3..ee715d12cb993 100644
--- a/fs/ocfs2/file.c
+++ b/fs/ocfs2/file.c
@@ -2425,21 +2425,6 @@ static bool ocfs2_should_use_dio(struct kiocb *iocb, struct iov_iter *iter,
 	    !ocfs2_supports_append_dio(osb))
 		return false;
 
-	/*
-	 * A direct write which does not cover whole pages leaves the rest of
-	 * the page untouched. iomap only zeroes the padding up to the file
-	 * system block size, so on a file system with a block size smaller
-	 * than the page size the untouched blocks would expose stale data
-	 * once the cluster is marked written. Let buffered I/O handle it.
-	 *
-	 * TODO: Avoid unnecessarily demoting in-place sub-page overwrites
-	 * to buffered I/O when i_blocksize(inode) < PAGE_SIZE.
-	 */
-	if (iov_iter_rw(iter) == WRITE && i_blocksize(inode) < PAGE_SIZE &&
-	    (!IS_ALIGNED(iocb->ki_pos, PAGE_SIZE) ||
-	     !IS_ALIGNED(iocb->ki_pos + iter->count, PAGE_SIZE)))
-		return false;
-
 	return true;
 }
 
@@ -2582,6 +2567,37 @@ static ssize_t ocfs2_file_write_iter(struct kiocb *iocb,
 		goto out;
 	}
 
+	/*
+	 * generic_write_checks() has moved ki_pos to i_size for O_APPEND and
+	 * clamped the length, and ocfs2_prepare_inode_for_write() has
+	 * refreshed i_size and the inode flags under the cluster lock.  The
+	 * decisions taken before them can be stale, take them again with what
+	 * the I/O is actually going to use.
+	 */
+	if (direct_io) {
+		use_dio = ocfs2_should_use_dio(iocb, from, inode);
+
+		/*
+		 * Only now are ki_pos and the length final, so this is where
+		 * a sub-page write can be checked against the blocks it will
+		 * actually touch.  A pure overwrite of written blocks stays
+		 * direct; anything needing zeroing goes buffered.
+		 */
+		if (use_dio && iov_iter_rw(from) == WRITE &&
+		    ocfs2_dio_subpage_needs_buffered(inode, iocb->ki_pos,
+						     iov_iter_count(from),
+						     nowait))
+			use_dio = false;
+
+		/* An extending write has to hold the rw lock EX */
+		if (use_dio && rw_level == 0 && !nowait &&
+		    iocb->ki_pos + count > i_size_read(inode)) {
+			ret = ocfs2_dio_upgrade_rw_lock(inode, &rw_level);
+			if (ret)
+				goto out;
+		}
+	}
+
 	ret = kiocb_modified(iocb);
 	if (ret < 0)
 		goto out;
-- 
2.39.3

