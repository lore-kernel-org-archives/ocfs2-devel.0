Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027012;
	b=OniOtmKS51KKMYGN2fOHByo2tDrVXwWai0W+APiik/mzE3+GIPfhHxtgi018G83//Zed
	 6SLxIObJH7jhSmC9BhEXAs5NpHAZFlynTEzhlN6W2dPX0IutpaQYcSeSf0uOlyX5RcK2V
	 tfpxfws+jOaqEncK9Zen/5m30wtgKC0wjVZP+SsI1PoREADDhXn+BS4u6FBlXPBu32B0d
	 zs2b2Q/ymhNhMIqj33rcPpWgiWgJVzeI3GFS4tzPoB3a9Z0AqRkZDfspq4SBSKHq1G3MX
	 T9zyX28i+bVxeTALs2b1x619FuBK6icBx5c40F6tN+VG2WfAs93BMBWi04j7fR2vnJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027012;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=hKkYL/MwSuuMWNWLnE46MpYQ5/u+FOWJCw5ef2hFbEg=;
	b=pgxNaMoU7OSxABjhQRUSMYB8pTYvmkBA5JwyvBeFJC1+rmA5oyUqEt4z4HDQ1j9Fzaps
	 Ufv5zzsNaxC1wQV9RjbWALTM8Su8rp62FUjC8Nrb3JrcoI4uXpmAqWvZ42z+A4nytqqwa
	 9Q5scprQ0UpEL4f4HKgIJuumJiDtUe7DRhNDO1ADCRdvnmkg9JEMylySLM1pT1eAPVBOH
	 W3Wtjr9E/7ygfYAbHJw5wIZhbsZqPtAPSy5K/2yzUmUqtqDRSJEPNzXbHblp61yzcLgxm
	 8SjsJEn2ASgME19JPd9XNhBFJ/cUesNVPflTcmxyB8UsiemH7ZhXNvlEBT4cKq7wS5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.112
Received: from dggmsgout12.his.huawei.com (dggmsgout12.his.huawei.com [124.71.93.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FAB560A2630
	for <ocfs2-devel@lists.linux.dev>; Wed, 23 Dec 2026 11:56:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FAB560A2630
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.198])
	by dggmsgout12.his.huawei.com (SkyGuard) with ESMTP id 4jvVnF34Z2z20Zm
	for <ocfs2-devel@lists.linux.dev>; Wed, 23 Dec 2026 19:55:45 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id 80F9C40578
	for <ocfs2-devel@lists.linux.dev>; Wed, 23 Dec 2026 19:56:39 +0800 (CST)
Received: from huaweicloud.com (unknown [10.50.87.132])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgDnzpX2titrxW_TCA--.10773S12;
	Wed, 23 Dec 2026 19:56:39 +0800 (CST)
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
Subject: [PATCH v4 08/12] jfs: protect dquot acquisition against freezing
Date: Wed, 23 Dec 2026 19:56:32 +0800
Message-Id: <20261223115636.275396-9-yebin@huaweicloud.com>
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
X-CM-TRANSID:cCh0CgDnzpX2titrxW_TCA--.10773S12
X-Coremail-Antispam: 1UD129KBjvJXoWxGry7tFykAFyfXw4rJFy8Grg_yoW5tr1xpF
	sru3Z5tF4UGF17uws3Ja1kA34F934kZ3y2yr4Iq34Sq3WYqw18tF1Ut34YvryfCrZ3Jrn8
	XF40gry2grW7CFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPvb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI8067AKxVWUAV
	Cq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28CjxkF64kEwVA0
	rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI8IcVCY1x0267
	AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv6xkF7I0E
	14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7
	xfMcIj6xIIjxv20xvE14v26r106r15McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Y
	z7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2
	AFwI0_GFv_Wryl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAq
	x4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r4a6r
	W5MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_JFI_Gr1lIxAIcVC0I7IYx2IY6xkF
	7I0E14v26r4UJVWxJr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14
	v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73UjIFyTuY
	vjxUxrcTDUUUU
X-CM-SenderInfo: p1hex046kxt4xhlfz01xgou0bp/

