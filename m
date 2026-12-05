Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796481612;
	b=DbZ9GCEZDw465JXjuPcGP9ftqB/Y9q7rOz5YVJOxb5ZattLsBDJfwRtaQE2oq4tu0p4H
	 OWO9/VSWzw5eRHuGsh1R0ydPIb2GHNG9r/RU3UpuZHi7GTAbupKKJpqZ5D5Z8hFDRWbcd
	 fC7eb1l2Q0V0FGCxaoOzj0alPLdrFZMI8euCONdFU5syrbhH8eM4hEnECwka8zW2kgLuF
	 djfMQb9c441P5wHEkay/sbNMYIR06KCJXzj1W3zHTCJcUTF140gbok/M/R8ujeJnhWOOA
	 +zxfHaImfgETbO1xje2mwTSQFs3jtYSb0bQsXjoFm7Rb7qO9csfd45+U/U+yQlDAfXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796481612;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9zF/pXhbt2A44DEaY53DhVzf24a2jow1vFFVvIU7EfY=;
	b=UQnKqsXwY/2nuFJNqTYwuphURQsVCFiI9aA9VzQz8HQYluyN78DGqjqtJZeIKWxifoTu
	 yCKkTmuiPJ713oukQw0k63ww6/y6qFa+fcHxsue3Lf8EkjCPrEnSNv+By6czthZdvoJD7
	 JI8bngUjHBzsF6/VrooTmcdNPqm9/0vXTG6F3oaxwXuaYaL8FvNudOUtXX5eLSqOHZAyC
	 pNOF0peiHYLcofko2+mGMO+Zrl4Krx46wK94L5pjtZGLY0OjRQu8PExODQiOiiIoTYfMO
	 DEwbR3SZQlTHQazUjLmnbjzD/Wzx1Hk6fZGiF/kvmOZc9ienNZPZPjArUmNWO+K3HmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=qRHLMJLE;
	arc=none smtp.remote-ip=115.124.30.118
Received: from out30-118.freemail.mail.aliyun.com (out30-118.freemail.mail.aliyun.com [115.124.30.118])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FFD7606A6B1
	for <ocfs2-devel@lists.linux.dev>; Sat,  5 Dec 2026 14:40:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FFD7606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=qRHLMJLE
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796481607; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=9zF/pXhbt2A44DEaY53DhVzf24a2jow1vFFVvIU7EfY=;
	b=qRHLMJLE6PHh2iZb9YixAqhMDDYW0AlmjjcZqqSSGWNRaazAJY+RL7+insB9D82Ugv8w/yaZM0nqcs+a9YuToMFNz2c+5sLjIIl66tjKaFlLdvkDfQB72483ZkKQORZzfs4KSkiqkn/vb2Ds89fC8gnzPo1LrMdiCvC+5mMst/c=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R431e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XGJjjS2_1796481605;
Received: from localhost(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XGJjjS2_1796481605 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sat, 05 Dec 2026 22:40:06 +0800
From: Joseph Qi <joseph.qi@linux.alibaba.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Heming Zhao <heming.zhao@suse.com>,
	hch@lst.de
Cc: Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	ocfs2-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Joseph Qi <joseph.qi@linux.alibaba.com>
Subject: [PATCH v18 05/10] ocfs2: record the fsync transaction when CoW makes clusters writable
Date: Sat,  5 Dec 2026 22:39:54 +0800
Message-Id: <20261205143959.704982-6-joseph.qi@linux.alibaba.com>
X-Mailer: git-send-email 2.39.3
In-Reply-To: <20261205143959.704982-1-joseph.qi@linux.alibaba.com>
References: <20261205143959.704982-1-joseph.qi@linux.alibaba.com>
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

From: Heming Zhao <heming.zhao@suse.com>

ocfs2_make_clusters_writable() changes the extent tree to break a
refcount sharing, but it does not record the transaction in the inode's
datasync tid.  A subsequent O_DSYNC or fsync that relies on
i_datasync_tid can therefore consider the CoW already committed and skip
waiting for it.

Record it before committing, at out_commit, so the error exits after the
transaction started record it too: earlier loop iterations may already
have dirtied extent tree buffers that ocfs2_commit_trans() will write.

Fixes: 2931cdcb4919 ("ocfs2: improve fsync efficiency and fix deadlock between aio_write and sync_file")
Co-developed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Heming Zhao <heming.zhao@suse.com>
---
 fs/ocfs2/refcounttree.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/ocfs2/refcounttree.c b/fs/ocfs2/refcounttree.c
index 4f13b5a6faa7d..0181993f56149 100644
--- a/fs/ocfs2/refcounttree.c
+++ b/fs/ocfs2/refcounttree.c
@@ -3360,6 +3360,8 @@ static int ocfs2_make_clusters_writable(struct super_block *sb,
 	}
 
 out_commit:
+	ocfs2_update_inode_fsync_trans(handle, context->inode,
+				       context->get_clusters == ocfs2_di_get_clusters);
 	ocfs2_commit_trans(osb, handle);
 
 out:
-- 
2.39.3

