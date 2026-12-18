Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593122;
	b=apEI5wl3Pv5j2WEtm0WjNOjsVl39hV+RavF0zlrQavGNPaNlXlTh8JQYmc4StAIn4Dnn
	 eTNAi/VvlLcdpAvmoy84NNuyCkRfOEtLTLVxmd4xt/xEr0AjwFvsZ9OwxRz1fgNcPPNip
	 C+0kPpAGgS7yK7CVfthpNHtwNdxz2MP8xmu/6pH5JJmaXI5ps0kojNfHPyENhdyWDmiAz
	 wPCysobNlvCOkFGTnk8yyrPRIDG0ndev0OF2ZxYPNu4F/TybcvE8wDDWjsUJyCS4IYZxp
	 pM0X6n1cWuY2ytIq6VmzE6HIThJ279LW9oBDWDjmLe5h2QwhDm3YkEAGq6GPXGm9WeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593122;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nN+oxLRbfjuBF/09cobutCZ0+jZQ3z/vQfZdWXc5a94=;
	b=Tys2qhTYLXLDMeVAS2J5cAumvgZ4rmGaqSZLdeQgnNv5PKJruwf+/6oHBTfItVheQ8MD
	 WO0HCklLdT0L0L6x3sCfIoHeEPk3YIeLWDx3ywJzbGWE3lJz3mDFofhfBsqxqNrKF6pv7
	 oSKQ7mVwfykbtWVWV5zTFOcT3FJI700V7aTWm/lZ6dyqAx0vW/0aGF3DKI89F5E4j+3X0
	 p/mrR9Ra4t2550KownqbmPhH0ih4p5658X49YtIcTEpW7foH4DZoVuqZWHj9i77xOdg1B
	 O6Qt/l5DzeAOJv/2GY25AooLjDqWNzTUav4LHECX1W/qXZb2h6PJvqfx26UnNN8eDlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pegaprox.com;
	spf=pass smtp.mailfrom=pegaprox.com;
	dkim=pass header.d=pegaprox.com header.i=@pegaprox.com header.a=rsa-sha256 header.s=protonmail header.b=nIyK4rC4;
	arc=none smtp.remote-ip=109.224.244.106
Received: from mail-244106.protonmail.ch (mail-244106.protonmail.ch [109.224.244.106])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F8D0606A32D
	for <ocfs2-devel@lists.linux.dev>; Fri, 18 Dec 2026 11:25:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F8D0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pegaprox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pegaprox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pegaprox.com header.i=@pegaprox.com header.a=rsa-sha256 header.s=protonmail header.b=nIyK4rC4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pegaprox.com;
	s=protonmail; t=1797593119; x=1797852319;
	bh=nN+oxLRbfjuBF/09cobutCZ0+jZQ3z/vQfZdWXc5a94=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=nIyK4rC4+3XbM2GYI9UVFYgaG6kT/qEsbzzjgODi/0QScQ8yESd0JZeS19Q8hl1+R
	 NpsVGulv0/xKc2bSIQsF5efYes5f1/U2A/NuyXXJwOpZgR2xXarGvzr4vy5NHJojW1
	 BV3UCqmhZJaIA4uf+RrAfNFXhx8vN5jQ3ZcYjpHGVaDp+EpKse1BjH4sDDqv20GB4E
	 fAVnKBHtOCJhqkZOkODmCKa+oCg6feKOnl6389z9CcKJkoOPAUrqa29CX19o1zd6aQ
	 OpYiVyzh2g+TNbPycl+K8erwRTc9e4EKzQubBLFUjvAuIMnirnAMje+/jbdOd9l82Q
	 Mn5xb4OOn1+gQ==
X-Pm-Submission-Id: 4jrQLP6st3z1DDrf
From: Nico Schmidt <nico.schmidt@pegaprox.com>
To: mark@fasheh.com,
	jlbec@evilplan.org,
	joseph.qi@linux.alibaba.com
Cc: heming.zhao@suse.com,
	ocfs2-devel@lists.linux.dev
Subject: [PATCH 2/2] ocfs2: sync O_DSYNC and O_SYNC direct writes
Date: Fri, 18 Dec 2026 12:23:45 +0100
Message-ID: <20261218112310.901334-2-nico.schmidt@pegaprox.com>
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

ocfs2_file_write_iter() writes through __generic_file_write_iter(),
which leaves O_DSYNC and O_SYNC to its caller, and handles them itself
only for buffered writes ("(file->f_flags & O_DSYNC) && !direct_io").
The direct I/O code calls generic_write_sync() only when an async
request completes.  So a direct write that completes in the submitter,
which is every write(2) and pwrite(2) and some io_submit() requests,
returns without any sync: the journal transaction that allocated or
converted its clusters, or that extended i_size, is not committed, and
the device cache is not flushed.  If the node crashes before the next
journal commit, data the caller was told is stable reads back as
zeroes, and a write that extended the file loses its new size as well.
The same applies to RWF_DSYNC and RWF_SYNC on such writes.

Leaving direct writes out was harmless as long as they did not change
metadata.  Since commit 49255dce65db ("ocfs2: allocate blocks in
ocfs2_direct_IO_get_blocks") they allocate clusters, and since commit
c15471f79506 ("ocfs2: fix sparse file & data ordering issue in direct io")
extending direct writes no longer force a journal commit at completion.

Call generic_write_sync() for a direct write that completed in the
submitter, as generic_file_write_iter() does, so it goes through
ocfs2_sync_file() like fdatasync() and an async O_DSYNC direct write.

Reproduced on v7.4-rc5 in a QEMU guest with 64 KiB O_DIRECT|O_DSYNC
writes into a sparse file, a fallocated file and a file that each write
extended, each acknowledged to the host once pwrite() returned, and a
hard reset of the guest: after the journal replay the writes of the last
few seconds were gone from all three (5 to 7 per file, also with the
previous patch applied).  With this change none was lost.

The analysis, the reproduction and this patch were prepared with the
help of an AI coding assistant (Claude Code).

Fixes: 49255dce65db ("ocfs2: allocate blocks in ocfs2_direct_IO_get_blocks")
Cc: stable@vger.kernel.org
Signed-off-by: Nico Schmidt <nico.schmidt@pegaprox.com>
---
 fs/ocfs2/file.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/fs/ocfs2/file.c b/fs/ocfs2/file.c
index 82c88fa8e..d7579ba38 100644
--- a/fs/ocfs2/file.c
+++ b/fs/ocfs2/file.c
@@ -2547,6 +2547,13 @@ static ssize_t ocfs2_file_write_iter(struct kiocb *iocb,
 			ret = filemap_fdatawait_range(file->f_mapping,
 						      iocb->ki_pos - written,
 						      iocb->ki_pos - 1);
+	} else if (direct_io) {
+		/*
+		 * Neither __generic_file_write_iter() nor the direct I/O code
+		 * syncs a direct write that completed here; only the
+		 * completion of an async one does.
+		 */
+		written = generic_write_sync(iocb, written);
 	}
 
 out:
-- 
2.43.0

