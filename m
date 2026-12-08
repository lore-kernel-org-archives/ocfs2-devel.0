Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=83.149.199.84
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732093;
	b=KjQ3dhh9HWcl8z34yPbtJz5hVHDiKYb3eVx0lnJgfybuDJBcXnisDLtLgQQLbhH9XIVc
	 02V+hgiPphApEcDn4cBL+1suN+RTtBNivvTYT+ntLinXyL4ElpnoB4eReN8LTwAy3LRER
	 JjEzyw6/q1AnVa9e6X2ZHRgE08jkNVanAh5fk46qzM44bnlr/WARC9v5pcNkHRWU3yXem
	 rtWOCVZdqTagVhrxAg444T9JLQPcZI0JNkWw9bnL15rYcmTVhBMSFCYevFtdYPFZj16VV
	 hZC5x/9qpFbRArCenylcoZQaHv9lT6hUUk0lLizWHHTO0F0R2AmKywXX0rmUImmLQJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732093;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eWi/moCoedJJx79tRfVeSSRSaO7xMEutOfYc8Yp3P+o=;
	b=KoHF2HmCUuikEwobd2/ScXYh0TTgTnG6YAQ9pUpN3CnatlUujofyhOgfdOmRwuiRaJkf
	 p/LlQoWbP+rErMMhLxyG9UZmij4bs6sgqpBGBV0WEBKRMWCoyvz9gfS8/hza124TB4tR7
	 QqQj0DTdGZY9cJLJaNUqWXo3gwIL59RRJbu+OWiNJd3yyXTT+raVdpqIZ81Eq4lihb4jF
	 eKZPslY8yNV7QvQhuyF7CfPBn5njES4Irrf4OwlqQ9axH4mHwxRIN3gVKMvT4mjMZqiq9
	 fSImWy/kpoor+/+uiqYMfbJ5Q+rDAZFKyx+hcUvIiigJPaqCFgaAABhCTzqRUn0WVRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ispras.ru;
	spf=pass smtp.mailfrom=ispras.ru;
	dkim=pass header.d=ispras.ru header.i=@ispras.ru header.a=rsa-sha256 header.s=default header.b=TxSn12GG;
	arc=none smtp.remote-ip=83.149.199.84
Received: from mail.ispras.ru (mail.ispras.ru [83.149.199.84])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3B390606A6A4
	for <ocfs2-devel@lists.linux.dev>; Tue,  8 Dec 2026 12:14:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B390606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ispras.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ispras.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ispras.ru header.i=@ispras.ru header.a=rsa-sha256 header.s=default header.b=TxSn12GG
Received: from ubuntu-jammy.. (unknown [5.144.68.17])
	by mail.ispras.ru (Postfix) with ESMTPSA id 6300740737BF;
	Tue,  8 Dec 2026 12:05:39 +0000 (UTC)
DKIM-Filter: OpenDKIM Filter v2.11.0 mail.ispras.ru 6300740737BF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ispras.ru;
	s=default; t=1796731539;
	bh=eWi/moCoedJJx79tRfVeSSRSaO7xMEutOfYc8Yp3P+o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=TxSn12GGJO/bOYJLdu/YoAbZhFot1Ij72qZj2KyG690dJNFuSYpoCpZkgZmvlGnTq
	 a6Vugusp+jIpDfWOpRNm7w7wS06PhCcCbRjaP/iFp6HntFMdrud5fbEmXV853txZSY
	 n1XT+6kbFtk110YyQxDRDqeC2nVwcnu1W8hnwgWc=
From: Dmitry Morgun <d.morgun@ispras.ru>
To: ocfs2-devel@lists.linux.dev
Cc: mark@fasheh.com,
	jlbec@evilplan.org,
	joseph.qi@linux.alibaba.com,
	heming.zhao@suse.com,
	lvc-project@linuxtesting.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 1/2] ocfs2: validate la_size before ocfs2_clear_local_alloc()
