Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798642059;
	b=N31qnWILx9H2uaCFJPgVLNEVvA5/QjZPl7i4aVBbTSNKHRuDAlghNb9GXiyO4E0MV4it
	 2LsyaT+37zTATtXESIWviKwH+hBTGeDEl9jMKKYYvjrmJE/6aD+unjZ6DbnYFEwGwImo5
	 mPkLsIadcLPaGHPq47pNjAZ8PVg0NxzZ4AoXJIpXkvx5qd3wJeJE0ovzKLfEgwxiqkDge
	 6/rbZ8V3OXx0KswrE82cnFuobExY0klChOnY7COOhMHoFJh1sDzFHJXMps277rpLWy/4E
	 sRzTG9F+GlzuMjxIdPwKO6gGNXPd6thsCl0Z8NOTfUhaFLQUBlgI9uN7Vc32ytGIpvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798642059;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VXdkTBz892zNTRDWZrzp6zf+CIoADf1b9tkaSE/DCF0=;
	b=RmCgqXxzoIqFU+OzjSiPiR9HaDm1zg2BXZEVc3+iKdbKIdf3ytuzL5wncOlk9Xj9Q+q/
	 7rygN5yRZd+N3MDIbyIb2MpN9L4MbYfzJIxdMQvIi41ReyijGfuiTLkYYQLV7WD4YeZFP
	 AUUDcQJUrtUN50Gozh/7QJ+lzGKcBSfF6aCGR02UFaPYLvRHmrC9KxqvET31yTJNwfcWo
	 ptVYcnLNvg4n54cerzLrfPRvgvFT/NdbpxQ/tMBZz+6Yp+ZD8VeNeVPRPbcwmaD3kMzwH
	 n1uAlZSbLsjaLwsjklPh8ZQug7eToyQ339Xun4GFZm7tSi3o2HN4RFFRNEmu0RKDSQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mqpu5JmB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 415D1606A31F;
	Wed, 30 Dec 2026 14:47:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mqpu5JmB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798642058;
	b=qeq+Kn0n77qxexT2wkxzAHVApzWicG6K+vuFbdlnr1p6UzFNPNW2GipKGoYdTDLCtx33
	 CKnRNq26dXjkSBj+tD389zJG1e5Dg3NJ3kBHNZgO7bvaVReRXiiIat0ZcgVoEd60pKpT6
	 Md4Vwplw088/ZHuTWhPEpf4Fa0R4O58fR/o3gHnQ+fSflCm0B0wR58Z6S6og9BQnZgvXH
	 CqNCZYRvGBTA0Ni6iEwUYhNJUPveDwlixIxemBaOIyBJNb9FtG/qCSdPHd2VBUadT7O69
	 BFLAZ4qPDq9R91pPuLZSWwlejElnSnv8M9idRXbU916i8KkXoykCkPwUBY/erXVHGNg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798642058;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VXdkTBz892zNTRDWZrzp6zf+CIoADf1b9tkaSE/DCF0=;
	b=DzfjNv1kzdyKjomnnbl/W82imx4rPX3vsRrISAUIS25XSSH/wbtKF7RZu3y0xqRbXeBd
	 u5b8OPeRnEydcqmsdMZcLVB1dba17UxNNrN/+L9fYeVPPIKNNITbys9RkTvEE//ncZAjs
	 BuiJMDdfNfb2nKOPkyBxxDmyPrCSfYBltA8TsrUKbOjigAeSQmsWsI5VEgQac3QtLMeq7
	 P25e13XJ36I18h/OHpTg5BrDkTYtsOVebDRKzcqRRUei5hG1y9S/DbtdMDtfATAq0pHmu
	 9KFKcGP9lQRQQ6vYCOuBL+inxyAlCJYa9uMec56PZZh19olABgwjkTPNFkL/8MRudww==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 18D641F000D9;
	Wed, 30 Dec 2026 14:47:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798642058;
	bh=VXdkTBz892zNTRDWZrzp6zf+CIoADf1b9tkaSE/DCF0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=mqpu5JmB9hVs5dwSFiBlEOlXrqOZLU0Dq6c/EzNQJFrSUpzrLD92ctvrFc8b0BMKX
	 5rNl+LNwzVu8IVF6Q72FhBrJyPepXCPPMl0achvaMuVT0nWeHvcv0S3rSiXuDC/WtD
	 /M4SFSDYcQyxwZSuMjXXyJP7UNp0Mx1t5Q9hoAMbnNc0zHSDeaJryhB5elmiEmfCe3
	 XKyODFPdT9WdtoOGVonLmx9jhUucj6fdkprsAd+iHd/aJHuRb8AZbVb4PX0ij9Qont
	 3dZxELWKUQ/mQj7kp8OkCGIv95B2XX6tj13Z+5YL4QEFPhWzHER0WvOlC3JgLnH7q1
	 21fqtCPK/fJbw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9A27158B5D;
	Wed, 30 Dec 2026 14:47:37 +0000 (UTC)
