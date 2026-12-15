Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.254.200.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321112;
	b=YpZKXn6TBROPs0CcN52PJx7mHJCfi8tZA5a0qjdTxYU5FUXQcXOf3O9jSZAGXg9eyWeC
	 8vfwdD2w4mZX7O7Te91qMJGnBaJjc+eiwPXuAP6IWdHt45e3iX97LADv42I+39QOagtGz
	 V+rsacqO8QB6f/MOg7b1eTvNqB4DjryX83G6gjQ28Sn2OT/+GOu6Wl7KX31rQ5mMxuYaj
	 CJfvF+nIhk8wnJ6Hx+2bBEncKvL1Bp5UICZT1ZESa+4WqdXP5QtU+u+InL0gleUGlH3pF
	 p/fsaYWX2lLf3lJuX+jBpoKfeuywYrLMGRTe2bW9FYTKiA/nlbA8De6wRqt4Kpj4eWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321112;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=6/MiKnF2MTC4kSOKro8T1UFA2XqFpJ6SJm/SoUDG24w=;
	b=tpRqRwncwAbib+wzTsTcANGoBKt0wKqbmPXDjBNvCgnuOh2Lu+b8zInHYrZ2kNW/xmb4
	 wrMIKBXvCWUAP6o9u5hrOnW329UqX62FDwPhchGuOcgaF1xvLTVmIS5L2L2PAhOQE0aQM
	 SK1kIdDIj9+H3oHYFwXyEFkw0hbue0VQaVmdn2t13RK+b+ggLahE2fR9kC4xQbxappbe3
	 IrVdmdfRwfnxdkz7Y4Xrm4Yqp1rpocUtarHf1JboKIrIvTjY8I6QTpGxGNugYhnULhpce
	 6JEUS0PXCCU0t8ZNQwt88wcAE+Kfuxmby1vn0TkFer581dzXyu/dFyBTBRWy4vFZOiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b="AN/hOS/Z";
	arc=none smtp.remote-ip=54.254.200.92
