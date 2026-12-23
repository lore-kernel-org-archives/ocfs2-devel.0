Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027008;
	b=n2MZ833Ilrph2wV+UWIflO8ARi36SjThNzi8b7AJlJ8Si89BBqztWGOj51CWqSSGlqoJ
	 uZlrqUhijgqrdN5JFyU0uP/j9I0z804/tmWUF4aDvs5O1TBKXb4+ApURwR5WcLQMk6xpC
	 KToVXv00rSUD3lOyuhH43bbhcW2n5Ftfewiqrh9NPH8/rWXfQ7ZcEbjLjLMm0nPwiqmkC
	 ZZ+wU5gfXI7uDeHE/0cQXE2etd9qF1jDRKAzPDDpjRL1ql8pBE/PZfeXD51g6et32ipIY
	 h0dtJlK8NpDdN5cQPiLZI7O5X8P3rcbqAG7jps7Qg1lGNWLJMPUv18wOerQOMzqMDJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027008;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=COamOnMLujyhAlYby3f+RnEy4Oa0mE19cPr6DIDS7kI=;
	b=iDteY+KldDuOfUCBbmDCBPhyfkNel/r0l05yoTAWX6UAsbzQurfIbAmd0s1JFl7GtAYP
	 se96HMHAz5LYrkkfNwA+BVszHkZLj2lUCk/MjIv3+6VBVV3h2c8NqLJ5BQ1O3quLfT7BD
	 gfT8i/Jdruz0RdVkyKhKyP84ednoxfQIKdGV3vnehon3nNEgqet15wlQA2faWaT5mCNNH
	 2AQ5qaX+jKzkWFv9y4cM1cqlfCOnSxHy6F15pjnuY3VzbepAirIpmv1G83VJ5dcbtQuIo
	 G8Oco0puatWCqiFtxY1CSguD12IZs5N0JXqkUo5OqgET8iV1ZfAPWbG8pZ+hTb7xk9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.112
Received: from dggmsgout12.his.huawei.com (dggmsgout12.his.huawei.com [124.71.93.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03505606A336
	for <ocfs2-devel@lists.linux.dev>; Wed, 23 Dec 2026 11:56:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03505606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.170])
	by dggmsgout12.his.huawei.com (SkyGuard) with ESMTP id 4jvVnD5hRxz20Jw
	for <ocfs2-devel@lists.linux.dev>; Wed, 23 Dec 2026 19:55:44 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id DA22140570
	for <ocfs2-devel@lists.linux.dev>; Wed, 23 Dec 2026 19:56:38 +0800 (CST)
Received: from huaweicloud.com (unknown [10.50.87.132])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgDnzpX2titrxW_TCA--.10773S6;
	Wed, 23 Dec 2026 19:56:38 +0800 (CST)
From: Ye Bin <yebin@huaweicloud.com>
To: Jan Kara <jack@suse.cz>,
	Theodore Ts'o <tytso@mit.edu>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>,
	Mark Fasheh <mark@fasheh.com>,
	Joseph Qi <joseph.qi@linux.alibaba.com>,
	Dave Kleikamp <shaggy@kernel.org>,
	Hugh Dickins <hughd@google.com>
Cc: linux-ext4@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net,
	linux-fsdevel@vger.kernel.org,
	ocfs2-devel@lists.linux.dev,
	linux-mm@kvack.org,
	jfs-discussion@lists.sourceforge.net,
	Andreas Dilger <adilger.kernel@dilger.ca>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Joel Becker <jlbec@evilplan.org>,
	Heming Zhao <heming.zhao@suse.com>,
	David Hildenbrand <david@kernel.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Christoph Hellwig <hch@infradead.org>,
	Al Viro <viro@zeniv.linux.org.uk>
Subject: [PATCH v4 02/12] shmem: support read-only dquot lookup
Date: Wed, 23 Dec 2026 19:56:26 +0800
Message-Id: <20261223115636.275396-3-yebin@huaweicloud.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261223115636.275396-1-yebin@huaweicloud.com>
References: <20261223115636.275396-1-yebin@huaweicloud.com>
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
X-CM-TRANSID:cCh0CgDnzpX2titrxW_TCA--.10773S6
X-Coremail-Antispam: 1UD129KBjvJXoWxWr4rAFy7Kr4Dur1xur4xXrb_yoWruFW7pF
	sxCrZ8tF4xXFyUWr4xXw17A34avF4vgwnxtrs3CryrtF17Cw1rKr1fK3yjvr9xJFWfuwnx
	WF48KayDWa13Xr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPFb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI8067AKxVWUXw
	A2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0rcxS
	w2x7M28EF7xvwVC0I7IYx2IY67AKxVW8JVW5JwA2z4x0Y4vE2Ix0cI8IcVCY1x0267AKxV
	WxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_
	GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx
	0E2Ix0cI8IcVAFwI0_JrI_JrylYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWU
	JVW8JwACjcxG0xvY0x0EwIxGrwACI402YVCY1x02628vn2kIc2xKxwCY1x0262kKe7AKxV
	W8ZVWrXwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E
	14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_GFv_WrylIx
	kGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAF
	wI0_Cr0_Gr1UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJV
	W8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUxeHq
	DUUUU
X-CM-SenderInfo: p1hex046kxt4xhlfz01xgou0bp/

From: Ye Bin <yebin10@huawei.com>

Avoid creating a new rb-tree entry for read-only lookups.  Report the
mount default limits instead and do not set DQ_ACTIVE_B, so a subsequent
writable dqget() still creates the entry as usual.

Factor the mount default limit lookup into a small helper shared by
read-only lookups, new quota_id initialization and
shmem_is_default_dquot().

