Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222118;
	b=M+a3PcnXW6gejQdSf557mP1+Xa/nnzi/Z6upESg38GVYAm1v7BIUfWTT1tGMWcKGQrmu
	 r7LtQMMLePbjqW0X6pO2D6tPTbdr73U0lAVYGFB+3hLcAigdPNfTvQR0L3AvZZlY4nU58
	 yBmRyf4AuR8PDdX/aTcEAGdgoc98HlnZBSFuDtfQSflQPcUe0ijIkpLE7+ER2pOaj5nfa
	 uUSrQsaS1PiqA2EjBy87bu7Dz3NyCXEIdtR9Y3+ddEu8D5ycSEq57bOyX9/4VEkVHgOJ1
	 aZI8dVK0IUhOxFDUHc953LFIs/thstZHMUW0DugY573xUA8ENlQha0n8xqyAv0b9yCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222118;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=phjPvTXVSb/l7ClZgXgh7XtD01bffbAhZ9O2GghLXmM=;
	b=F8A4f78JURTozsxiNvjefkQIQm9njpv18Zv+6hc8NYcTOppcPNPQBbNwefxvkhtUvrf9
	 qoR0x4ZwB2CP57P7nD2yk16Yr5pillsJS8+3jFx4WkVfWzCpScYJdrpLCkGdVAavD03mh
	 hkBdXYpe7lNoA235xjWCVUlt5GfZhdx+nSF9ESGq+8y5/kJ3Ond5TnVeCzeALLDUYV2jT
	 JmOcZPImkP6iHVkq6zjtQP+KueJOM6wPYGsNJADfqCuK5FPJgsjV4jIMJ0KE0k7XxkEwC
	 1K8kuMDtG2opwhCgxQ66KAPtnFazzqFZw6QE5KPpXsZ3IdVJU5AZAoYv2ER0uKf1wQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=gIgcXsA+;
	arc=none smtp.remote-ip=115.124.30.111
Received: from out30-111.freemail.mail.aliyun.com (out30-111.freemail.mail.aliyun.com [115.124.30.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98A1E606A32E
	for <ocfs2-devel@lists.linux.dev>; Wed,  2 Dec 2026 14:35:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98A1E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=gIgcXsA+
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796222115; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=phjPvTXVSb/l7ClZgXgh7XtD01bffbAhZ9O2GghLXmM=;
	b=gIgcXsA+BW+U+LWh3AeFq9crLYxrwLlYLRQLAktZUCxDNOjqnAEWnQgtZ4XBQLUWoTOjba781FaB1xKYBKsSC2HzcJ6zyNl0WnkIJeHZaKqA7ktEOER/aWq2gC/lWD8YomEC0ygwboldfgGZx+s0oHU4B2bjPpCQRqjys/hmm7M=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R101e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XGB8jwJ_1796222113;
Received: from localhost(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XGB8jwJ_1796222113 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 02 Dec 2026 22:35:14 +0800
From: Joseph Qi <joseph.qi@linux.alibaba.com>
To: hch@lst.de,
	Heming Zhao <heming.zhao@suse.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	ocfs2-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Joseph Qi <joseph.qi@linux.alibaba.com>
Subject: [RFC PATCH v15 05/10] ocfs2: record the fsync transaction when CoW makes clusters writable
Date: Wed,  2 Dec 2026 22:35:02 +0800
Message-Id: <20261202143507.1754776-6-joseph.qi@linux.alibaba.com>
X-Mailer: git-send-email 2.39.3
In-Reply-To: <20261202143507.1754776-1-joseph.qi@linux.alibaba.com>
References: <20261202143507.1754776-1-joseph.qi@linux.alibaba.com>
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

