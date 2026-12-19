Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797665419;
	b=FC39eEPw3zIme5v8gyn2oq6M8Umza58WqWesctgxj9Qss33asTi+HA53rNJWo7i59iod
	 HZo1PXbJIgFkZ0vdARBU6Blmiscst7+Eiw1/g1wiV5FtvdAXHbZG8O5nZ8VnKEnIqTzes
	 RC5Yw4opz0lxBsddU+VOb4l4ka3RiE2nPzOohxRM1NL+vRYAD3SEoixfbt38f28SdId/9
	 1YB1FVbQK+5yeH93Ivtw+2ujUJo45X73FBQiVM7AI9uTyL9t+NftnOndyiCTtlX+7CyF/
	 DzT3BjR82wKWWXIileJ1muG2qG28u9oJNRrwag2/rluNlpdaWWtC+dmgjclqGe7pIwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665419;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=168m78fuTAzGlKHNA8gtJ2fpxsiQDG62qNHLQUBNv2w=;
	b=yMW3SDgH40YTyrBAIbHdpx/59tQ7ZDGcK8T8rPBXHG24AV1En8MBW8MfvG08XrN7JgXt
	 OiW4UhRKrrdHsdvkEcSdp0kf9TRzAgAZ1KXxhX0CHJVcMq++vGPVyfX9dkTt4Ea7NwePJ
	 n2gYd/tj3tqcDXkwx0qonrBRxFYOLBsUxT9xTf/WQY7acsNBHmLGA5BtyOCTAxrhn1IsQ
	 QV8NPz12We56pr52sA7nEurBtVguJDp2JIeNI8nDx1C+uIcjtWacQ4+7gu0YB2a29ouZj
	 lR6Tp9LMDW6p1xYW2s4W8BnghoQFbXMJUz7lGMo7OanpHzjUxUHiD+kOC4imxlOtf/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=epswAZDK;
	arc=none smtp.remote-ip=115.124.30.130
Received: from out30-130.freemail.mail.aliyun.com (out30-130.freemail.mail.aliyun.com [115.124.30.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2443606A338
	for <ocfs2-devel@lists.linux.dev>; Sat, 19 Dec 2026 07:30:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2443606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=epswAZDK
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797665409; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=168m78fuTAzGlKHNA8gtJ2fpxsiQDG62qNHLQUBNv2w=;
	b=epswAZDKDR6txvMducwgvNdZKRJ2rsWAMjZNlrqSjiMQrFkkIs2E70fI/3PdA1GacvFD0RmJPJmWdBNhkODNsPAOgKYjaF+LbDpDqqmDw+7nvGr8++o7np4aU7YKkyq8xeJ+wiwubgWrIcqwG+bopI7doRAZZQaw/pJ/WOTw724=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R611e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=12;SR=0;TI=SMTPD_---0XHgGbqd_1797665407;
Received: from localhost(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XHgGbqd_1797665407 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sat, 19 Dec 2026 15:30:08 +0800
From: Joseph Qi <joseph.qi@linux.alibaba.com>
To: Theodore Ts'o <tytso@mit.edu>,
	Jan Kara <jack@suse.cz>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Heming Zhao <heming.zhao@suse.com>,
	Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	linux-ext4@vger.kernel.org,
	ocfs2-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Joseph Qi <joseph.qi@linux.alibaba.com>,
	Kun Hu <huk23@m.fudan.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH v2] jbd2: fix NULL superblock deref and lost error on journal load failure
Date: Sat, 19 Dec 2026 15:29:58 +0800
Message-Id: <20261219072958.1277992-1-joseph.qi@linux.alibaba.com>
X-Mailer: git-send-email 2.39.3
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

journal_fail_superblock() clears journal->j_sb_buffer when the journal
superblock cannot be validated or reset, so that jbd2_journal_destroy()
will not write back a bogus superblock.  Two problems remain on that
path.

First, jbd2_journal_destroy() calls jbd2_journal_abort() when
jbd2_check_fs_dev_write_error() reports a writeback error, before it
checks j_sb_buffer.  jbd2_journal_abort() -> jbd2_journal_update_sb_errno()
dereferences j_sb_buffer unconditionally, so a NULL j_sb_buffer crashes:

  BUG: KASAN: null-ptr-deref in jbd2_journal_update_sb_errno
  Write of size 8 at addr 0000000000000000
  jbd2_journal_update_sb_errno (fs/jbd2/journal.c:2056)
  jbd2_journal_abort (fs/jbd2/journal.c:2628)
  jbd2_journal_destroy (fs/jbd2/journal.c:2179)
  ocfs2_journal_shutdown (fs/ocfs2/journal.c:1126)
  ocfs2_mount_volume (fs/ocfs2/super.c:1817)

This is reachable when mounting a corrupted ocfs2 image:
ocfs2_journal_init() marks the journal loaded, then jbd2_journal_load()
-> journal_reset() fails with "Journal too short" and NULLs j_sb_buffer;
the mount error path destroys the journal and aborts it on a recorded
fs-dev writeback error.  Gating that abort on the fs-dev errseq, rather
than the checkpoint IO error flag, is what lets it fire on mount failure.

Second, that writeback error is passed to jbd2_journal_abort() but not
to the return value, and the only other place setting err (-EIO) is
inside the if (journal->j_sb_buffer) block.  With j_sb_buffer NULL,
jbd2_journal_destroy() returns 0 even though it aborted the journal.
ocfs2_journal_shutdown() then treats the destroy as successful and calls
ocfs2_journal_toggle_dirty(osb, 0, 0), clearing the dirty flag so the
next mount skips recovery that should have run.

Return early from jbd2_journal_update_sb_errno() when j_sb_buffer is
NULL (there is no superblock buffer to update; this also covers the
ext4 caller), and propagate the writeback error to
jbd2_journal_destroy()'s return value so the caller does not mark the
journal clean after a failed writeback.

Reported-by: Kun Hu <huk23@m.fudan.edu.cn>
Link: https://lore.kernel.org/ocfs2-devel/0FA09DCE-DC1E-4E56-A460-4E540C82A3AE@m.fudan.edu.cn/
Fixes: 62ec1707cb07 ("jbd2: replace journal state flag by checking errseq")
Cc: <stable@vger.kernel.org>
Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
---
 fs/jbd2/journal.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/fs/jbd2/journal.c b/fs/jbd2/journal.c
index a1d87655dde4..1351d6d012cc 100644
--- a/fs/jbd2/journal.c
+++ b/fs/jbd2/journal.c
@@ -2053,6 +2053,10 @@ void jbd2_journal_update_sb_errno(journal_t *journal)
 	journal_superblock_t *sb = journal->j_superblock;
 	int errcode;
 
+	/* j_sb_buffer is NULL after journal_fail_superblock(); nothing to write */
+	if (!journal->j_sb_buffer)
+		return;
+
 	lock_buffer(journal->j_sb_buffer);
 	errcode = journal->j_errno;
 	if (errcode == -ESHUTDOWN)
@@ -2175,8 +2179,10 @@ int jbd2_journal_destroy(journal_t *journal)
 	 */
 	if (!is_journal_aborted(journal)) {
 		int ret = jbd2_check_fs_dev_write_error(journal);
-		if (ret)
+		if (ret) {
 			jbd2_journal_abort(journal, ret);
+			err = ret;
+		}
 	}
 
 	if (journal->j_sb_buffer) {
-- 
2.39.3

