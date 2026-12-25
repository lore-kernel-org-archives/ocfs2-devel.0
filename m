Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.206.16.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798185557;
	b=yxUv/jQQUmzEm2GviplfDK6gYchYcaroRMVqWP95Vy8jfccx8LgZDyG5RgDUZeiLSpfp
	 3VI3Rq1zQ9TFXzMkBhoRS54EWJt3RVGfRrD+3pnQYkeimKp8tcVQw1RUjXWpnDfHamkP3
	 tRnS5BA4CpkKLjHE5Nod5mgVikPvYXN/xiPi7tlolazwLMOXYTDvb0s6nVj3evxQ4P/HO
	 njkT/Xur+dG/hIFbZhLY++L08GxRvKeQehisuwAVqv57GxgZqFmxt2ebzLiWHKQiH1jCS
	 jKst4hIr7GIAwhf8waSAZhsc7qBxie3yv1JtM4ZKbkmMuBAUi3aUDw5ev8xAM6okD8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798185557;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=rnDJrxzny32UOlDRt+K90m2PGdCFYU66zgCy0VrbIB4=;
	b=Blhtt3/rvZxD2qWxPxxF4EJS8LSrKKE30u3vgKx8aBut0/zbgsf6BJrrifa0j3BsRc0k
	 u6FZzs0EDHl4AlaQs2UXaGjiqLbkeDiarTk50f2Bj3bwdLHcwhN9xlSVtqly8Stje3SO5
	 w/sT7PaiOaoDkaxLFdgtnRuPTdCSVMSS2tYgHk4EGhRiz/I9ah8zguQo0nDFvoOSC3YGG
	 p/Q4px7uhhHhk+76/rE5UXOKRCWu2XIaPQ6VWim6o+ksIQDyWjcK0vlYUD1TMtpdrftsA
	 6nZt7jAX5bC117vVd48ZUXFrnJviub9HJJcXxhf0lGjwarsQb32NKie8pGKLEO5FXEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b="bEc96eI/";
	arc=none smtp.remote-ip=54.206.16.166
Received: from smtpbgau1.qq.com (smtpbgau1.qq.com [54.206.16.166])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC0FF606A31A
	for <ocfs2-devel@lists.linux.dev>; Fri, 25 Dec 2026 07:59:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC0FF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=bEc96eI/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1798185502;
	bh=rnDJrxzny32UOlDRt+K90m2PGdCFYU66zgCy0VrbIB4=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=bEc96eI/azLG4msB7pCMhO7VmIpVrbA2mZRqxMhymp1mtCS0tdf4xljqZfrsnCRF1
	 rxdgh2S1fP59YTkeDDV43+Xwgf/7vTt7nSTHGpW0PeGVUtKAQepvfVLWFuDUrEJ1bG
	 vRQFKT8dOwHHHK3CkLrPk8SNCyRjGyK62BRpWRsY=
X-QQ-mid: zesmtpgz8t1798185497tf1d16734
X-QQ-Originating-IP: EPmmKP97tgedTJNWCPcQ5SlJ6AzVT5+XcJ9G5uIccac=
Received: from PECI2040 ( [113.57.152.160])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 25 Dec 2026 15:58:14 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 3053988798010620429
EX-QQ-RecipientCnt: 8
From: wangyu <wangyu6@uniontech.com>
To: Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Heming Zhao <heming.zhao@suse.com>,
	ocfs2-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wang Yu <wangyu6@uniontech.com>,
	syzbot+69c3bc471900052ecff5@syzkaller.appspotmail.com