Date: Tue,  8 Dec 2026 12:04:57 +0000
Message-Id: <d8d8fe6cf34322393c2f9f0b071f9b6e2a3aa196.1794867222.git.d.morgun@ispras.ru>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1794867222.git.d.morgun@ispras.ru>
References: <cover.1794867222.git.d.morgun@ispras.ru>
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

la_size, like the journal dirty flag, is read from disk. If dirty != 0,
ocfs2_begin_local_alloc_recovery() is called, which invokes
ocfs2_clear_local_alloc(). At this point, ocfs2_clear_local_alloc()
uses la_size as the loop bound without validating it first. If
la_size is oversized, the loop writes past the end of la_bitmap and
may eventually start writing into memory that has already been freed.

BUG: KASAN: use-after-free in ocfs2_clear_local_alloc fs/ocfs2/localalloc.c:919 [inline]
BUG: KASAN: use-after-free in ocfs2_begin_local_alloc_recovery+0xb07/0xc00 fs/ocfs2/localalloc.c:515
CPU: 1 PID: 2386 Comm: syz.2.190 Not tainted 6.1.174-syzkaller-00520-g10c505401422 #0
Hardware name: QEMU Standard PC (i440FX + PIIX, 1996), BIOS 1.17.0-debian-1.17.0-1 04/01/2014
Call Trace:
 <TASK>
 ocfs2_clear_local_alloc fs/ocfs2/localalloc.c:919 [inline]
 ocfs2_begin_local_alloc_recovery+0xb07/0xc00 fs/ocfs2/localalloc.c:515
 ocfs2_check_volume fs/ocfs2/super.c:2448 [inline]
 ocfs2_mount_volume fs/ocfs2/super.c:1819 [inline]
 ocfs2_fill_super+0x2033/0x3dc0 fs/ocfs2/super.c:1082
 mount_bdev+0x356/0x410 fs/super.c:1443
 legacy_get_tree+0x108/0x220 fs/fs_context.c:632
 vfs_get_tree+0x8e/0x300 fs/super.c:1573
 do_new_mount fs/namespace.c:3078 [inline]
 path_mount+0x6af/0x1f70 fs/namespace.c:3408
 do_mount fs/namespace.c:3421 [inline]
 __do_sys_mount fs/namespace.c:3629 [inline]
 __se_sys_mount fs/namespace.c:3606 [inline]
 __x64_sys_mount+0x283/0x300 fs/namespace.c:3606
 do_syscall_x64 arch/x86/entry/common.c:46 [inline]
 do_syscall_64+0x35/0x80 fs/namespace.c:76
 entry_SYSCALL_64_after_hwframe+0x6e/0xd8

The existing la_size check in ocfs2_load_local_alloc() runs after
ocfs2_clear_local_alloc() on this recovery path. Memory corruption
can therefore occur before the invalid size is detected and
-EINVAL is returned.

Reject inodes without OCFS2_LOCAL_ALLOC_FL in
ocfs2_begin_local_alloc_recovery() before copying or clearing the
bitmap, reporting corruption through ocfs2_error(). The recovery
code interprets id2 as i_lab, so it must not proceed when the local
allocation flag is missing.

Add la_size validation to ocfs2_validate_inode_block() for inodes
marked with OCFS2_LOCAL_ALLOC_FL. Reject zero or a size exceeding
the bitmap capacity through ocfs2_error(), which handles corruption
according to the errors= mount policy. The flag check in recovery
prevents a corrupted inode from bypassing this validation by
clearing OCFS2_LOCAL_ALLOC_FL.

Keep the existing size check in ocfs2_load_local_alloc(), whose
flag check also accepts OCFS2_BITMAP_FL without OCFS2_LOCAL_ALLOC_FL.

Found by Linux Verification Center (linuxtesting.org) with Syzkaller.

Fixes: ccd979bdbce9 ("[PATCH] OCFS2: The Second Oracle Cluster Filesystem")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Morgun <d.morgun@ispras.ru>
---
v5:
- Split validation and recovery error handling into a two-patch
  series. Recovery error handling is now in patch 2/2.
