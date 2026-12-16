Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.243.244.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388644;
	b=RlvrAWPnMLcvXS/fXxFleSwg/NSSEoEa0bnCuqu9hoSgLiUmFpVbl9r2bTONfaMyKwHl
	 u8OorZuSnOPrFLL+NBZcZokQjg13dya76n5PB90hGP269rWj4t+RLl9F2jeh6/alxm5bp
	 o9JRhoyN91K2BYq08cjAF8VGP4Z6rRxBurJrODRP/c8EYdaoHAySZF8dmQtltRDpsMK4D
	 X/9YsSSTWp3ZohyFPbNYcsGT7viO8NUOVVb2OtdMpXwJ12hEEHnYmEncKW9i7ybNXMCCz
	 cGuZrEhForDzHschYwZPA2kKD4Js6L5is1fLA0CFFPQpPHsyHIPEGV2nLhAHmRKq0vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388644;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=99jsctI/FcZiHmsoG3+F+Scbci/9U96cuyV9CX+E2do=;
	b=njkUzBuqftw3YUuYK2/i/535+p4Wo0udunx9cgJ7RGj9bsKCn9S2M9nCw6sPo3RhV2po
	 L//+PzlcymeCQi222jPYh83HHDFYGSgSLyXVX8Epy/Ab5FkJQGeTBRHs8vc1S8ujRrfud
	 L7z9U+glfqM/gH4+b2ToPT7jNat3hB3EZ7lePuSi3Vb6ehLSuLO4aHWyeJlm9fFFyoC//
	 8HF+OydxZExeht/jxnNmqBOxUFaQa6J0NApnQckZk2Ul4WnNLNCBIVArAVrN9f4EzpoOT
	 XInPEqQyyHBLsP4BT3xA2u5yN/BfhY4h7+E5E5P7y35EbUB8Bhzf1XcDxUZ5f7hASLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=Ei7Q17pB;
	arc=none smtp.remote-ip=54.243.244.52
Received: from smtpbguseast3.qq.com (smtpbguseast3.qq.com [54.243.244.52])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90495606A32D
	for <ocfs2-devel@lists.linux.dev>; Wed, 16 Dec 2026 02:37:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90495606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=Ei7Q17pB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1797388549;
	bh=99jsctI/FcZiHmsoG3+F+Scbci/9U96cuyV9CX+E2do=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=Ei7Q17pBOeo2bYlYledvHNr3qlbz3bOaCw9BLSuyd1PiJbdFDhR9CgmvqAtdijsrd
	 Ljz9zNJQe9M1IuTUJzGErdRvKmtsd5pJPw2k/lN7Y3y2vTEqso93K5yIrruX0ZPr4+
	 1kE/0J98sZu4n/0ue0WwDs2T5Hn98F9XhSIouf0I=
X-QQ-mid: esmtpsz18t1797388544t1ddee536
X-QQ-Originating-IP: uT7a76Ar++QaOBnjHr/Yf+FkEdzlPK4WpLnzmApf2S8=
Received: from PECI2040 ( [113.57.152.160])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 16 Dec 2026 10:35:42 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 3078655979125540870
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
Subject: [PATCH v5] ocfs2: fix BUG_ON in ocfs2_clear_cow_buffer()
Date: Wed, 16 Dec 2026 10:35:21 +0800
Message-ID: <C075CF14CC75046C+20261216023542.532519-1-wangyu6@uniontech.com>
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
Feedback-ID: esmtpsz:uniontech.com:qybglogicsvrgz:qybglogicsvrgz5b-0
X-QQ-XMAILINFO: MTC7fS3sxMO3PEHzyBYt9gjIiUCArsg6IWNy5iREHBTSt/sKZVTNcoM5
	sgsanm0/DjVR8gWBLyX/LoMcGHMEqv814aHxJBLW3e0rsjdkPsM1aiUlJ8v0ETFLz2oJD//
	HM6LUYCc0BW7vHZVHSdyabrDKcBcqlKVn9uRD2Q9iOYKW0st8B0MoCJESVr73nKwQjX2GcN
	eZxqhNXOtpBNZm0CySOyUIwUNXeNqwEUECTFH4GmF3Ug+Xgx+GtGBDJDw06qB55fNnlZooH
	hmzvAc5JMpwYKfKSh/dwMqcjFjd386CdZd6Ect+aNmmqMHGkxAtm60o3KFT7ZPQ77S6aPIo
	RPMucmGzw3R01JMYGKUgfXG2MtTOvmNGRjOxXOwTedBmkMuDGhFeBOucwfxClvtBRLFuW/z
	N+4R7MaaRVkgiDaXYUJ75W6HiCNuzpboeI5QxwlagHsYRjsR2ZTMxsAwXJ3VHw1zS1wj+eR
	Rs3VWiiLNdwPthtonNeX11wEqx2UDSunnKRMSgmgP3hmx+c/zJCAWMv/o6Vpocj1gVLZG9O
	2w9Rr7eBtNl4bC96zELOMp3+nJgtr0cNCfkI3fLYCJjUPVb4cuOImo1EWe8YPz1bf/VP7j7
	XYgOZ2/MoUBOfZovt5t8/5Y/fvbe9JnY30Mx7fe42DSaLGETwv69/d+bG+Qd0VCdUkKIMhf
	f/9k9CXz/YAVicfRtv9vXlvTeBSZEShOuHdUJwTvO/3869Yr2vhv4sW6EgxXZW/OrSdbpII
	P5hhgsohcWCfI5QgH5c/3XIDSN8dfgDXb9+OXWYecbJ5Av1PVxShL11Ntf0GyHN9C4O+uk4
	3yJ6cyBIiSb//KkWp1VO/MnE7Z9QveCY/vEHXiRePt1d4/1tB8WORNZ+yT/i3sMzhWEnqcw
	tUfzmNUUEWLTn3YKV2uNkCXyoXbytBYmq8ma3CzcBg7C/eD1NrSoLZNT8oeEU2+QY7uwFFO
	V47UO4un3cHxQc3ufgYSfccy4CEoJ461vOcnkuSEfLqzyAIyzQ6yzIKeGtC7A7nYlqOt9j6
	QjBPVlqiacKtBpj79zpcCCjQ8vWJaEQB+TXhofPED611yIrDnVNpoZEs6ZpTxvqeB1hDEak
	RJoIADl6OcBPUPbaOugfbnKGDp5TRCuFQ==
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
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

 fs/ocfs2/move_extents.c | 50 ++++++++++++++++++++++++++++++++++++-----
 fs/ocfs2/refcounttree.c | 47 ++++++++++++++++++++++++++++++++++++--
 2 files changed, 90 insertions(+), 7 deletions(-)