Subject: [PATCH v6] ocfs2: fix BUG_ON in ocfs2_clear_cow_buffer()
Date: Fri, 25 Dec 2026 15:57:33 +0800
Message-ID: <3E8684654B3A43E4+20261225075814.1755522-1-wangyu6@uniontech.com>
X-Mailer: git-send-email 2.50.1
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
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:uniontech.com:qybglogicsvrgz:qybglogicsvrgz5b-0
X-QQ-XMAILINFO: N6+UlSQllctN4HjKdSLgpyUrGKz2ZcXT6UkMhNk7+OBOfsqs3ZAm4ZyM
	TPZxdYu98/cPHpisImxjo8n/x8fc8fjAektnxhxwYJ1iBvtfZ2ntg3eDa6AbiQhglMIJH2/
	8OlvRhuY2yAb4MBfMvK2Fwxb9Vk6a7eI/fYPmVee0iEv7PDy2gyYk3SQojiv2+supU9zckA
	Sap8pYoLFworqhgjKqY0RYR9ui6aApIc1Ye53msbG3OoYdDLd8TWt18SPlStOpdgm6DdmbC
	fYJuFa6/8uP43XwgTNMcm2wVv0DPFY2+ZR6FnrsNTrnIVS/oe1yxjMvVUTuwebvGoHeT3VB
	o5ijqHpf6mB1crV2e8n4EkVOirYsQhui3vHzJOSOLkgSd+1Tw1oZd44hTj1HKjPq6/EqZeo
	rzWflNafqjgb35AL2R1lFR7LH4/oqY3g+a05WucLJ16keMVPk3FrZdiAauU9Kv9BlZ0HL6N
	xbgxDYspZu7avniNFsw550M8Xv9J+Dr7MzVTVJxXKKUjUU1FX3E4eCSFiyX5kNdG+hdXbCJ
	fgcKdEcQS7rRUY3NfA+VJW32fEdjn//UUMdFrqiGNXpO4w/w35cAHhAyqdOvcFAat1OWvAR
	DfPKy/+P2wkXr3RmAtOlk+wyknuyYYSdMk11UkNPEn5TXUMQTbu1F8iGtvKUvGqSGemA+7Y
	ynDkZ7JB/AgXzAI8QQ780QHexnNSeD3YazooJtsXl6hldAswNxCUlzPg9eGWKO+tEG7bA07
	U93du33SkOtrITzJp73BJfutaHe23tuLuBBvSkyKp/MALgpsWbSQh7vancl/YbJS8V7WRJ3
	0tuqdqNf1HBlWG9xHPZXSphbnacbmiag66exzwye4aSz6tcTLJTy9IjzBYHXtoQ0SR2z0DQ
	TE1NMsJr+DSePNG2qtTmekvGvkO0XXS3nfh4vwi75qtVdJEwm+9VHL4rm/4p5RySyIDjVz/
	8Serog+ofpKF/vV3bsuMfp1HDouVU/D+MGT3HEm2wRfC4oi0Y0+TkO/OAh6eztFnN9Gfqq7
	2uwUZE3gP3r8CEnH5QYezsU13iBre69hfA/mq1jg==
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
X-QQ-RECHKSPAM: 0

From: Wang Yu <wangyu6@uniontech.com>

ocfs2_duplicate_clusters_by_page() assumes the folio it is about to CoW has
no dirty buffers, and only writes back the page when folio_test_dirty() is
set.  A buffer_head can remain dirty while PG_dirty is clear, because
mark_buffer_dirty() returns early when BH_Dirty is already set without
setting PG_dirty, while writeback may already have cleared PG_dirty in
folio_clear_dirty_for_io().  The existing check therefore misses such dirty
buffers and walk_page_buffers() passes them to ocfs2_clear_cow_buffer(),
which triggers BUG_ON(buffer_dirty(bh)).

Check the buffer_heads in the [from, to) range as well, and mark the folio
dirty with filemap_dirty_folio() so writeback picks it up without dirtying
clean or non-uptodate sibling buffers of a partial folio.

Also skip ocfs2_duplicate_clusters_by_page() for unwritten extents in
__ocfs2_move_extent(), matching ocfs2_replace_clusters().  Unwritten
extents have no valid data to duplicate, and ocfs2_get_block() leaves
their buffers unmapped, so the copy would otherwise retry writeback on
dirty buffers that can never be written out.  A racing MAP_SHARED fault
can still leave buffers mapped to the old clusters, which are freed below,
so unmap and truncate the cached range before replacing the extent.

This fixes the following syzbot report:

kernel BUG in ocfs2_clear_cow_buffer

Fixes: 6f70fa519976 ("ocfs2: Add CoW support.")
Reported-by: syzbot+69c3bc471900052ecff5@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=69c3bc471900052ecff5
Signed-off-by: Wang Yu <wangyu6@uniontech.com>
---
Changes in v6:
- batch page-cache dropping for contiguous unwritten extents before the
  move loop instead of unmapping/truncating per extent
- check dirty buffer_heads for all page sizes, not only when
  PAGE_SIZE <= s_clustersize

Changes in v5:
- align the unmap range to page boundaries so the tail page is not missed
  when PAGE_SIZE > s_clustersize
- move the unmap/truncate into ocfs2_move_extent_drop_pages() called from
  __ocfs2_move_extents_range(), outside per-extent allocator locks and
  journal transactions

Changes in v4:
- unmap and truncate the cached range for unwritten extents before
  replacing the extent, to handle a racing MAP_SHARED fault that can leave
  buffers mapped to the old clusters

Changes in v3:
- skip ocfs2_duplicate_clusters_by_page() for unwritten extents in
  __ocfs2_move_extent(), matching ocfs2_replace_clusters()

