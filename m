Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.59.177.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319094;
	b=aGlZ0vXAOWWmtiAgnet8fg8FeHtSkLWsCczXzf3dz6NtK/iTdL9O0TBy6BPMoWAAjQ76
	 ZyzMz+9rVMmYsv6lEhgOD6dbhXghlsTkp4v4OUOZIN/J1LUtYghkJewA5aA16L8DUrHb+
	 m7IZTqj9XK1qRlfMRoxGLbSSY5j9Ivml4SWBjOuoihtbgQ3/MNyG6KQS3tCbgRmnz7HyV
	 vlnLRfEnPM2G7JeVqPFUYn5eXgCNrsN/moA+zEw3g07gVNCIvM/OkIPm0qvNMn/omfd4U
	 gnd9BigSPDN1cbCqKqDrcXBM/PQgToP25jPKSFUxdTbj6V9gE6Hoew8hkYYH0CijqIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319094;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=/u+EPz4XrPa9pZ6hflSCHCfSz1QJG9IbLIasNCDGw1E=;
	b=N/9t78VUV1Xf1/ouQTl9qLCdDfV6EobpbP+5PeiEnftqcnOzoZg7P30Hkf5qcXmKv7sd
	 T4V4G441jDtKcaYDe2pvnrazyf0QFiyYIeExiA4v67oRAGfNrGdWjvcdUSsrNyIv0Kzc8
	 uFP+VKh1byjvCqnp1qgAfaCQTsZHPq/Ojpgw7Uq5DZ7lCFAekVPy6otd62s7yzohj+WY3
	 6uhJ5KbslVRMzXaQRgzoy8ua4CfJFI9f8//QIZOVTUtR4WObcFfqNCqhU/BrqTGvzNtR5
	 4uxD/CBrneMMpv+sbc5Fg/Tt6kKOpBbMFfLwGRRgfWXMsDP5EFT8OFwelpY0ZStueFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b="eeR/TdSX";
	arc=none smtp.remote-ip=52.59.177.22
Received: from smtpbgeu1.qq.com (smtpbgeu1.qq.com [52.59.177.22])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 361E4606A326
	for <ocfs2-devel@lists.linux.dev>; Tue, 15 Dec 2026 07:18:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 361E4606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=eeR/TdSX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1797319017;
	bh=/u+EPz4XrPa9pZ6hflSCHCfSz1QJG9IbLIasNCDGw1E=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=eeR/TdSXGqKWQIdrGZ/W4BUUwCSQ0i1suaON4Uo9flkpqbWaq4sgyOIru6T1mMg/I
	 tQ5NAzvo9yD0U/h9huvJC3m3YoyF9kX/xIRQQOPUwwH8Y3HttSFf24KbKzVAU7SHds
	 Eyibug73kpjswlDTSc15Qbprge+Ep4BldAzq/B50=
