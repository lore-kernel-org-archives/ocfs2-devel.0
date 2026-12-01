Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796119664;
	b=LbVpLxYqslN3qhPPgTKz7mSCXcCkJ4HG/Iex3/hUU5fUf44rg3SsfUC00dRD4n3E4tIj
	 txhx6gbYYlY2POXbp4V4qVOO3kF635itL/zgHWjrhI8Tt/irl5RuReqK7dx8cmwP/7nNG
	 GUUcz7ZHFyFotxg4RjA6J96+O9tbmllEcZkkzv2ZQTUYqmyqfDI9ly57QirurmBDynoTo
	 Agdj5Lc9PKefcbw6jvo6pYwlzl9m7WdqF6zRRhJU1GPpsBUjCV9bXpkYBL4Y9qE+6hy6l
	 ifZZ0Cd/XvpPzBA7siGG/8x8gkk07kcuLDRbMfP98nALTQorRM5dHRLhRTXHj0+DN2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796119664;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VZioQ5RJInbvsZWYJqPBZBUG/lt5FL3dsnOrhLy6O7U=;
	b=NSqM51rFJS2ES3ojunNsuLIPrSScgfarggs7lrdUH4vVboplZEJwSlJYOPmO6AN2Dn0z
	 FClz4k4OrkOVXLJuCEhFQT7fD+/8ZjKp0IYLU7Iy3qPUg1yovkrhWPwOa1RX6Xf9/LenV
	 w/L5Dfbs3RTAoZoz57/9GlYd0tlWmN2lPRhDqRs7zfw8LDsjL2ZRNFzPVhRWGfKeY9bHN
	 S7FOQqz1TdaJ1oNmKQRZFSG9+dWpzpobyZeMuqJyHJ7N8WP0j/ElVdIQk7FyAvtTv974O
	 QfCiBEdbh5tR9mQK33Tzte1NVkvNkYMgW3JHJ/BP16ScgukIR3dTVLnkMp0oEKNUTKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=gvXo3dDi;
	arc=none smtp.remote-ip=115.124.30.118
Received: from out30-118.freemail.mail.aliyun.com (out30-118.freemail.mail.aliyun.com [115.124.30.118])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC7D5606A32A
	for <ocfs2-devel@lists.linux.dev>; Tue,  1 Dec 2026 10:07:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC7D5606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=gvXo3dDi
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796119662; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=VZioQ5RJInbvsZWYJqPBZBUG/lt5FL3dsnOrhLy6O7U=;
	b=gvXo3dDi4Y6W2BmO4Ft5mkYzji6poBpCdcW115qvszrcSKQGOQK32icawucenvQziteQ//hTu3AhzFquoYvD1hxo19N+O/Uh+jO+pNjn0JBnr6yvz82oP9GaNn0RWShSNCueP8WDOcP0yEeMY+/5a9pz4hgPXU3421lAYePvV0Q=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R101e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XFzGSoT_1796119660;
Received: from localhost(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XFzGSoT_1796119660 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 01 Dec 2026 18:07:41 +0800
From: Joseph Qi <joseph.qi@linux.alibaba.com>
To: hch@lst.de,
	Heming Zhao <heming.zhao@suse.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	ocfs2-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Joseph Qi <joseph.qi@linux.alibaba.com>
Subject: [RFC PATCH v14 05/10] ocfs2: record the fsync transaction when CoW makes clusters writable
Date: Tue,  1 Dec 2026 18:07:19 +0800
Message-Id: <20261201100724.2909559-6-joseph.qi@linux.alibaba.com>
X-Mailer: git-send-email 2.39.3
In-Reply-To: <20261201100724.2909559-1-joseph.qi@linux.alibaba.com>
References: <20261201100724.2909559-1-joseph.qi@linux.alibaba.com>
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

Record it on the success path, like the other extent tree changes do.

Fixes: 6f70fa519976 ("ocfs2: Add CoW support.")
Co-developed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Signed-off-by: Heming Zhao <heming.zhao@suse.com>
---
 fs/ocfs2/refcounttree.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/ocfs2/refcounttree.c b/fs/ocfs2/refcounttree.c
index 4f13b5a6faa7d..485104aab14e6 100644
--- a/fs/ocfs2/refcounttree.c
+++ b/fs/ocfs2/refcounttree.c
@@ -3360,6 +3360,8 @@ static int ocfs2_make_clusters_writable(struct super_block *sb,
 	}
 
 out_commit:
+	if (!ret)
+		ocfs2_update_inode_fsync_trans(handle, context->inode, 1);
 	ocfs2_commit_trans(osb, handle);
 
 out:
-- 
2.39.3

