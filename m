Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797648189;
	b=MO2tPI+s9pEOEaOvipWKJ2aS/K2/XwQ3iQHEp1GzzOYLbf5vNzWlb46hPqFqPviMHRkv
	 Cl5k8SLsIyujH329Bh4qfZO0m6d83RtEAU23qb1HO3wngBmTXrZ0mKal5/KnFT0jDT+Ww
	 78qq/FN4vwwJQRvAiPMIcN1QCPxgVjDGOUrCEjLK2xK2hGksmMqR7WqQsApzsS/YsRsYq
	 dcz/er+22FdlSTWpCSiyfqweopHxC+mnKCZuWCdroerSH9jmkkDMAEMy3Hnwef1vvmkAH
	 VOcbhwijirMPLr54eQy/NXs3aRKjhiyqAUnB8aESNp64xzobA4EGR6YpEw36QgQgVrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797648189;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lSf8HM+2SKICNe/tjB2bmZG3B1Hpglfq3IeRiYXSHjE=;
	b=dGor/lLWUxhYAc60zmP3yxs8UotVdJwc1F1useF/RGIACvD5SfAS4nWG57xARTd1DL/c
	 ngFc9ljFjtKSR7VBCuL5OVsBntIPAeJL4BFdw0FByV1N/Q2nTiLI3p1tbrGQ0IWJdoDms
	 wvJ/DbxVymZr3zBN5FrV5zdNcpVN7x9gdxyszAZU0w7lTJuqRhd2h7fSbQaOYnSur89PE
	 4VQcTAO7L1LEkJtHJC/HbuTrW5INNLHfmQ36Xj2au9A+1TBrl+AK96hTh/16O+ggkSZTa
	 xbnlnZhqhGLzbfLLseiID7Clm+TWVe3tJnN95Goq+yf3mFD2rlgaPM/mCBRAgoy1IeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=SvEkMNDM;
	arc=none smtp.remote-ip=115.124.30.133
Received: from out30-133.freemail.mail.aliyun.com (out30-133.freemail.mail.aliyun.com [115.124.30.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B192E606A32D
	for <ocfs2-devel@lists.linux.dev>; Sat, 19 Dec 2026 02:43:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B192E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=SvEkMNDM
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797648186; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=lSf8HM+2SKICNe/tjB2bmZG3B1Hpglfq3IeRiYXSHjE=;
	b=SvEkMNDMAK0p2hDX2rt4987ZbWAfWmlPbGMj5QXoldmEU7yKonB4C2sE1KAaovSGYvbdIqcHRLwBf8LdAFOyVF77UJnPz7p9VllvS92unyxiGANIXvvgBky7wiw4zVOWhX4dkbnAD+6ojmB9lqM/RfIn1qI3xUqJTGPx+i8zgsc=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R171e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=12;SR=0;TI=SMTPD_---0XHflqtf_1797648185;
Received: from localhost(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XHflqtf_1797648185 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sat, 19 Dec 2026 10:43:05 +0800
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
Subject: [PATCH] jbd2: guard j_sb_buffer in jbd2_journal_update_sb_errno()
Date: Sat, 19 Dec 2026 10:42:56 +0800
Message-Id: <20261219024256.504843-1-joseph.qi@linux.alibaba.com>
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
will not write back a bogus superblock.  jbd2_journal_destroy() guards
j_sb_buffer before writing the superblock, but it first calls
jbd2_journal_abort() when jbd2_check_fs_dev_write_error() reports a
writeback error, and jbd2_journal_abort() -> jbd2_journal_update_sb_errno()
dereferences j_sb_buffer unconditionally:

  BUG: KASAN: null-ptr-deref in jbd2_journal_update_sb_errno
  Write of size 8 at addr 0000000000000000
  jbd2_journal_update_sb_errno (fs/jbd2/journal.c:2056)
  jbd2_journal_abort (fs/jbd2/journal.c:2628)
  jbd2_journal_destroy (fs/jbd2/journal.c:2179)
  ocfs2_journal_shutdown (fs/ocfs2/journal.c:1126)
  ocfs2_mount_volume (fs/ocfs2/super.c:1817)

This is reachable when mounting a corrupted ocfs2 image: ocfs2_journal_init()
marks the journal loaded, then jbd2_journal_load() -> journal_reset() fails
with "Journal too short" and NULLs j_sb_buffer; the mount error path destroys
the journal and, if a fs-dev writeback error is recorded, aborts it and
dereferences the NULL j_sb_buffer.

Return early from jbd2_journal_update_sb_errno() when j_sb_buffer is NULL;
there is no superblock buffer to update in that case.  This also covers the
ext4 caller.

Reported-by: Kun Hu <huk23@m.fudan.edu.cn>
Link: https://lore.kernel.org/ocfs2-devel/0FA09DCE-DC1E-4E56-A460-4E540C82A3AE@m.fudan.edu.cn/
Fixes: f6f50e28f0cb ("jbd2: Fail to load a journal if it is too short")
Cc: <stable@vger.kernel.org>
Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
---
 fs/jbd2/journal.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/jbd2/journal.c b/fs/jbd2/journal.c
index a1d87655dde4..9d4efa824793 100644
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
-- 
2.39.3