Received: from smtpbgsg1.qq.com (smtpbgsg1.qq.com [54.254.200.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2892E606A31D
	for <ocfs2-devel@lists.linux.dev>; Tue, 15 Dec 2026 07:51:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2892E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=AN/hOS/Z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1797321068;
	bh=6/MiKnF2MTC4kSOKro8T1UFA2XqFpJ6SJm/SoUDG24w=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=AN/hOS/Z/OiV4KH4tgM6oqSHUx0BkKX3xdFvzaQIh3EG6RzEYX49+3y8uqMB3wOci
	 cH0mfNX1YkBQqRgCXXuYwhC+scKts1j5h8hSaWfH6wV1E/waaXUq2hAodFH97L1u+k
	 sviC570L22M+GgFenoLQR4Nka9szElx6DDpXWzT4=
X-QQ-mid: zesmtpgz3t1797321063t5cffc8a5
X-QQ-Originating-IP: emLkWJYeAU+9O8Dq+uCevpjk6Dc4CSwH3295GEXAZNw=
Received: from PECI2040 ( [113.57.152.160])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Tue, 15 Dec 2026 15:51:01 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 10338869728662354634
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
Subject: [PATCH v4] ocfs2: fix BUG_ON in ocfs2_clear_cow_buffer()
Date: Tue, 15 Dec 2026 15:50:37 +0800
Message-ID: <172256155716348E+20261215075101.194419-1-wangyu6@uniontech.com>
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
X-QQ-XMAILINFO: N8/bw4T4KgrYCHG32p59ja9w3YgRUPNRRZ5wn9GsfW6l+qgA6cFyVjHr
	GG6j/76V14FGggNb8hYNpzPx6EHZWq4xCA/l+M7lT990WklCSZwA/oTJlC+OviURt3lyiTB
	BR7ItIa1P0dlteFjeRFNoJjLp7b0eS40RTEhn/HB330U+cHDqgEEDVHZkjALBltypBvKClM
	7Ss+lRFCMlxkNj1A6DCphnrA2rn/wVr9VG4hSmxVJyYD4r9E/akhT+vkd1o4JuD2qaAr5l1
	NCC8AzAZ8EwW2Tgi6+uBoyRRluOXVnUHgLO9f8/O6+Ui2BANZnrNQfXbrae0r8BVl0PJLDJ
	zQmYLehU09cvpjaRuXN5Y6RaUGTfTWlDm4l/ndTB6cWMlknusefmBvGDc3EKu+G17P7/NyT
	eOojgJDQO9RuNN2Y1iH37Jt94ctpK0W+2osqaJNnYynkwV+u00St4Kkm6cqAQiZ9fFrL2y5
	MO336alunjIOzpKrydL+4vk6T14hAJfc2xpLtJHBQ57YKYJtxOi5rfRcdvpQhLGOGILcqBS
	RaVu7EParxGekQTIlpAsio2yRTMuw/9szA7p/JbGBZaJI17d3HM9zc03B5rFf+NN62jiTpb
	f3jVkXuhcRsud9d99hpP4HpMxPZxGrth5oC0lIvZRdXSr1Ikm1NS8iuz9fYselleddKoxBj
	IldyBN7K6iBjh0sM7YZNYRSlD6qMJXGZyqyypoGeAVdl3SPxOyMBn1E0+/74qE85saeKFpB
	gKm+xq6rBc1+6rAPtAlemw1EOyBUe7UJMJW1Ay9IVAEF5NpDpZo6srzRbmU2xHscI+cjpMr
	RzEwgw4Lo8iUz+oBd82jGvpKCa3Z9oTHUXrsd1QtZPQUKSmHW0a16coY4SKUAvzsrVVoK3u
	Kz5uhgszhTV5IN80JsyksySwKXnPP7jmNmMESL4+X578/uDoxbgxtkzCNLDqZZz5zearqCf
	qxUyYzqkuiHei+F9/6mu0+28kGn4rVJ5mCI8yg+1aFjDJl0nXBCr+RanuZzbb1g20o/7L3u
	vIO4UjQuOXLfvUmjxweav3YKfPz3BsMPR+wupzq7H1+ya36aRGyLHcXEpaFEljFuNKjNDdC
	nHWUOBK81spav7RTNmS4kfC2DWd0JRgxUiU6E6kQAQW0RgP2ZUj/rbzMPxj9sm1PA==
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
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

 fs/ocfs2/move_extents.c | 27 ++++++++++++++++++++++-----
 fs/ocfs2/refcounttree.c | 39 +++++++++++++++++++++++++++++++++++++--
 2 files changed, 59 insertions(+), 7 deletions(-)

diff --git a/fs/ocfs2/move_extents.c b/fs/ocfs2/move_extents.c
index 93b45531bf7d..35ff8a7a1b18 100644
--- a/fs/ocfs2/move_extents.c
+++ b/fs/ocfs2/move_extents.c
@@ -8,6 +8,7 @@
 #include <linux/types.h>
 #include <linux/mount.h>
 #include <linux/swap.h>
+#include <linux/mm.h>
 
 #include <cluster/masklog.h>
 
@@ -60,11 +61,27 @@ static int __ocfs2_move_extent(handle_t *handle,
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
+	 * written out.  However, a racing MAP_SHARED fault can still leave
+	 * buffers mapped to the old clusters, which are freed below, so drop
+	 * the cached ranges first.
+	 */
+	if (!(ext_flags & OCFS2_EXT_UNWRITTEN)) {
+		ret = ocfs2_duplicate_clusters_by_page(handle, inode, cpos,
+						       p_cpos, new_p_cpos, len);
+		if (ret) {
+			mlog_errno(ret);
+			goto out;
+		}
+	} else {
+		loff_t start = ocfs2_clusters_to_bytes(inode->i_sb, cpos);
+		loff_t end = ocfs2_clusters_to_bytes(inode->i_sb, cpos + len);
+
+		unmap_mapping_range(inode->i_mapping, start, end - start, 0);
+		truncate_inode_pages_range(inode->i_mapping, start, end - 1);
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