diff --git a/fs/ocfs2/move_extents.c b/fs/ocfs2/move_extents.c
index 93b45531bf7d..09aa71329612 100644
--- a/fs/ocfs2/move_extents.c
+++ b/fs/ocfs2/move_extents.c
@@ -8,6 +8,7 @@
 #include <linux/types.h>
 #include <linux/mount.h>
 #include <linux/swap.h>
+#include <linux/mm.h>
 
 #include <cluster/masklog.h>
 
@@ -46,6 +47,28 @@ struct ocfs2_move_extents_context {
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
 static int __ocfs2_move_extent(handle_t *handle,
 			       struct ocfs2_move_extents_context *context,
 			       u32 cpos, u32 len, u32 p_cpos, u32 new_p_cpos,
@@ -60,11 +83,20 @@ static int __ocfs2_move_extent(handle_t *handle,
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
@@ -866,9 +898,17 @@ static int __ocfs2_move_extents_range(struct buffer_head *di_bh,
 			     "alloc_size: %u, len_defraged: %u\n",
 			     cpos, phys_cpos, alloc_size, len_defraged);
 
+			if (flags & OCFS2_EXT_UNWRITTEN)
+				ocfs2_move_extent_drop_pages(inode, cpos,
+							     alloc_size);
+
 			ret = ocfs2_defrag_extent(context, cpos, phys_cpos,
 						  &alloc_size, flags);
 		} else {
+			if (flags & OCFS2_EXT_UNWRITTEN)
+				ocfs2_move_extent_drop_pages(inode, cpos,
+							     alloc_size);
+
 			ret = ocfs2_move_extent(context, cpos, phys_cpos,
 						&new_phys_cpos, alloc_size,
 						flags);
diff --git a/fs/ocfs2/refcounttree.c b/fs/ocfs2/refcounttree.c
index 4f13b5a6faa7..7c16d1cf8334 100644
--- a/fs/ocfs2/refcounttree.c
+++ b/fs/ocfs2/refcounttree.c
@@ -3005,10 +3005,53 @@ int ocfs2_duplicate_clusters_by_page(handle_t *handle,
 
 		/*
 		 * In case PAGE_SIZE <= CLUSTER_SIZE, we do not expect a dirty
-		 * page, so write it back.
+		 * page, so write it back.  A dirty buffer_head does not
+		 * necessarily imply folio_test_dirty(): mark_buffer_dirty()
+		 * returns early when BH_Dirty is already set without setting
+		 * PG_dirty again, while writeback may already have cleared
+		 * PG_dirty in folio_clear_dirty_for_io().  Check the buffers
+		 * in [from, to) as well, matching the range walk_page_buffers()
+		 * will pass to ocfs2_clear_cow_buffer().
+		 *
+		 * Only PAGE_SIZE <= s_clustersize is checked here: for larger
+		 * pages, CoW targets are marked dirty only after the extent is
+		 * made writable, and reflink flushes the page cache beforehand.
+		 *
+		 * The retry loop relies on callers holding exclusive inode
+		 * locks (no concurrent dirtying) and on unwritten extents being
+		 * skipped, so each writeback makes progress.
 		 */
 		if (PAGE_SIZE <= OCFS2_SB(sb)->s_clustersize) {
-			if (folio_test_dirty(folio)) {
+			struct buffer_head *bh, *head = folio_buffers(folio);
+			bool dirty = folio_test_dirty(folio);
+			unsigned int block_start = 0;
+
+			if (head) {
+				bh = head;
+				do {
+					unsigned int block_end =
+						block_start + bh->b_size;
+
+					if (block_end > from && block_start < to &&
+					    buffer_dirty(bh)) {
+						dirty = true;
+						break;
+					}
+					block_start = block_end;
+					bh = bh->b_this_page;
+				} while (bh != head);
+			}
+
+			if (dirty) {
+				/*
+				 * Use filemap_dirty_folio() rather than
+				 * folio_mark_dirty(), which goes through
+				 * block_dirty_folio() and would dirty clean or
+				 * non-uptodate sibling buffers of a partial
+				 * folio.
+				 */
+				if (!folio_test_dirty(folio))
+					filemap_dirty_folio(mapping, folio);
 				folio_unlock(folio);
 				folio_put(folio);
 
-- 
2.50.1

