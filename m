Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593124;
	b=MWgrtr31SS4EAuo3KH5bisAuR/FILcFLGTrxmfOpXAXi+msd71IMAfVAfnZ0C74NKt7l
	 NwjPRY8+dhebxwUEl8AccD7vyHpAlfi70pVEnn829HoRL8NkkgyQTVTGMfe0NDsLTXphN
	 CfpY3hleONYibYexasiCx6yvPFpyK7rprUnTiV34Rc7YPuaxoPDCccP7SfQy4DpF5c2Mj
	 MXyFMFyMr6REwrK1T46V+kefME191Pp4C5AQ3RQ69TI1U0Y17bdEXXyM9DM5G936p9IKB
	 tqlXq9rfAHTdSbK7u7w8//Pg01hIIhuYKYXKDTbiHrIRUW2T38RlXokzUxNSiXNyoEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593124;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=soXeugL/SUrj7cFCOQBMLRJcSOr8SC3iOLPuFNEiB6c=;
	b=5e/P9YaHpMuTLX0XTDABesDTCaHLzGGnXXAESIoKQ0Z0tIcOQ5CV+wYa1iYV19byPbL+
	 I3/AGVMMaPpW7108Ew9YmIoSwYGXVAiIYff+4d6ve2xfFEf6b7RjQdSJgwRtuIvhJRiWN
	 bcmVkUQQwA8y6xFcdHC43gIwj3xgTAbS7kSl0jsZsq6len2G6U3NCcoK9SB8DAP+C4OEq
	 bwA39otxSbM66lGmQKUf1nmcvV7Sl4yw9Y0zwQ6ZMl+bxYirZfM64HSs7r6SQ+OaS9Rq2
	 hMPUmZbYrMbzGtgl8Dww9Dlh0f279wGEttXgAqkmJfqbS71H9wfJELNOiR/1r00qxww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pegaprox.com;
	spf=pass smtp.mailfrom=pegaprox.com;
	dkim=pass header.d=pegaprox.com header.i=@pegaprox.com header.a=rsa-sha256 header.s=protonmail header.b=ZFLJaPLK;
	arc=none smtp.remote-ip=185.70.43.170
Received: from mail-43170.protonmail.ch (mail-43170.protonmail.ch [185.70.43.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12A1C606A32D
	for <ocfs2-devel@lists.linux.dev>; Fri, 18 Dec 2026 11:25:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12A1C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pegaprox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pegaprox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pegaprox.com header.i=@pegaprox.com header.a=rsa-sha256 header.s=protonmail header.b=ZFLJaPLK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pegaprox.com;
	s=protonmail; t=1797593121; x=1797852321;
	bh=soXeugL/SUrj7cFCOQBMLRJcSOr8SC3iOLPuFNEiB6c=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=ZFLJaPLK5QqhZdNOiaw2NuHexcqq4BD2tnvgFtEbmF5Q7eyupzmsPvKsEU+SQmjBi
	 atukDNBGBTzKVGPOMRdXMKURpENugJx3vL+F1r3B0bscdorSfuu/rbmH3y2N/Rl0fl
	 7jdt/idXrrAS2gSUkRebFkK6TtRNDJTKYqVJzd1sP7vsAmbLo97arMwr97E+/RDtg3
	 ZyBcBpMdqUWshej8xiHFYXzS38wTZbW2cmE8JQKxaIH0VN1MqP4u/uyS+1ex2NcfBo
	 4+WLkWZ9nFWGNn4PCbWhiMucHxhGIWyY58hKLFfwnMmPZZgfrVkgA99PG5xAqoo7/y
	 zpQXuTxiFDXCA==
X-Pm-Submission-Id: 4jrQLJ6BwRz1DDqv
From: Nico Schmidt <nico.schmidt@pegaprox.com>
To: mark@fasheh.com,
	jlbec@evilplan.org,
	joseph.qi@linux.alibaba.com
Cc: heming.zhao@suse.com,
	ocfs2-devel@lists.linux.dev
Subject: [PATCH 1/2] ocfs2: make fsync wait for the extent conversion of a direct write
Date: Fri, 18 Dec 2026 12:23:44 +0100
Message-ID: <20261218112310.901334-1-nico.schmidt@pegaprox.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218112309.901334-0-nico.schmidt@pegaprox.com>
References: <20261218112309.901334-0-nico.schmidt@pegaprox.com>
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

An O_DIRECT write into a hole or into an unwritten extent inside i_size
allocates the cluster as unwritten in ocfs2_dio_wr_get_block() and
clears the unwritten flag in ocfs2_dio_end_io_write() once the data is
on disk, each in a transaction of its own.  Neither transaction is
recorded in the inode's fsync tids: ocfs2_write_end_nolock() skips
ocfs2_update_inode_fsync_trans() for direct writes, and
ocfs2_dio_end_io_write() only reaches it through ocfs2_set_inode_size()
when the write extends i_size.

ocfs2_sync_file() waits for nothing but i_datasync_tid (i_sync_tid for
fsync), so fdatasync(), fsync() and the generic_write_sync() of an
O_DSYNC write completed by aio return as soon as the data is on disk,
without committing the transaction that makes it reachable.  If the
node crashes before the next journal commit, the journal replay leaves
the range a hole or unwritten, and data the application was told is
stable reads back as zeroes.  The window is the commit interval (5 s by
default) unless something else forces a commit.  Overwrites of written
blocks and writes that extend i_size are not affected.

Record the conversion transaction in ocfs2_dio_end_io_write(), as the
other extent tree changes do.  The allocation in ocfs2_dio_wr_get_block()
is always followed by this conversion, in the same or a later
transaction, so waiting for the conversion covers the allocation too.

Reproduced on v7.4-rc5 in a QEMU guest (local mode volume, 1M
clusters) with 64 KiB O_DIRECT writes into a sparse and into a
fallocated file, each followed by fdatasync() or fsync() and then
acknowledged to the host, and a hard reset of the guest: after the
journal replay, every write acknowledged in the last 4.7 s read back as
zeroes (47 or 48 of 85 per file; with commit=1, those of the last
0.9 s).  xfstests generic/311 fails on "test 6 direct, nolockfs" for the
same reason.  With this change no acknowledged write was lost, and
generic/311 passes.

The analysis, the reproduction and this patch were prepared with the
help of an AI coding assistant (Claude Code).

Fixes: c15471f79506 ("ocfs2: fix sparse file & data ordering issue in direct io")
Cc: stable@vger.kernel.org
Signed-off-by: Nico Schmidt <nico.schmidt@pegaprox.com>
---
 fs/ocfs2/aops.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/ocfs2/aops.c b/fs/ocfs2/aops.c
index 4acdbb708..fb2245349 100644
--- a/fs/ocfs2/aops.c
+++ b/fs/ocfs2/aops.c
@@ -2344,6 +2344,7 @@ static int ocfs2_dio_end_io_write(struct inode *inode,
 			mlog_errno(ret);
 			goto commit;
 		}
+		ocfs2_update_inode_fsync_trans(handle, inode, 1);
 
 		if (++batch == OCFS2_DIO_MARK_EXTENT_BATCH) {
 			ocfs2_commit_trans(osb, handle);
-- 
2.43.0