From: Shahak Morag via B4 Relay <devnull+smorag.akamai.com@kernel.org>
Date: Wed, 30 Dec 2026 16:47:37 +0200
Subject: [PATCH v2] ocfs2: validate group descriptors read by the move
 extents ioctl
X-Mailing-List: ocfs2-devel@lists.linux.dev
List-Id: <ocfs2-devel.lists.linux.dev>
List-Post: <mailto:ocfs2-devel@lists.linux.dev>
List-Help: <mailto:ocfs2-devel+help@lists.linux.dev>
List-Subscribe: <mailto:ocfs2-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ocfs2-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ocfs2-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261230-p-31-v2-1-3ec8c77be9c7@akamai.com>
X-B4-Tracking: v=1; b=H4sIAIgZNWsC/zWNyw6CMBBFf4XM2pp2ULSs/A/DopSpjAZKWiQa0
 n+XR1ye5NxzZ4gUmCKU2QyBJo7s+wXwkIFtTf8gwc3CgBILhXgVg8iVcO7UFNoYTXSBRR0COf5
 smXu1c3zXT7Ljul2NluPow3f7mdTq/ZN6T05KKIH1OddSWlsg3czLdIaP1ndQpZR+cWi7GKsAA
 AA=
X-Change-ID: 20261228-p-31-ff4d69aa9ee7
To: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>, 
 Joseph Qi <joseph.qi@linux.alibaba.com>, Heming Zhao <heming.zhao@suse.com>, 
 Tristan Ye <tristan.ye@oracle.com>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: ocfs2-devel@lists.linux.dev, Arad Cohen <arcohen@akamai.com>, 
 stable@vger.kernel.org, Shahak Morag <smorag@akamai.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798642056; l=7333;
 i=smorag@akamai.com; s=20261228; h=from:subject:message-id;
 bh=RBZjFVrUsy+t/UrggrbgU/A9MxKWm8AmKU+m/gXIaN8=;
 b=FwDouGWgTAvLesYJ5cII5r/C2f/HPr/jO5xGv/tX0/DcOJM/klMPYkvILqwqZJ4bV7tutKDnC
 xhkCJBx+Z65CaZC4QE//vj+q1TVDFiEKH0ueU7EHvSPzBke+EpofHJQ
X-Developer-Key: i=smorag@akamai.com; a=ed25519;
 pk=q1prGq9QL1BKPmff6tqQEAiGPqJMbq6axbIXMryVotQ=
X-Endpoint-Received: by B4 Relay for smorag@akamai.com/20261228 with
 auth_id=2027
X-Original-From: Shahak Morag <smorag@akamai.com>
Reply-To: smorag@akamai.com
Content-Transfer-Encoding: 7bit

From: Shahak Morag <smorag@akamai.com>

ocfs2_find_victim_alloc_group(), used by the goal-directed
OCFS2_IOC_MOVE_EXT path, reads each global bitmap group descriptor
with ocfs2_read_blocks_sync(). That bypasses
ocfs2_validate_group_descriptor() and the bitmap size check in
ocfs2_validate_gd_parent().

The descriptor's bg_bits then bounds the bitmap walk in
ocfs2_probe_alloc_group() and the bit updates and
ocfs2_find_max_contig_free_bits() walk in
ocfs2_block_group_set_bits(). A crafted descriptor claiming more bits
than fit in its block makes them read and write past the end of the
descriptor block.

