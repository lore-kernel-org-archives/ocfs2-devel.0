Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797724254;
	b=C/aQCKby9QDsuYhSVnMDbZ6w3FdERVJLWed9pQs5RcVx1iJUyrJVe+UafBmP7c6UzEPD
	 H1tD2uygI6drWVpiZwc8K/OX96qpZrtA/nCH6C10uCCg/l5rxElQbZu61rXE8NSpemirY
	 gTkzoiNfyDwJLKqzn7kVGYLQeNAakzg1IC1DJbJw3TR65Lhyybm8yGWvjHNsqgsJOjnGL
	 OPlkx5J1/4WMiYooNDumsSm86pDNl9xXT+NOiMEfg3kR7YGr0f43tO0wCf2UgJaIUhqUC
	 cdohIyPGx39w40j+x1QSE93pOATzqbmN6NeTubudaXNBLba2ULT8LGun4zxcZiuf5tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797724254;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=94Po6uJjUX6AbNCKo6FZK7VcKb1OwqWipyAjw40j9tI=;
	b=5cV407l0rjOT6TXRvqHxYRA1+/uCD7nzIBzDDKAJv4e3nD8fqT7XGy2/I+qy0IbV2cnT
	 T2n10apPaZPHj1oYDWePK31NUHG8lh+Uyl0Iq/kzYW7TpUO691zauBT5Z7PCQZQAN5H9J
	 q3PATva52VXjESUAvRjPfyyI8rj1LWHARqfap3Qi5UVwH87MNN/DfFO0hu21RHr0gc35T
	 s5YA883f9sI0N1zm+IMoLE6WaMDP5qpVnVof/40PBNf/93fr3uDqhoRBOojApRZkwpTXf
	 +Yh0O/lLsOdTOFb8LdfH8/9a47W1m32JfT47/SpJymweg1sof1d9H5bxRBvvDcGxLvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LV1REP9y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 176A9606A32F
	for <ocfs2-devel@lists.linux.dev>; Sat, 19 Dec 2026 23:50:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LV1REP9y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCF0E1F000D9;
	Sat, 19 Dec 2026 23:50:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797724253;
	bh=94Po6uJjUX6AbNCKo6FZK7VcKb1OwqWipyAjw40j9tI=;
	h=From:To:Cc:Subject:Date;
	b=LV1REP9ybWWpnO1jcpFeZAZXoc3PdpYqtA/P5y/sPdymWPV/uyXlR7yIBmfmUxsR6
	 ljB9f2TEVqC4R/6oy40/SK//C5jzvS8Uo6IGOOaKQhuWe5fT2HbQdduUXHxvHhATZt
	 +0GDAp6r28Bar8cKG/ME6kFG9of6Yn4ptvE97xfp+5vgqsfvBF9hRuVcEi+oh6PKg+
	 YCd8UBvPFA2A4Es293QM/dVcogVLb58xl/JzBiICWeS8Svcd8Rhrx0LvDCcqw+XKQP
	 qrHca5GfiH0hXbdcqjOlfBDSPiVPZ9MFzfYScqYxlZsg9MHXQj4Gg5O4ZQP4CzskVk
	 M+rj2ifYAyR/Q==
From: Sasha Levin <sashal@kernel.org>
To: Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	Joseph Qi <joseph.qi@linux.alibaba.com>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Heming Zhao <heming.zhao@suse.com>,
	"Darrick J. Wong" <djwong@kernel.org>,
	ocfs2-devel@lists.linux.dev
Subject: [PATCH 1/2] ocfs2: don't unlock the RW lock twice when remapping within one file
Date: Sat, 19 Dec 2026 18:50:50 -0500
Message-ID: <20261219235051.3716192-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

When a remap within one file fails to take the inode cluster lock,
ocfs2_reflink_inodes_lock() releases the inode's RW cluster lock at
out_rw2 and again at out_i2, although it took that lock only once. On a
cluster mount the second release can hit BUG_ON(!lockres->l_ex_holders)
in ocfs2_dec_holders(), for example when a signal interrupts a
FICLONERANGE within one file on a mount with the "intr" option:

  kernel BUG at fs/ocfs2/dlmglue.c:857!
  RIP: 0010:ocfs2_cluster_unlock+0x352/0x360
  Call Trace:
   ocfs2_rw_unlock+0xff/0x140
   ocfs2_reflink_inodes_lock+0x42f/0x770
   ocfs2_remap_file_range+0x16a/0x450
   vfs_clone_file_range+0x2fc/0x540

Release the second RW lock only when two inodes were locked.

Found while reading the code around a lockdep report from slockdep.

Fixes: 29ac8e856cb3 ("ocfs2: implement the VFS clone_range, copy_range, and dedupe_range features")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/ocfs2/refcounttree.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/ocfs2/refcounttree.c b/fs/ocfs2/refcounttree.c
index 44a191f7e3523..8929b48335e91 100644
--- a/fs/ocfs2/refcounttree.c
+++ b/fs/ocfs2/refcounttree.c
@@ -4942,7 +4942,8 @@ int ocfs2_reflink_inodes_lock(struct inode *s_inode,
 	ocfs2_inode_unlock(inode1, 1);
 	brelse(bh1);
 out_rw2:
-	ocfs2_rw_unlock(inode2, 1);
+	if (!same_inode)
+		ocfs2_rw_unlock(inode2, 1);
 out_i2:
 	ocfs2_rw_unlock(inode1, 1);
 out_i1:
-- 
2.53.0