Changes in v2:
- use filemap_dirty_folio() instead of folio_mark_dirty() so clean or
  !uptodate sibling buffers in a partial folio are not marked dirty
- drop the retry limit and the -EAGAIN failure path, restoring the original
  writeback/retry behaviour and avoiding new mid-operation failure points

Note: syzbot's "#syz test" patch testing is currently disabled
(https://github.com/google/syzkaller/issues/8122), so this change was
validated locally instead:

  base commit: 83f1454877cc
  - before the patch: the syzbot C reproducer triggers
    kernel BUG in ocfs2_clear_cow_buffer
  - after the patch:  the same reproducer no longer triggers the crash

 fs/ocfs2/move_extents.c | 94 ++++++++++++++++++++++++++++++++++++++---
 fs/ocfs2/refcounttree.c | 60 +++++++++++++++++++++-----
 2 files changed, 138 insertions(+), 16 deletions(-)

diff --git a/fs/ocfs2/move_extents.c b/fs/ocfs2/move_extents.c
index 93b45531bf7d..d460899885a6 100644
--- a/fs/ocfs2/move_extents.c
+++ b/fs/ocfs2/move_extents.c
@@ -8,6 +8,7 @@
 #include <linux/types.h>
 #include <linux/mount.h>
 #include <linux/swap.h>
+#include <linux/mm.h>
 
 #include <cluster/masklog.h>
 
@@ -46,6 +47,73 @@ struct ocfs2_move_extents_context {
 	struct ocfs2_cached_dealloc_ctxt dealloc;
 };
 
+/*
+ * Drop cached pages and user mappings for an unwritten extent range before
+ * moving it.  Stale cached pages may still have buffers mapped to the old
+ * clusters that are going to be freed (e.g. left by a MAP_SHARED fault that
+ * raced with a failed O_DIRECT write), and dirty buffers on an unwritten
+ * extent cannot be written out by ocfs2_get_block().  Unmap a page-aligned
+ * range so the tail page is not missed, but only truncate the extent range
+ * itself to avoid touching neighbouring clusters sharing the page.
+ */
+static void ocfs2_move_extent_drop_pages(struct inode *inode, u32 cpos,
+					 u32 len)
+{
+	struct address_space *mapping = inode->i_mapping;
+	loff_t start = ocfs2_clusters_to_bytes(inode->i_sb, cpos);
+	loff_t end = ocfs2_clusters_to_bytes(inode->i_sb, cpos + len);
+	loff_t unmap_start = PAGE_ALIGN_DOWN(start);
+	loff_t unmap_end = PAGE_ALIGN(end);
+
+	unmap_mapping_range(mapping, unmap_start, unmap_end - unmap_start, 0);
+	truncate_inode_pages_range(mapping, start, end - 1);
+}
+
+/*
+ * Drop cached pages for all contiguous unwritten extents in
+ * [cpos, cpos + len) in one go.  Batching adjacent unwritten extent records
+ * avoids per-extent TLB shootdowns, and doing it before the move loop avoids
+ * rescanning the remaining suffix when defragmentation only claims part of
+ * an extent.
+ */
+static int ocfs2_move_extents_drop_unwritten_pages(struct inode *inode,
+						   u32 cpos, u32 len)
+{
+	u32 drop_start = 0, drop_len = 0;
+
+	while (len) {
+		u32 phys_cpos, alloc_size;
+		unsigned int flags;
+		int ret;
+
+		ret = ocfs2_get_clusters(inode, cpos, &phys_cpos,
+					 &alloc_size, &flags);
+		if (ret)
+			return ret;
+
+		if (alloc_size > len)
+			alloc_size = len;
+
+		if (phys_cpos && (flags & OCFS2_EXT_UNWRITTEN)) {
+			if (!drop_len)
+				drop_start = cpos;
+			drop_len += alloc_size;
+		} else if (drop_len) {
+			ocfs2_move_extent_drop_pages(inode, drop_start,
+						     drop_len);
+			drop_len = 0;
+		}
+
+		cpos += alloc_size;
+		len -= alloc_size;
+	}
+
+	if (drop_len)
+		ocfs2_move_extent_drop_pages(inode, drop_start, drop_len);
+
+	return 0;
+}
+
 static int __ocfs2_move_extent(handle_t *handle,
 			       struct ocfs2_move_extents_context *context,
 			       u32 cpos, u32 len, u32 p_cpos, u32 new_p_cpos,
@@ -60,11 +128,20 @@ static int __ocfs2_move_extent(handle_t *handle,
 	u64 ino = ocfs2_metadata_cache_owner(context->et.et_ci);
 	u64 old_blkno = ocfs2_clusters_to_blocks(inode->i_sb, p_cpos);
 
-	ret = ocfs2_duplicate_clusters_by_page(handle, inode, cpos,
-					       p_cpos, new_p_cpos, len);
-	if (ret) {
-		mlog_errno(ret);
-		goto out;
+	/*
+	 * Unwritten extents contain no valid data to duplicate, and
+	 * ocfs2_get_block() leaves their buffers unmapped, so skip the page
+	 * copy to avoid retrying writeback on dirty buffers that can never be
+	 * written out.  The caller drops their cached pages before the old
+	 * clusters are released.
+	 */
+	if (!(ext_flags & OCFS2_EXT_UNWRITTEN)) {
+		ret = ocfs2_duplicate_clusters_by_page(handle, inode, cpos,
+						       p_cpos, new_p_cpos, len);
+		if (ret) {
+			mlog_errno(ret);
+			goto out;
+		}
 	}
 
 	memset(&replace_rec, 0, sizeof(replace_rec));
@@ -826,6 +903,13 @@ static int __ocfs2_move_extents_range(struct buffer_head *di_bh,
 	     (unsigned long long)range->me_len,
 	     move_start, len_to_move, defrag_thresh);
 
+	ret = ocfs2_move_extents_drop_unwritten_pages(inode, move_start,
+						      len_to_move);
+	if (ret) {
+		mlog_errno(ret);
+		goto out;
+	}
+
 	cpos = move_start;
 	while (len_to_move) {
 		ret = ocfs2_get_clusters(inode, cpos, &phys_cpos, &alloc_size,
diff --git a/fs/ocfs2/refcounttree.c b/fs/ocfs2/refcounttree.c
index 4f13b5a6faa7..c2474b1081e6 100644
--- a/fs/ocfs2/refcounttree.c
+++ b/fs/ocfs2/refcounttree.c
@@ -2983,6 +2983,9 @@ int ocfs2_duplicate_clusters_by_page(handle_t *handle,
 
 	while (offset < end) {
 		struct folio *folio;
+		struct buffer_head *bh, *head;
+		bool dirty;
+		unsigned int block_start;
 		page_index = offset >> PAGE_SHIFT;
 		map_end = ((loff_t)page_index + 1) << PAGE_SHIFT;
 		if (map_end > end)
@@ -3004,18 +3007,53 @@ int ocfs2_duplicate_clusters_by_page(handle_t *handle,
 		}
 
 		/*
-		 * In case PAGE_SIZE <= CLUSTER_SIZE, we do not expect a dirty
-		 * page, so write it back.
+		 * We do not expect a dirty page, so write it back.  A dirty
+		 * buffer_head does not necessarily imply folio_test_dirty():
+		 * mark_buffer_dirty() returns early when BH_Dirty is already
+		 * set without setting PG_dirty again, while writeback may
+		 * already have cleared PG_dirty in folio_clear_dirty_for_io().
+		 * Check the buffers in [from, to) as well, matching the range
+		 * walk_page_buffers() will pass to ocfs2_clear_cow_buffer().
+		 *
+		 * The retry loop relies on callers holding exclusive inode
+		 * locks (no concurrent dirtying) and on unwritten extents being
+		 * skipped, so each writeback makes progress.
 		 */
-		if (PAGE_SIZE <= OCFS2_SB(sb)->s_clustersize) {
-			if (folio_test_dirty(folio)) {
-				folio_unlock(folio);
-				folio_put(folio);
-
-				ret = filemap_write_and_wait_range(mapping,
-						offset, map_end - 1);
-				goto retry;
-			}
+		head = folio_buffers(folio);
+		dirty = folio_test_dirty(folio);
+		block_start = 0;
+
+		if (head) {
+			bh = head;
+			do {
+				unsigned int block_end =
+					block_start + bh->b_size;
+
+				if (block_end > from && block_start < to &&
+				    buffer_dirty(bh)) {
+					dirty = true;
+					break;
+				}
+				block_start = block_end;
+				bh = bh->b_this_page;
+			} while (bh != head);
+		}
+
+		if (dirty) {
+			/*
+			 * Use filemap_dirty_folio() rather than
+			 * folio_mark_dirty(), which goes through
+			 * block_dirty_folio() and would dirty clean or
+			 * non-uptodate sibling buffers of a partial
+			 * folio.
+			 */
+			if (!folio_test_dirty(folio))
+				filemap_dirty_folio(mapping, folio);
+			folio_unlock(folio);
+			folio_put(folio);
+
+			ret = filemap_write_and_wait_range(mapping, offset, map_end - 1);
+			goto retry;
 		}
 
 		if (!folio_test_uptodate(folio)) {
-- 
2.50.1