X-QQ-mid: esmtpgz13t1797319012t8b22227b
X-QQ-Originating-IP: MaNKVKW92TyiBKAbFB/XvXSY5w6TIx8IA70N+6kzEcA=
Received: from PECI2040 ( [113.57.152.160])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Tue, 15 Dec 2026 15:16:50 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 1148367608652813164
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
Subject: [PATCH v3] ocfs2: fix BUG_ON in ocfs2_clear_cow_buffer()
Date: Tue, 15 Dec 2026 15:15:57 +0800
Message-ID: <BD068F454F77BF80+20261215071650.180088-1-wangyu6@uniontech.com>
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
Feedback-ID: esmtpgz:uniontech.com:qybglogicsvrgz:qybglogicsvrgz5b-0
X-QQ-XMAILINFO: MqzVFxpuJhRWb/2lMIpb0+cbWAmTAXBVxqlQwV7pgXenWG940/8Cojzo
	Gjsj74ZeUx5532z52JMx3ohJ7/STk5D8OVFGSag+YOgtHyRd74Y/8JGzR8A01GgMywyo0/c
	qGwI9CdoEbkfgJoTOOSJdbu7oL/Ku6U8LLUpSo+NW01r981RYNf5modM0QFS5ESTkjT3xVe
	o6qbMrA8gkKeCuJg2Ut8NBE3fcmsA9/uAofecXnXMzqFiVfdciXaZf4wOdDpvkUphqaDKde
	EirNE9l4FZhemisktcMRwOkxICrwM2VEhnv9KTis6gYtOyrlYx7jy2NLpA4Wc+RJ6QseOnt
	5sEa8caukqPS2ezt9G9KltgNvxN5dYkJ73dYLBEYG0xRWQ5fTTUGEQylBoKZWjfauaMSLcY
	6t3AZgUpuzkmTCmT1OJtLY0lZOjQOEMoJ0Uj2duMU/J3EnNMGz4t0SR27fWYD4YK33FUPO/
	tciH6lOH5TxmdXDq//785W51xBPmayWbwi4fwofs7XvnSzHXGPI3+c507zB97S3gHsSLNZE
	qeq9h0fbnpOUL5xfKFH3Oe0HQl3KylpnlWVexQdLUFZWXeFGI9PDUm27Kgnb9CrKdFIbLuY
	rYLYQeVt8BIyLiWmuWfO/Tto8R/8TxluciV6+Ehb6ine+nr6n9J91fHyawTeV17Xh7/uk/X
	HwBbDiyTMDZTBOTVT9ilKwFLbkPxshOC5RtGxcsS5wGDZSAgjIrqEoahl4D5Xqnl/8NOSWq
	joTlkuE9Mny0l6L/WIGrw0Lxq9jYhPekQ999T15wk4LEqN3w0XuZbumv4BjG/wWuEmpb0+0
	gf/vNmvJZ6F2Hmi2+t1uzUqoWeapMmRhih0wlV7jGy48+RmGn+R5eeI4zurOANfT+gaF9IL
	cjScCzMYfVN+UHx3J/gUy7QeP5ZEYqTtItZAGNByS+sSk+5MVNhFa18NgEsI0GUIiR3q8cA
	tuvk0GVS9yDwOzgNPDM/T931SSE3RRPvE4XYDFG56x81bFSjM+UjOk3YkUJqgNy2wmKf7YX
	nW0t7CFo0wNh2aHK0ROzOkPJX7f4MmUSNlwh2fsMPjqpmSMdrNylSKdJf2+NxBAvbTQuce2
	edEgKG/qdST
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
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
dirty buffers that can never be written out.

This fixes the following syzbot report:

kernel BUG in ocfs2_clear_cow_buffer

Fixes: 6f70fa519976 ("ocfs2: Add CoW support.")
Reported-by: syzbot+69c3bc471900052ecff5@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=69c3bc471900052ecff5
Signed-off-by: Wang Yu <wangyu6@uniontech.com>
---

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

 fs/ocfs2/move_extents.c | 18 +++++++++++++-----
 fs/ocfs2/refcounttree.c | 39 +++++++++++++++++++++++++++++++++++++--
 2 files changed, 50 insertions(+), 7 deletions(-)

diff --git a/fs/ocfs2/move_extents.c b/fs/ocfs2/move_extents.c
index 93b45531bf7d..ad19696bead3 100644
--- a/fs/ocfs2/move_extents.c
+++ b/fs/ocfs2/move_extents.c
@@ -60,11 +60,19 @@ static int __ocfs2_move_extent(handle_t *handle,
 	u64 ino = ocfs2_metadata_cache_owner(context->et.et_ci);
 	u64 old_blkno = ocfs2_clusters_to_blocks(inode->i_sb, p_cpos);
 
-	ret = ocfs2_duplicate_clusters_by_page(handle, inode, cpos,
-					       p_cpos, new_p_cpos, len);
-	if (ret) {
-		mlog_errno(ret);
-		goto out;
+	/*
+	 * Unwritten extents contain no valid data to duplicate, and
+	 * ocfs2_get_block() leaves their buffers unmapped, so skipping the
+	 * page copy also avoids retrying writeback on dirty buffers that
+	 * can never be written out.  This matches ocfs2_replace_clusters().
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
diff --git a/fs/ocfs2/refcounttree.c b/fs/ocfs2/refcounttree.c
index 4f13b5a6faa7..c2aab9df26cf 100644
--- a/fs/ocfs2/refcounttree.c
+++ b/fs/ocfs2/refcounttree.c
@@ -3005,10 +3005,45 @@ int ocfs2_duplicate_clusters_by_page(handle_t *handle,
 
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

