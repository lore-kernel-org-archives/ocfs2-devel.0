Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663414;
	b=jhVTC8sqPeukCBiAsb9oNM9fV23WwMkt8fO8Qabarpbt5RcKc4L3PL26uKn6KTEPXipt
	 Ze786/YdA0mOGXYqFPJUKlJLXEJEEIF0i+jZWFYO3ZRqy5aa6XvkJjQ8j6AM7c7+Apybi
	 9YQLIfEgP0VbbkHq3L39MuY/vXSu/e1EwTSe3DE8dDqjopRgTuYUhQzl6XCyxaL/FMPnG
	 Wviah+DCBdJpQznngwYxYJihFAv3sFtJrtvdEFpkTgXmmG+M6sZckO65kVxHKyOuR1qVH
	 eGsciATmE8wiwvU0S9ooRSIzzAewrkpjlCXMSHJn/OR49+UkeJ3KtgfNxdz6qNgpN7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663414;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pLmMl0+dv9erEygsGpWCdsgGIaoQJQ9sxAqItXIjhv4=;
	b=wtbYpucZNwVmKNaW8gNiPvUYsVQ2Rn0PS4G0QSt1/ZMnLzl+Jc+S8fUAkz1OrZ9RYtZd
	 F2dfi9EtNSxYymcVb0RQgofCZb0b+nWGxs0rxnr5kaxYttEbtAeGfRo9oOoMX1oafoknu
	 2nNn1R9AriVxQ14wtVF6p32KU5pd30mZHkqpT+BpnKOL7fa251piJzY71mT7wQRAXGZWw
	 rGdtKcuiRivm9lNbptT19NPw6GhMl581v2oP9ZcKyVGQ6pEFpqOicWqppC4BGpMh4ab1L
	 mqJXfROOtDBGY6/ylOVahQYwsTfNDn0FzB9TkPiykP886esgzAVPSTnduMyhT5QeSuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UtMBSXtz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A83E2606A683;
	Wed, 30 Dec 2026 20:43:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UtMBSXtz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 899551F000DB;
	Wed, 30 Dec 2026 20:43:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798663414;
	bh=pLmMl0+dv9erEygsGpWCdsgGIaoQJQ9sxAqItXIjhv4=;
	h=From:To:Cc:Subject:Date;
	b=UtMBSXtzI1r/jPrLBuGcqA8IhjQrIXuXwuil55dpVOCoKm3Z79bPNp6I6vklz7sD3
	 i+Jgk8uvEe5g138tg5PNCx2HMdvJTKhTte024CaH7FwJiAjc6ElyQtsKSUv0BwGwX0
	 5zL1ox6IwaIwr7liUBv/x8KU8XTA/4UtcDoOV5Me28FQdG3Pd5pIFfJ0DTpPUFAGg+
	 WxMeuWwPPihdHQAmJ61mxK2uUNP+dJD3aQ0NaR0cwN3FTU+kLpQTG2JvWEIz2N53bu
	 8iM2lc2XcOlDP9X7F7MNZf+GpCjQSfflp8LOL1mNeXXe7Kg6to7D5Mi3QVWBhFAXWW
	 uV9SiiA8ApesA==
From: Sasha Levin <sashal@kernel.org>
To: Joseph Qi <joseph.qi@linux.alibaba.com>,
	Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Heming Zhao <heming.zhao@suse.com>,
	ocfs2-devel@lists.linux.dev,
	Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH] ocfs2/dlm: don't BUG() on a lock without an LVB in a migration
Date: Wed, 30 Dec 2026 15:43:32 -0500
Message-ID: <20261230204332.4149380-1-sashal@kernel.org>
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

A node that leaves an o2dlm domain, as ocfs2 does on unmount, can hit
the BUG() in dlm_prepare_lvb_for_migration() ("Mismatched lvb"). If it
stays up, the lock resource stays in the migrating state, and tasks on
other nodes can hang waiting for their locks on it.

A node that becomes master through recovery or migration rebuilds the
locks of the other nodes in dlm_process_recovery_data(). It saves the LVB
that came with them in the lock resource but, unless the holder was
writing it, not in the rebuilt locks. A PR lock that it grants later gets
the LVB from the lock resource. If a rebuilt PR lock then waits for EX on
the converting list and the master leaves, the migration looks at the
granted lock with the LVB first, and then at the rebuilt one without.
Removing a dlmfs directory in that state gives

 kernel BUG at fs/ocfs2/dlm/dlmrecovery.c:1200!
 RIP: 0010:dlm_send_one_lockres+0x114e/0x1160
 Call Trace:
  dlm_empty_lockres+0x17f1/0x2500
  dlm_unregister_domain+0x40a/0x11d0
  o2cb_cluster_disconnect+0xa8/0xe0
  ocfs2_cluster_disconnect+0x75/0x170
  dlmfs_evict_inode+0x15f/0x270
  evict+0x487/0x8b0
  vfs_rmdir+0x380/0x5a0

Ignore a lock without an LVB instead. That is already what happens if it
comes before the locks with one.

Don't copy the LVB to the rebuilt locks, as that changes migrations that
work today: while the nodes are updated one by one, a node without this
change would then get the LVB, and could hit the BUG() when it leaves.

Found while analysing a report from slockdep, a static lock-order checker.

Fixes: 6714d8e86bf4 ("[PATCH] OCFS2: The Second Oracle Cluster Filesystem")
Cc: stable@vger.kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/ocfs2/dlm/dlmrecovery.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/ocfs2/dlm/dlmrecovery.c b/fs/ocfs2/dlm/dlmrecovery.c
index dd4fccbccaba2..05806f882f536 100644
--- a/fs/ocfs2/dlm/dlmrecovery.c
+++ b/fs/ocfs2/dlm/dlmrecovery.c
@@ -1190,6 +1190,10 @@ static void dlm_prepare_lvb_for_migration(struct dlm_lock *lock,
 	if (!memcmp(mres->lvb, lock->lksb->lvb, DLM_LVB_LEN))
 		return;
 
+	/* A lock that was rebuilt on a new master can be without an lvb */
+	if (dlm_lvb_is_empty(lock->lksb->lvb))
+		return;
+
 	mlog(ML_ERROR, "Mismatched lvb in lock cookie=%u:%llu, name=%.*s, "
 	     "node=%u\n",
 	     dlm_get_lock_cookie_node(be64_to_cpu(lock->ml.cookie)),

base-commit: f34ff739a99585897f622e3bb41623bf378e400a
-- 
2.53.0

