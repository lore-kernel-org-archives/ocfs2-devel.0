Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735413;
	b=5SmEhpYnYA0V+BJNFE5+DmUnPUXHqSUDmbOJLinr+MoDubxBZOeE456PlNVr+7oggVID
	 mIsekAeW5IMoBFIRL+74Pld/lPL4LK0aS9h5U3Rxufwyy/xVCy/5JSti6zUwDnj7QKg/0
	 fY4FRBDrTAtWzRMH6c73BB0nOqUtDm80UnqzqtM08R23JqLDwSmGbDsqw2rOBKKTGWpmb
	 e6DMbbooAcTjntxoup7uV0jcu2ZhG/gDR01jRoALnJxdwfNE7zYzTGGPTx7/uwsyQtz6U
	 04gDS8jutREgeOEczHSEHJMv0JusWJm7FTEOu6D5Q/o8E8rV3gPwSAAaco2sZwNOjwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735413;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=SW+ZIt/Bxx4gPvoFIV6wjadYxdckIjzdip+AMypWQ+M=;
	b=HGxI0Ka4UTHbMnv3/sNj0PqU6ZP1pnkYnMGpPlfzFvTWWzjo4VNBZKOrjjMvvqTzncOD
	 isJPGX1x5ZYByVuw8ZFGDQqobFmJSYvWSL2ywTVpj6RFUV5aM4YEgSOWhm3rJY9s4+n/M
	 8UaQkKW0mlBuRQiJAEBUBfzW5DY21k6qJfcSVa79cKK7eP783aZCwvpddQ12SNOouX6cQ
	 vqSORrJthcv6NnXx+KlemLmodACdxybKBt5bc7+PHmYe5eDivFGknrn6SDFn+MjVr4rxV
	 InuM3Qxo7irvVwk1AcNcY/G6gSi0+cg7Zv6zTy+Eebo3OYPu35Yf9jMxu66bsUSSppQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pegaprox.com;
	spf=pass smtp.mailfrom=pegaprox.com;
	dkim=pass header.d=pegaprox.com header.i=@pegaprox.com header.a=rsa-sha256 header.s=protonmail header.b=J+reaSJE;
	arc=none smtp.remote-ip=79.135.106.113