Read the descriptors with ocfs2_read_group_descriptor(), which validates
them. It uses the metadata cache of the global bitmap inode, so the
cluster lock on that inode must be held. ocfs2_move_extent() already
holds it. Take it in ocfs2_validate_and_adjust_move_goal() as well, and
use the dinode that comes with the lock instead of reading it from disk
again.

Found with an AI-assisted code review. The fix and this message were
written with AI assistance.

Fixes: 1c06b9126130 ("Ocfs2/move_extents: find the victim alloc group, where the given #blk fits.")
Cc: stable@vger.kernel.org
Co-developed-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Shahak Morag <smorag@akamai.com>
---
Tested on linux-next 20261221 (x86_64, KASAN, QEMU/KVM) with local
mounts only, not in a cluster. The crafted image gives KASAN reports
without the patch and is rejected with it. On a healthy 512 MB volume,
with and without metaecc, 40 goal-directed moves, all to goals beyond
the first cluster group, give the same result as without the patch (35
succeed, 5 fail with ENOSPC) and fsck.ocfs2 finds no errors.
A reproducer is available to the maintainers on request.

Please do not apply v1. The goal check now also reads the group
descriptors one by one with the global bitmap locked, as
ocfs2_move_extent() already did. As I can only test local mounts, a look
from someone with a cluster would help.

Changes in v2:
- take the cluster lock on the global bitmap for the goal check, because
  ocfs2_read_group_descriptor() uses its metadata cache (Sashiko)
- use the dinode that comes with the lock instead of reading it again
- Link to v1: https://patch.msgid.link/20261229-p-31-v1-1-2b53900cc62e@akamai.com
---
 fs/ocfs2/move_extents.c | 77 +++++++++++++++++++++++++++----------------------
 1 file changed, 42 insertions(+), 35 deletions(-)

diff --git a/fs/ocfs2/move_extents.c b/fs/ocfs2/move_extents.c
index 93b45531bf7d..e7fbd87d6968 100644
--- a/fs/ocfs2/move_extents.c
+++ b/fs/ocfs2/move_extents.c
@@ -362,46 +362,31 @@ static int ocfs2_defrag_extent(struct ocfs2_move_extents_context *context,
 }
 
 /*
- * find the victim alloc group, where #blkno fits.
+ * Find the global bitmap group that #vict_blkno fits in. The caller holds the
+ * cluster lock on gb_inode, and gb_bh is the dinode it got with that lock.
  */