From: Ye Bin <yebin10@huawei.com>

Writable quota acquisition may need to extend the quota file.
jfs_quota_write() calls jfs_get_block(..., create=1), which for a new
quota entry enters extAlloc() -> txBeginAnon().  txBeginAnon() sleeps on
log->syncwait while log_QUIESCE is set by jfs_freeze() until
jfs_unfreeze() clears it, and the acquisition path already holds
dquot->dq_lock and dqio_sem at that point.

A read-only quota query on a frozen filesystem holds s_umount for reading
and waits for dq_lock/dqio_sem, while thaw_super() needs s_umount for
writing, so the blocked quota acquisition and thaw_super() deadlock.

Protect non-read-only quota acquisition with sb_start_intwrite() before
dquot_acquire() takes dq_lock, matching the freeze protection added to
ext4.  If the filesystem is already frozen, the task now blocks before
taking any quota locks; otherwise freeze_super() waits for the acquisition
to finish before calling jfs_freeze() and setting log_QUIESCE.  Read-only
lookups skip the protection as they do not write the quota file.

Fixes: 907f4554e252 ("dquot: move dquot initialization responsibility into the filesystem")
Signed-off-by: Ye Bin <yebin10@huawei.com>
---
 fs/jfs/super.c | 35 ++++++++++++++++++++++++++++++++++-
 1 file changed, 34 insertions(+), 1 deletion(-)

diff --git a/fs/jfs/super.c b/fs/jfs/super.c
index e7b43c2860a3..176b32ed66a0 100644
--- a/fs/jfs/super.c
+++ b/fs/jfs/super.c
@@ -42,6 +42,9 @@ static struct kmem_cache *jfs_inode_cachep;
 
 static const struct super_operations jfs_super_operations;
 static const struct export_operations jfs_export_operations;
+#ifdef CONFIG_QUOTA
+static const struct dquot_operations jfs_dquot_operations;
+#endif
 static struct file_system_type jfs_fs_type;
 
 #define MAX_COMMIT_THREADS 64
@@ -510,7 +513,7 @@ static int jfs_fill_super(struct super_block *sb, struct fs_context *fc)
 	sb->s_export_op = &jfs_export_operations;
 	sb->s_xattr = jfs_xattr_handlers;
 #ifdef CONFIG_QUOTA
-	sb->dq_op = &dquot_operations;
+	sb->dq_op = &jfs_dquot_operations;
 	sb->s_qcop = &jfs_quotactl_ops;
 	sb->s_quota_types = QTYPE_MASK_USR | QTYPE_MASK_GRP;
 #endif
@@ -821,6 +824,36 @@ static struct dquot __rcu **jfs_get_dquots(struct inode *inode)
 	return JFS_IP(inode)->i_dquot;
 }
 
+static int jfs_acquire_dquot(struct dquot *dquot, bool readonly)
+{
+	int ret;
+
+	if (readonly)
+		return dquot_acquire(dquot, true);
+
+	/*
+	 * Quota acquisition may extend the quota file and start a JFS
+	 * anonymous transaction in extAlloc().  Take freeze protection
+	 * before dq_lock so we either finish before jfs_freeze() sets
+	 * log_QUIESCE or block before holding any quota locks.
+	 */
+	sb_start_intwrite(dquot->dq_sb);
+	ret = dquot_acquire(dquot, false);
+	sb_end_intwrite(dquot->dq_sb);
+	return ret;
+}
+
+static const struct dquot_operations jfs_dquot_operations = {
+	.write_dquot	= dquot_commit,
+	.alloc_dquot	= dquot_alloc,
+	.destroy_dquot	= dquot_destroy,
+	.acquire_dquot	= jfs_acquire_dquot,
+	.release_dquot	= dquot_release,
+	.mark_dirty	= dquot_mark_dquot_dirty,
+	.write_info	= dquot_commit_info,
+	.get_next_id	= dquot_get_next_id,
+};
+
 static int jfs_quota_on(struct super_block *sb, int type, int format_id,
 			const struct path *path)
 {
-- 
2.34.1

