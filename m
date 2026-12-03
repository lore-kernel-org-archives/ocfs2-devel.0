Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796301649;
	b=wcNYhZOuvPBUE0v+XFIuKh1DtGVBHjzPAZgX/iKho2B48L5E9A+zg703hPmvgHHn+QS1
	 vgCAj751Hcm06FikFd0jhuLTuZch+avYz9VnY4txZghpmWK3NQTJIWnp3lqxle3FU9zMA
	 t9KBhCVma52WOFkcEjKS9VvmsXyR8jadXTYi8H7yiFRUQMnP/6DtQQr9gpJgJoAMsje0A
	 KGDI4yHoASStmiU1BXYLECtB2FTfpYrSwScfFOm7g/nHQLagaCod8Au1vso9zUdn2NlWH
	 RlZdqhE3iTbUmozLKVm1TVmD/3asiHcvTqjG6a7VfXVwGFOWeney7Peipm38mOQgs9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796301649;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=phjPvTXVSb/l7ClZgXgh7XtD01bffbAhZ9O2GghLXmM=;
	b=GGPbH07d0Tu4RxIj5RrM/zA1hXzSYEqFuldwgtUTGzsTajLLc6NsjtO6vm3XWpv7wdye
	 /MZyNtcnGiZP+4OepdnrVukYCQnqYHfKrxOYMGD76XfcevzBaqF5OriLKIzpDJv7pHkMr
	 dtsYiKwkZPxJrUygVjqR4Uj1mUBiB7JCwbECEtPXUxjNLQznLzbtZQqVVmaXBYVw+2B/q
	 i0XuWvHCLpBG5ZEesBl36r6gTyfeCQ2EqQG/JEND58Nz/WTKKIMRfzX8xscD9GNKRYUUZ
	 r2tdhRnWqsSRTWIsz92Mv954xseSaX27etRCt+oojYA+HEAHauGsnAr5O8kMbXKoAtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=rUCxiW6z;
	arc=none smtp.remote-ip=115.124.30.113
Received: from out30-113.freemail.mail.aliyun.com (out30-113.freemail.mail.aliyun.com [115.124.30.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9487606A336
	for <ocfs2-devel@lists.linux.dev>; Thu,  3 Dec 2026 12:40:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9487606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=rUCxiW6z
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796301645; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=phjPvTXVSb/l7ClZgXgh7XtD01bffbAhZ9O2GghLXmM=;
	b=rUCxiW6zObwwMVcQywsiCR/3/QLXQWsoDzs4aKvsVEMOB6FGR/4CmyxcoeJwkywNmZLhUOaEssn0e2+/0uVCeYxRtvH/eJXsud6Q+dFVQ83LWu/vJvh3751Arx4pTARy91G4yVW5UdbFGzhStFKM4LbNy6+qgIY2ool/FfeWokA=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R171e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XGEFrDc_1796301643;
Received: from localhost(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XGEFrDc_1796301643 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 03 Dec 2026 20:40:44 +0800
From: Joseph Qi <joseph.qi@linux.alibaba.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Heming Zhao <heming.zhao@suse.com>,
	hch@lst.de
Cc: Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	ocfs2-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Joseph Qi <joseph.qi@linux.alibaba.com>
Subject: [PATCH v16 05/10] ocfs2: record the fsync transaction when CoW makes clusters writable
Date: Thu,  3 Dec 2026 20:40:32 +0800
Message-Id: <20261203124037.4112319-6-joseph.qi@linux.alibaba.com>
X-Mailer: git-send-email 2.39.3
In-Reply-To: <20261203124037.4112319-1-joseph.qi@linux.alibaba.com>
References: <20261203124037.4112319-1-joseph.qi@linux.alibaba.com>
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