Signed-off-by: Ye Bin <yebin10@huawei.com>
---
 mm/shmem_quota.c | 62 +++++++++++++++++++++++++++++++-----------------
 1 file changed, 40 insertions(+), 22 deletions(-)

diff --git a/mm/shmem_quota.c b/mm/shmem_quota.c
index 63f0e797a12d..d6e967cf7261 100644
--- a/mm/shmem_quota.c
+++ b/mm/shmem_quota.c
@@ -162,9 +162,25 @@ static int shmem_get_next_id(struct super_block *sb, struct kqid *qid)
 	return ret;
 }
 
+static void shmem_default_limits(struct shmem_sb_info *sbinfo, int type,
+				 qsize_t *bhardlimit, qsize_t *ihardlimit)
+{
+	if (type == USRQUOTA) {
+		*bhardlimit = sbinfo->qlimits.usrquota_bhardlimit;
+		*ihardlimit = sbinfo->qlimits.usrquota_ihardlimit;
+	} else if (type == GRPQUOTA) {
+		*bhardlimit = sbinfo->qlimits.grpquota_bhardlimit;
+		*ihardlimit = sbinfo->qlimits.grpquota_ihardlimit;
+	} else {
+		*bhardlimit = 0;
+		*ihardlimit = 0;
+	}
+}
+
 /*
  * Load dquot with limits from existing entry, or create the new entry if
- * it does not exist.
+ * it does not exist.  For a read-only lookup never create an entry; report
+ * the mount default limits instead.
  */
 static int shmem_acquire_dquot(struct dquot *dquot, bool readonly)
 {
@@ -172,7 +188,7 @@ static int shmem_acquire_dquot(struct dquot *dquot, bool readonly)
 	struct rb_node **n;
 	struct shmem_sb_info *sbinfo = dquot->dq_sb->s_fs_info;
 	struct rb_node *parent = NULL, *new_node = NULL;
-	struct quota_id *new_entry, *entry;
+	struct quota_id *new_entry, *entry, default_entry;
 	qid_t id = from_kqid(&init_user_ns, dquot->dq_id);
 	struct quota_info *dqopt = sb_dqopt(dquot->dq_sb);
 	int ret = 0;
@@ -194,6 +210,16 @@ static int shmem_acquire_dquot(struct dquot *dquot, bool readonly)
 			goto found;
 	}
 
+	if (readonly) {
+		memset(&default_entry, 0, sizeof(default_entry));
+		default_entry.id = id;
+		shmem_default_limits(sbinfo, dquot->dq_id.type,
+				     &default_entry.bhardlimit,
+				     &default_entry.ihardlimit);
+		entry = &default_entry;
+		goto found;
+	}
+
 	/* We don't have entry for this id yet, create it */
 	new_entry = kzalloc_obj(struct quota_id, GFP_NOFS);
 	if (!new_entry) {
@@ -202,13 +228,9 @@ static int shmem_acquire_dquot(struct dquot *dquot, bool readonly)
 	}
 
 	new_entry->id = id;
-	if (dquot->dq_id.type == USRQUOTA) {
-		new_entry->bhardlimit = sbinfo->qlimits.usrquota_bhardlimit;
-		new_entry->ihardlimit = sbinfo->qlimits.usrquota_ihardlimit;
-	} else if (dquot->dq_id.type == GRPQUOTA) {
-		new_entry->bhardlimit = sbinfo->qlimits.grpquota_bhardlimit;
-		new_entry->ihardlimit = sbinfo->qlimits.grpquota_ihardlimit;
-	}
+	shmem_default_limits(sbinfo, dquot->dq_id.type,
+			     &new_entry->bhardlimit,
+			     &new_entry->ihardlimit);
 
 	new_node = &new_entry->node;
 	rb_link_node(new_node, parent, n);
@@ -230,9 +252,11 @@ static int shmem_acquire_dquot(struct dquot *dquot, bool readonly)
 		set_bit(DQ_FAKE_B, &dquot->dq_flags);
 	spin_unlock(&dquot->dq_dqb_lock);
 
-	/* Make sure flags update is visible after dquot has been filled */
-	smp_mb__before_atomic();
-	set_bit(DQ_ACTIVE_B, &dquot->dq_flags);
+	if (!readonly) {
+		/* Make sure flags update is visible after dquot has been filled */
+		smp_mb__before_atomic();
+		set_bit(DQ_ACTIVE_B, &dquot->dq_flags);
+	}
 out_unlock:
 	up_write(&dqopt->dqio_sem);
 	mutex_unlock(&dquot->dq_lock);
@@ -242,16 +266,10 @@ static int shmem_acquire_dquot(struct dquot *dquot, bool readonly)
 static bool shmem_is_default_dquot(struct dquot *dquot)
 {
 	struct shmem_sb_info *sbinfo = dquot->dq_sb->s_fs_info;
-	qsize_t bhardlimit;
-	qsize_t ihardlimit;
-
-	if (dquot->dq_id.type == USRQUOTA) {
-		bhardlimit = sbinfo->qlimits.usrquota_bhardlimit;
-		ihardlimit = sbinfo->qlimits.usrquota_ihardlimit;
-	} else if (dquot->dq_id.type == GRPQUOTA) {
-		bhardlimit = sbinfo->qlimits.grpquota_bhardlimit;
-		ihardlimit = sbinfo->qlimits.grpquota_ihardlimit;
-	}
+	qsize_t bhardlimit, ihardlimit;
+
+	shmem_default_limits(sbinfo, dquot->dq_id.type,
+			     &bhardlimit, &ihardlimit);
 
 	/*
 	 * Defaults are zero usage and soft limits, and the mount's hard limits.
-- 
2.34.1