- Report a missing OCFS2_LOCAL_ALLOC_FL through ocfs2_error()
  instead of returning -EINVAL.
- Correct the description of ocfs2_error() behavior according to
  the errors= mount policy (Joseph Qi).

Link to v4:
https://lore.kernel.org/ocfs2-devel/20261006122842.1537-1-d.morgun@ispras.ru/

v4:
- Supersede v3, which was an unintended resend of the v1-based
  implementation.
- Move la_size validation from
  ocfs2_begin_local_alloc_recovery() to
  ocfs2_validate_inode_block() (Joseph Qi).
- Reject local allocation recovery when OCFS2_LOCAL_ALLOC_FL is
  missing, before copying or clearing the bitmap (Heming Zhao).
- Keep the existing size check in ocfs2_load_local_alloc().
- Add an unconditional recovery-thread exit on error.

Link to v3:
https://lore.kernel.org/ocfs2-devel/20260831143734.7243-1-d.morgun@ispras.ru/

v3:
- Unintended resend of the v1-based implementation.

v2:
- Not posted publicly.

Link to v1:
https://lore.kernel.org/all/20260810113508.8513-1-d.morgun@ispras.ru/

 fs/ocfs2/inode.c      | 13 +++++++++++++
 fs/ocfs2/localalloc.c |  9 ++++++++-
 2 files changed, 21 insertions(+), 1 deletion(-)

diff --git a/fs/ocfs2/inode.c b/fs/ocfs2/inode.c
index 80c36c60a..45bc712cf 100644
--- a/fs/ocfs2/inode.c
+++ b/fs/ocfs2/inode.c
@@ -1784,6 +1784,19 @@ int ocfs2_validate_inode_block(struct super_block *sb,
 		}
 	}
 
+	if (le32_to_cpu(di->i_flags) & OCFS2_LOCAL_ALLOC_FL) {
+		struct ocfs2_local_alloc *la = &di->id2.i_lab;
+
+		if (la->la_size == 0 ||
+		    le16_to_cpu(la->la_size) > ocfs2_local_alloc_size(sb)) {
+			rc = ocfs2_error(sb,
+					 "Invalid dinode #%llu: invalid la_size %u\n",
+					 (unsigned long long)bh->b_blocknr,
+					 le16_to_cpu(la->la_size));
+			goto bail;
+		}
+	}
+
 	rc = 0;
 
 bail:
diff --git a/fs/ocfs2/localalloc.c b/fs/ocfs2/localalloc.c
index 82d290cf4..89c1e292d 100644
--- a/fs/ocfs2/localalloc.c
+++ b/fs/ocfs2/localalloc.c
@@ -505,6 +505,14 @@ int ocfs2_begin_local_alloc_recovery(struct ocfs2_super *osb,
 		goto bail;
 	}
 
+	alloc = (struct ocfs2_dinode *)alloc_bh->b_data;
+	if (!(le32_to_cpu(alloc->i_flags) & OCFS2_LOCAL_ALLOC_FL)) {
+		status = ocfs2_error(osb->sb,
+				     "Invalid local alloc inode #%llu: missing flag\n",
+				     (unsigned long long)OCFS2_I(inode)->ip_blkno);
+		goto bail;
+	}
+
 	*alloc_copy = kmalloc(alloc_bh->b_size, GFP_KERNEL);
 	if (!(*alloc_copy)) {
 		status = -ENOMEM;
@@ -512,7 +520,6 @@ int ocfs2_begin_local_alloc_recovery(struct ocfs2_super *osb,
 	}
 	memcpy((*alloc_copy), alloc_bh->b_data, alloc_bh->b_size);
 
-	alloc = (struct ocfs2_dinode *) alloc_bh->b_data;
 	ocfs2_clear_local_alloc(alloc);
 
 	ocfs2_compute_meta_ecc(osb->sb, alloc_bh->b_data, &alloc->i_check);
-- 
2.34.1