Received: from mail-106113.protonmail.ch (mail-106113.protonmail.ch [79.135.106.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 240BA606A685
	for <ocfs2-devel@lists.linux.dev>; Tue,  8 Dec 2026 13:10:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 240BA606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pegaprox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pegaprox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pegaprox.com header.i=@pegaprox.com header.a=rsa-sha256 header.s=protonmail header.b=J+reaSJE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pegaprox.com;
	s=protonmail; t=1796735409; x=1796994609;
	bh=SW+ZIt/Bxx4gPvoFIV6wjadYxdckIjzdip+AMypWQ+M=;
	h=From:To:Cc:Subject:Date:Message-ID:From:To:Cc:Date:Subject:
	 Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=J+reaSJEIeEgcQtNAOCi7wkQT5LyPosJ9YAEK/LkhXKa/EeeWSukg+l8RU+291XWI
	 26tyIH/vX33snlmhp/95Hy5kWCgnF2BFTj9NzzpUVZ6l7nlppconioN3kcY1hBDLAg
	 YxdvKFRflTfF0Ef5Z9pe6hlDaKOq4yaEmYO1sNbVpkdPPU/0MJ1kXzegVOpCFB2DOf
	 WGdjt8RW3v/PmLX97CRUoZxn6StzrOwOlHWBmGXIzS0EDD/OxYZD+i1kzsoF2hInK1
	 wrT58oJ6eJiKXkAwy1Gj+Kn79RqHbt0c7z3f7LwrlHy3YyD55xjndUV6MmlhWnwrDs
	 1N3qKOzdJvF9w==
X-Pm-Submission-Id: 4jkK7w42fNz1DFF2
From: Nico Schmidt <nico.schmidt@pegaprox.com>
To: mark@fasheh.com,
	jlbec@evilplan.org,
	joseph.qi@linux.alibaba.com
Cc: heming.zhao@suse.com,
	ocfs2-devel@lists.linux.dev
Subject: [PATCH] ocfs2: write out the folios zeroed for a direct write
Date: Tue,  8 Dec 2026 14:10:02 +0100
Message-ID: <20261208130948.644482-1-nico.schmidt@pegaprox.com>
X-Mailer: git-send-email 2.43.0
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

An O_DIRECT write that allocates a cluster, or writes into an unwritten
one, zeroes the part of the cluster it does not cover through the page
cache: ocfs2_dio_wr_get_block() runs ocfs2_write_begin_nolock() and
ocfs2_write_end_nolock(), which leave the zeroed folios dirty for
writeback.  i_size is only updated by ocfs2_dio_end_io_write() once the
I/O is done.  With a cluster size larger than the page size, the folios
in front of a write that extends the file therefore lie wholly beyond
i_size until the write completes.

If writeback runs in that window, for example the ordered data flush of
a jbd2 commit forced by an fsync() on the same file system, or an
fdatasync() of the file itself, mpage_writepages() falls back to
block_write_full_folio(), which unlocks a folio beyond i_size without
writing it.  The folio ends up clean while its buffers stay dirty.  This
has two effects:

- The zeroes never reach the disk.  When the direct write completes, the
  cluster is marked written and i_size covers it, so everything that
  reads the range from disk (O_DIRECT readers, other nodes, any reader
  after the folio is dropped) gets the old contents of those blocks,
  such as data of a deleted file.

- A later O_DIRECT write into the range cannot invalidate the folio,
  since try_to_free_buffers() fails on the dirty buffers, and falls back
  to a buffered write.  mark_buffer_dirty() returns early for a buffer
  that is already dirty, so the folio stays clean, and the
  filemap_write_and_wait_range() of the fallback writes nothing.  The
  write returns the full length, but the data is only in the page cache:
  O_DIRECT readers see the old blocks, and the data is lost once the
  folio is dropped.

Write the zeroed buffers out in ocfs2_write_end_nolock() for direct
writes, while the folios are still locked, and clear the folio dirty flag
once they are on disk.  All buffers are submitted before waiting on any
of them.  If the write fails, the mapping fails with -EIO; the cluster
then stays unwritten and keeps reading as zeroes.  Patch 9/10 of the
series that moves the ocfs2 direct I/O path to iomap [1] takes the same
approach there; this does it for the buffer_head path.

The zero-extend path had the same problem and was fixed by commit
6bba4471f0cc ("ocfs2: fix data corruption by fallocate") by updating
i_size before the folio is unlocked.  That cannot be done here, since
i_size must not cover a direct write before its data is on disk.

The problem showed up as corrupted guest data in QEMU disk images
(qcow2, cache=none) on OCFS2.  It was reproduced on v7.4-rc5 with a local
mode volume (4K blocks, 1M clusters) and a test program that issues such
writes while another thread calls fsync() or fdatasync(); the program is
available on request.  The analysis, the test program and this patch
were prepared with the help of an AI coding assistant (Claude Code).

Kernels before v6.14 keep the folios in w_pages and need an adapted
backport.

Link: https://lore.kernel.org/r/20261201100724.2909559-10-joseph.qi@linux.alibaba.com [1]
Fixes: c15471f79506 ("ocfs2: fix sparse file & data ordering issue in direct io")
Cc: stable@vger.kernel.org # v6.14+
Signed-off-by: Nico Schmidt <nico.schmidt@pegaprox.com>
---
 fs/ocfs2/aops.c | 69 +++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 69 insertions(+)

diff --git a/fs/ocfs2/aops.c b/fs/ocfs2/aops.c
index 4acdbb708..3883f46bb 100644
--- a/fs/ocfs2/aops.c
+++ b/fs/ocfs2/aops.c
@@ -1924,6 +1924,65 @@ static void ocfs2_write_end_inline(struct inode *inode, loff_t pos,
 	     le16_to_cpu(di->i_dyn_features));
 }
 
+/*
+ * A direct write into a new or unwritten cluster zeroes the part of the
+ * cluster it does not cover through the page cache, while i_size is only
+ * updated in ocfs2_dio_end_io_write().  Writeback that runs before that
+ * skips the folios lying beyond i_size: such a folio is cleaned without
+ * being written and its buffers stay dirty.  The zeroes never reach the
+ * disk, the cluster exposes its old blocks once it is marked written, and
+ * a later direct write cannot invalidate the folio and falls back to a
+ * buffered write that does not reach the disk either.
+ *
+ * Write the zeroed buffers out while the folios are still locked.
+ */
+static int ocfs2_dio_write_zeroed_folios(struct ocfs2_write_ctxt *wc)
+{
+	struct buffer_head *head, *bh;
+	int i, ret = 0;
+
+	/* Start all writes before waiting, a cluster may span many folios. */
+	for (i = 0; i < wc->w_num_folios; i++) {
+		if (!wc->w_folios[i])
+			continue;
+		head = folio_buffers(wc->w_folios[i]);
+		if (!head)
+			continue;
+
+		bh = head;
+		do {
+			clear_buffer_write_io_error(bh);
+			write_dirty_buffer(bh, REQ_SYNC);
+			bh = bh->b_this_page;
+		} while (bh != head);
+	}
+
+	for (i = 0; i < wc->w_num_folios; i++) {
+		bool failed = false;
+
+		if (!wc->w_folios[i])
+			continue;
+		head = folio_buffers(wc->w_folios[i]);
+		if (!head)
+			continue;
+
+		bh = head;
+		do {
+			wait_on_buffer(bh);
+			if (buffer_write_io_error(bh))
+				failed = true;
+			bh = bh->b_this_page;
+		} while (bh != head);
+
+		if (failed)
+			ret = -EIO;
+		else
+			folio_clear_dirty_for_io(wc->w_folios[i]);
+	}
+
+	return ret;
+}
+
 int ocfs2_write_end_nolock(struct address_space *mapping, loff_t pos,
 		unsigned len, unsigned copied, void *fsdata)
 {
@@ -2012,6 +2071,14 @@ int ocfs2_write_end_nolock(struct address_space *mapping, loff_t pos,
 		}
 	}
 
+	if (wc->w_type == OCFS2_WRITE_DIRECT) {
+		ret = ocfs2_dio_write_zeroed_folios(wc);
+		if (ret) {
+			mlog_errno(ret);
+			copied = ret;
+		}
+	}
+
 out_write_size:
 	/* Direct io do not update i_size here. */
 	if (wc->w_type != OCFS2_WRITE_DIRECT) {
@@ -2253,6 +2320,8 @@ static int ocfs2_dio_wr_get_block(struct inode *inode, sector_t iblock,
 	}
 
 	ret = ocfs2_write_end_nolock(inode->i_mapping, pos, len, len, wc);
+	if (ret < 0)
+		goto unlock;
 	BUG_ON(ret != len);
 	ret = 0;
 unlock:
-- 
2.43.0

