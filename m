Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798686085;
	b=XnqA3IUB0GzM7saUJ2hKYPcfD/C5KI+mtsmvwTxbwNvUwOhMBeAwndBILxi58WMZ3r83
	 +l+KqVGklZcMhbzHk2Q/02uYA9BNMjuna2t+0xmX7MvsFgaUhBY3zI6x1xnSXQxILBulQ
	 6ne3ELO2AhT4uMcaSyaAzz46asBBj0HpCtHOWhFmBaDDcVExTasLYFCQBO8cH3+iiH2Qg
	 JYa4eqQBEiSP5TNwPKN0RTN/5OQ3BsCXGuyZEbriGSXTLMtgYZWgTA6V6sLMY2AbYwqPY
	 eTIWpbAhn4OIBqtetpKsAoxyB7vcF7Ih2TBY5kAUoGxh6flUdnWhCYRZ92UMq9bMQTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798686085;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/yzhqs1wkNbr/ufrHnlwjXUpn7wxOfRo4TiDyThyAJA=;
	b=BF+QFxhL1L/qgO8xsEc1sCB/DevwSN9K8Cl2jNAlxFsfXO7Fm5cRMPXV7fkjpFQWGB4F
	 qf6o6qd/wHZdbwmXV9IEcXRjRjMX2bPvoDAaaFquVB4jLE08LOImv8poiNoAtHX4EOtnO
	 D41bnhYWpf0+8jj4SZ8mjNjCeptW6oyvOYhTPFzsTz+/9wRMqJyUeVmUCGjPk1SKjy8FK
	 NgvzYEFOlGWm8kMGbGvErotIcosRUNDNUyKheWWyGUkz9bWcc84nli1RvUXV1RA+Jr1MT
	 0IwotgpJOD70nGuMO9on+nUeTSyu6/MeyX9ApRzeuyQk+auP1SDk3gO963MsOha1jcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=NypbGDGU;
	arc=none smtp.remote-ip=115.124.30.100
Received: from out30-100.freemail.mail.aliyun.com (out30-100.freemail.mail.aliyun.com [115.124.30.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9363D606A683
	for <ocfs2-devel@lists.linux.dev>; Thu, 31 Dec 2026 03:01:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9363D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=NypbGDGU
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798686082; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=/yzhqs1wkNbr/ufrHnlwjXUpn7wxOfRo4TiDyThyAJA=;
	b=NypbGDGU/qxUaSHaFJacaiZOW8Z4dQvEOEgESTaNvzg7PCJssvvucbp9w55TpXFFmxVBzSrjnjN3002wEwimzTqUnPYF9IyouM3DnbgnM/nnuqRInOmcQV72DKEb3QKGQ5N1szG+Un+cvQuXYFV1Taa15yvmqCXjjqLMhzShZ5Y=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R151e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037038246;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=9;SR=0;TI=SMTPD_---0XJ6k5u6_1798686081;
Received: from localhost(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XJ6k5u6_1798686081 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 31 Dec 2026 11:01:21 +0800
From: Joseph Qi <joseph.qi@linux.alibaba.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Heming Zhao <heming.zhao@suse.com>
Cc: Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	ocfs2-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Joseph Qi <joseph.qi@linux.alibaba.com>,
	Yifan Deng <cucdylandeng@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ocfs2: don't retry an indexed xattr set after value growth failed
Date: Thu, 31 Dec 2026 11:01:16 +0800
Message-Id: <20261231030116.1879066-1-joseph.qi@linux.alibaba.com>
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

ocfs2_xa_prepare_entry() sets ctxt->set_abort when it cannot grow an
external xattr value, so that the caller does not try the set again with
an allocation context that has already been partly consumed.
ocfs2_xattr_block_set() and __ocfs2_xattr_set_handle() honour the flag,
but the two indexed helpers only test for -ENOSPC and retry anyway.

The first attempt can legitimately claim some clusters and then fail.
ocfs2_reserve_suballoc_bits() validates the reservation against the
allocator's i_total - i_used, while each candidate bit is also filtered
through ocfs2_test_bg_bit_allocatable(), which rejects bits still present
in jbd2's b_committed_data.  With min_bits of 1 a short claim is allowed,
so on a nearly full filesystem the value growth claims part of what it
asked for and then returns -ENOSPC.  ac_bits_given is never rolled back,
and ocfs2_xa_cleanup_value_truncate() deliberately leaves the claimed
clusters alone.

ocfs2_xattr_set_entry_bucket() then defragments the bucket and calls
ocfs2_xa_set() again, and ocfs2_xattr_set_entry_index_block() adds a
bucket and calls the bucket helper again.  Because
ocfs2_add_clusters_in_btree() passes the requested length straight to
__ocfs2_claim_clusters() without clamping it to the reservation
remainder, the retry asks for the full length again and trips

  kernel BUG at fs/ocfs2/suballoc.c:2084!
  BUG_ON(bits_wanted > (ac->ac_bits_wanted - ac->ac_bits_given))
  ocfs2_claim_suballoc_bits
  __ocfs2_claim_clusters
  ocfs2_add_clusters_in_btree
  ocfs2_xattr_value_truncate
  ocfs2_xa_value_truncate
  ocfs2_xa_set
  ocfs2_xattr_set_entry_bucket
  ocfs2_xattr_set_entry_index_block
  ocfs2_xattr_block_set
  __ocfs2_xattr_set_handle
  ocfs2_xattr_set

With a 16 KiB value on a 4096 byte block and cluster size the reservation
is six clusters; three get claimed, and the retry asks for four against a
remainder of three.

Honour set_abort in both gates.  Both are needed: with only the bucket
gate fixed, the index helper still adds a bucket, which spends another
cluster, and its retry re-enters the bucket helper whose first
ocfs2_xa_set() asks for the full length again.  With only the index gate
fixed, the panic above still happens inside the first bucket call, before
that gate is reached.

Bailing out early is safe.  ocfs2_xa_cleanup_value_truncate() has already
restored the value, no new bucket or cluster has been allocated, and
-ENOSPC propagates to ocfs2_xattr_set(), which commits the transaction and
frees both allocation contexts.

Reported-by: Yifan Deng <cucdylandeng@gmail.com>
Closes: https://lore.kernel.org/ocfs2-devel/20261230155512.2852332-1-cucdylandeng@gmail.com/
Fixes: 5f5261acb059 ("ocfs2: Don't retry xattr set in case value extension fails.")
Cc: <stable@vger.kernel.org>
Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
---
 fs/ocfs2/xattr.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/ocfs2/xattr.c b/fs/ocfs2/xattr.c
index 571830c64b07..24bdf9a021d1 100644
--- a/fs/ocfs2/xattr.c
+++ b/fs/ocfs2/xattr.c
@@ -6302,7 +6302,7 @@ static int ocfs2_xattr_set_entry_bucket(struct inode *inode,
 		xs->here = loc.xl_entry;
 		goto out;
 	}
-	if (ret != -ENOSPC) {
+	if ((ret != -ENOSPC) || ctxt->set_abort) {
 		mlog_errno(ret);
 		goto out;
 	}
@@ -6380,7 +6380,7 @@ static int ocfs2_xattr_set_entry_index_block(struct inode *inode,
 	ret = ocfs2_xattr_set_entry_bucket(inode, xi, xs, ctxt);
 	if (!ret)
 		goto out;
-	if (ret != -ENOSPC) {
+	if ((ret != -ENOSPC) || ctxt->set_abort) {
 		mlog_errno(ret);
 		goto out;
 	}
-- 
2.39.3