-static int ocfs2_find_victim_alloc_group(struct inode *inode,
+static int ocfs2_find_victim_alloc_group(struct inode *gb_inode,
+					 struct buffer_head *gb_bh,
 					 u64 vict_blkno,
-					 int type, int slot,
 					 int *vict_bit,
 					 struct buffer_head **ret_bh)
 {
-	int ret, i, len, bits_per_unit = 0;
+	int ret, i, bits_per_unit;
 	u64 blkno;
-	char namebuf[40];
 
-	struct ocfs2_super *osb = OCFS2_SB(inode->i_sb);
-	struct buffer_head *ac_bh = NULL, *gd_bh = NULL;
+	struct ocfs2_super *osb = OCFS2_SB(gb_inode->i_sb);
+	struct buffer_head *gd_bh = NULL;
 	struct ocfs2_chain_list *cl;
 	struct ocfs2_chain_rec *rec;
 	struct ocfs2_dinode *ac_dinode;
 	struct ocfs2_group_desc *bg;
 
-	len = ocfs2_sprintf_system_inode_name(namebuf, sizeof(namebuf), type, slot);
-	ret = ocfs2_lookup_ino_from_name(osb->sys_root_inode, namebuf, len, &blkno);
-
-	if (ret) {
-		ret = -ENOENT;
-		goto out;
-	}
-
-	ret = ocfs2_read_blocks_sync(osb, blkno, 1, &ac_bh);
-	if (ret) {
-		mlog_errno(ret);
-		goto out;
-	}
-
-	ac_dinode = (struct ocfs2_dinode *)ac_bh->b_data;
+	ac_dinode = (struct ocfs2_dinode *)gb_bh->b_data;
 	cl = &(ac_dinode->id2.i_chain);
 	rec = &(cl->cl_recs[0]);
 
-	if (type == GLOBAL_BITMAP_SYSTEM_INODE)
-		bits_per_unit = osb->s_clustersize_bits -
-					inode->i_sb->s_blocksize_bits;
+	bits_per_unit = osb->s_clustersize_bits -
+				gb_inode->i_sb->s_blocksize_bits;
 	/*
 	 * 'vict_blkno' was out of the valid range.
 	 */
@@ -431,7 +416,13 @@ static int ocfs2_find_victim_alloc_group(struct inode *inode,
 				gd_bh = NULL;
 			}
 
-			ret = ocfs2_read_blocks_sync(osb, blkno, 1, &gd_bh);
+			/*
+			 * The descriptor's bg_bits bounds the bitmap probe and
+			 * the bit updates done by the caller, so it must go
+			 * through the group descriptor validator.
+			 */
+			ret = ocfs2_read_group_descriptor(gb_inode, ac_dinode,
+							  blkno, &gd_bh);
 			if (ret) {
 				mlog_errno(ret);
 				goto out;
@@ -457,8 +448,6 @@ static int ocfs2_find_victim_alloc_group(struct inode *inode,
 
 	ret = -EINVAL;
 out:
-	brelse(ac_bh);
-
 	/*
 	 * caller has to release the gd_bh properly.
 	 */
@@ -473,7 +462,8 @@ static int ocfs2_validate_and_adjust_move_goal(struct inode *inode,
 {
 	int ret, goal_bit = 0;
 
-	struct buffer_head *gd_bh = NULL;
+	struct inode *gb_inode;
+	struct buffer_head *gb_bh = NULL, *gd_bh = NULL;
 	struct ocfs2_group_desc *bg;
 	struct ocfs2_super *osb = OCFS2_SB(inode->i_sb);
 	int c_to_b = 1 << (osb->s_clustersize_bits -
@@ -484,13 +474,27 @@ static int ocfs2_validate_and_adjust_move_goal(struct inode *inode,
 	 */
 	range->me_goal = ocfs2_block_to_cluster_start(inode->i_sb,
 						      range->me_goal);
+
+	gb_inode = ocfs2_get_system_file_inode(osb, GLOBAL_BITMAP_SYSTEM_INODE,
+					       OCFS2_INVALID_SLOT);
+	if (!gb_inode) {
+		mlog(ML_ERROR, "unable to get global_bitmap inode\n");
+		return -EIO;
+	}
+
+	inode_lock(gb_inode);
+
+	ret = ocfs2_inode_lock(gb_inode, &gb_bh, 0);
+	if (ret) {
+		mlog_errno(ret);
+		goto out_unlock_gb_inode;
+	}
+
 	/*
 	 * validate goal sits within global_bitmap, and return the victim
 	 * group desc
 	 */
-	ret = ocfs2_find_victim_alloc_group(inode, range->me_goal,
-					    GLOBAL_BITMAP_SYSTEM_INODE,
-					    OCFS2_INVALID_SLOT,
+	ret = ocfs2_find_victim_alloc_group(gb_inode, gb_bh, range->me_goal,
 					    &goal_bit, &gd_bh);
 	if (ret)
 		goto out;
@@ -521,6 +525,11 @@ static int ocfs2_validate_and_adjust_move_goal(struct inode *inode,
 
 out:
 	brelse(gd_bh);
+	ocfs2_inode_unlock(gb_inode, 0);
+out_unlock_gb_inode:
+	inode_unlock(gb_inode);
+	brelse(gb_bh);
+	iput(gb_inode);
 
 	return ret;
 }
@@ -655,9 +664,7 @@ static int ocfs2_move_extent(struct ocfs2_move_extents_context *context,
 	}
 
 	new_phys_blkno = ocfs2_clusters_to_blocks(inode->i_sb, *new_phys_cpos);
-	ret = ocfs2_find_victim_alloc_group(inode, new_phys_blkno,
-					    GLOBAL_BITMAP_SYSTEM_INODE,
-					    OCFS2_INVALID_SLOT,
+	ret = ocfs2_find_victim_alloc_group(gb_inode, gb_bh, new_phys_blkno,
 					    &goal_bit, &gd_bh);
 	if (ret) {
 		mlog_errno(ret);

---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261228-p-31-ff4d69aa9ee7

Best regards,
--  
Shahak Morag <smorag@akamai.com>


