Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796458781;
	b=2g33J3P7R4rcUaSBL/QHmt5VsTHw2+H7rW/fuuVd/QjSj0GCLlCqaigzPaiJOiCySN9b
	 u/B+2jeanmKMSV+gOn8gdWKpOUZTTOFH2ULsSgdKoiZWjulNHUI3kPRIu6CrApiTNO6uT
	 VGzR1hz9u4AS6PgEut5j4xByZEtOGBhBlUD9W8ADVkm5ohioCf3w8STnJwmVS9wEx1KDZ
	 UrhL74Yh9txiyuH697wSKy9L/+hItcauo28b+R7YNYMA+l6dZT3xP9MMdvgonViySJ6lM
	 pufSdUvFrlQ7wFvNjz2YjQmimdpfTxHnCac4557NBfl7yOtglaSqLApZGZY06/M5u2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458781;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=o/ZMvEnKaMkLN4P93ddZOT+eZ1/1JppWUcHgqEDOguw=;
	b=MVqw3ctpImf8UkiOo8HMzXVfvvoogpKGO+cqNJzGEqDX9DmC1Y9//JUvhsN3V1iABHz9
	 Cu5DtzuZRwGsGy3Q8iiAtNV/YyN7MnFwC5TVrxjKyQiq8mHEkjDpBAnXPue6Kcw7pnRFj
	 AWnNHrQBQEUSy7aVljUcC6vxr6C8jxVIdaoUt78qPPZ1iuKSx2ZRp00UmDZT5sEqWuZBw
	 9l6sY0npx9LIy6UONMUkA/iDbM3BdgghNCqyNYFe6VYGcXcQNow1sYi/u8QVuW7Ux42Vc
	 9SFi7PpPnnxJMjFoyu2f/xns4fg/tNqLeYB6YBpLAcxPnxqMcse8x7Xkz4VZ6eVnbUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=ODoT2+zs;
	arc=none smtp.remote-ip=115.124.30.133
Received: from out30-133.freemail.mail.aliyun.com (out30-133.freemail.mail.aliyun.com [115.124.30.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 441C8606A6BD
	for <ocfs2-devel@lists.linux.dev>; Sat,  5 Dec 2026 08:19:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 441C8606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=ODoT2+zs
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796458772; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=o/ZMvEnKaMkLN4P93ddZOT+eZ1/1JppWUcHgqEDOguw=;
	b=ODoT2+zsWWuS4N5mvsDmUdRFA1L00vt9tmHI9sC90BQzZ9Qj5IuCH0KXL45lJPM+d2QwvEtmuiJ3UFe0JlI1vpS6hNFpuGt2rCv73ITR/sVR1nvSR9armrO+grXcUvEnC7S70LTvL2n5veYrDps1RcjPQj382HcEMiGkhnfSKC8=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R191e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XGJGPbJ_1796458769;
Received: from localhost(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XGJGPbJ_1796458769 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sat, 05 Dec 2026 16:19:30 +0800
From: Joseph Qi <joseph.qi@linux.alibaba.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Heming Zhao <heming.zhao@suse.com>,
	hch@lst.de
Cc: Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	ocfs2-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Joseph Qi <joseph.qi@linux.alibaba.com>
Subject: [PATCH v17 05/10] ocfs2: record the fsync transaction when CoW makes clusters writable
Date: Sat,  5 Dec 2026 16:19:18 +0800
Message-Id: <20261205081923.4097763-6-joseph.qi@linux.alibaba.com>
X-Mailer: git-send-email 2.39.3
In-Reply-To: <20261205081923.4097763-1-joseph.qi@linux.alibaba.com>
References: <20261205081923.4097763-1-joseph.qi@linux.alibaba.com>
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
 fs/ocfs2/refcounttree.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/ocfs2/refcounttree.c b/fs/ocfs2/refcounttree.c
index 4f13b5a6faa7d..2e2f3becb8da9 100644
--- a/fs/ocfs2/refcounttree.c
+++ b/fs/ocfs2/refcounttree.c
@@ -3360,6 +3360,7 @@ static int ocfs2_make_clusters_writable(struct super_block *sb,
 	}
 
 out_commit:
+	ocfs2_update_inode_fsync_trans(handle, context->inode, 1);
 	ocfs2_commit_trans(osb, handle);
 
 out:
-- 
2.39.3

