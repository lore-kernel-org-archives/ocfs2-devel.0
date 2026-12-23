Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027009;
	b=GExp8mazhgShvtT70S5+TORqhDZZvhVJwrikTxNY2/c5zTUsPgWJvvAdjZtAF8MrPi5Y
	 mbDrmyK3rJ09Sv2kjRMpSc1MUEz5+LWIMBl2kkQzxvBQkpbFB+rs/0RfYkysXb1VamEYa
	 nN0bwY1awlgwgcNIxtY11OWPn9aw7wLisG7LA6ebFuV/mgwrTSuEl+1yWqVaaexeVYrAV
	 AQ1itNwvv3uY9UZRQBCCrauJe1forHKpGk5iRM4sE49ieip1/TNinbY51/+ayiLaZsrCu
	 AJGe9mKwro48ASBNa3VC7XNm5M1D1mKmst/8pRR/V1MsgNFo7ChY16SLV25xcbs2qCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027009;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=BN6HUK7VB0q5IZUCPcqC7Iod6r84sNpsm0iu025/Kms=;
	b=xOkYtqRoFwYOkBePy2GxjADtGgkNNt4qXuX1KiSrC/aOdhzN4vkqPRhNmlHPglG87BAC
	 9DsWCCAXIjGSoKs/NNO94e4ntmZSrjBeFJZ6ANAwaG+J7ydgqYTuKy0UIv+TwPGPtFvKS
	 frBV7WpwTkiB3kIen0eO/utFJ/9NgbWjKGMCF+jt9jhpEJ2dCnIhP9gCaRPYs39c3vFYa
	 mrZBBzVXLjNK0fVbsLAF+dw699NWYTaOtbh1EhwaHSWUNHYAEVedWILcEVOQFq0QhJWDs
	 cqaMy5LcRgoGYJ92VcqJteEDLps7lkOwD4b4KoarVVCRfCQyebKnnW2USUOg/xGsfeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.112
Received: from dggmsgout12.his.huawei.com (dggmsgout12.his.huawei.com [124.71.93.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64914606A683
	for <ocfs2-devel@lists.linux.dev>; Wed, 23 Dec 2026 11:56:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64914606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.198])
	by dggmsgout12.his.huawei.com (SkyGuard) with ESMTP id 4jvVnD4B44z1yDf
	for <ocfs2-devel@lists.linux.dev>; Wed, 23 Dec 2026 19:55:44 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id A500240574
	for <ocfs2-devel@lists.linux.dev>; Wed, 23 Dec 2026 19:56:38 +0800 (CST)
Received: from huaweicloud.com (unknown [10.50.87.132])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgDnzpX2titrxW_TCA--.10773S4;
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
Subject: [PATCH v4 00/12] quota: fix dquot lookup and acquisition against freezing
Date: Wed, 23 Dec 2026 19:56:24 +0800
Message-Id: <20261223115636.275396-1-yebin@huaweicloud.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:cCh0CgDnzpX2titrxW_TCA--.10773S4
X-Coremail-Antispam: 1UD129KBjvJXoWxXF1UZF4rGFWUKF4kGrWktFb_yoW5KF1fpF
	ZxC3W3Ja48Jryxur4fJa1fAw1rXF48ua47Jr97CryUXFyDXF1rtFyIy3WFqry8ZrZxtwn8
	WF47t3s3Wr47ArJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvYb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4
	vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xIIjxv20xvEc7Cj
	xVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxV
	AFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2
	j2WlYx0E2Ix0cI8IcVAFwI0_JrI_JrylYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7x
	kEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACI402YVCY1x02628vn2kIc2xKxwCY1x0262kK
	e7AKxVW8ZVWrXwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c
	02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_GFv_
	WrylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7
	CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v2
	6r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07
	j7l19UUUUU=
X-CM-SenderInfo: p1hex046kxt4xhlfz01xgou0bp/

From: Ye Bin <yebin10@huawei.com>

This series fixes deadlocks, freeze-snapshot violations and concurrent
dq_dqb initialization races in quota paths that write to the filesystem
while holding s_umount for reading or while the filesystem is frozen.

Patch 1 adds a read-only flag to ->acquire_dquot() and dqget_readonly()
so a dquot can be read without instantiating it on disk.  Patch 2 updates
shmem to report the mount default limits without inserting an rb-tree entry
for read-only lookups.  Patches 3-4 use dqget_readonly() in
ext4_statfs_project() and f2fs_statfs_project(), which can be reached from
ustat(2) with s_umount held for reading.  Patch 7 implements the OCFS2
read-only lookup path and patch 10 uses read-only lookups for quota queries
so all Q_GET* and Q_XGET* commands are truly read-only.  Patch 6 serializes
dq_dqb initialization in qtree_read_dquot(), a race exposed by inactive
read-only dquots.

Patches 5, 8, 9 and 12 protect writable dquot acquisition with
sb_start_intwrite() in f2fs, jfs, ext2 and ext4, since dquot_initialize()
from a writable open is not covered by freeze protection.  Read-only
lookups return before taking it, avoiding a deadlock with thaw_super().
Patch 11 classifies Q_SYNC as a write command and skips frozen superblocks
in quota_sync_all() to prevent a similar freeze deadlock.

Changes in v4:
- Rework read-only dquot lookup to pass a read-only flag to
  ->acquire_dquot(), replacing the format ->read_dqblk() path and
  dqget_cached() helper; build dqget_readonly() on __dqget() and implement
  the OCFS2 read-only path in ocfs2_acquire_dquot().
- Keep Q_GETQUOTA/Q_GETNEXTQUOTA/Q_XGETQUOTA/Q_XGETNEXTQUOTA read-only and
  serve them via read-only lookup instead of forbidding Q_XGETQUOTA and
  Q_XGETNEXTQUOTA on frozen filesystems.
- Add freeze protection for f2fs, jfs and ext2 dquot acquisition.
- Serialize dq_dqb initialization in qtree_read_dquot() and wait for thaw
  for Q_SYNC.

Changes in v3:
- Rework the quota patch to simply forbid Q_XGETQUOTA/Q_XGETNEXTQUOTA on
  a frozen filesystem like Q_GETQUOTA/Q_GETNEXTQUOTA, as suggested by
  Jan Kara, instead of only waiting for the filesystem to thaw.
- Document in the ext4 patch that it depends on the preceding quota
  patch.

Signed-off-by: Ye Bin <yebin10@huawei.com>

Ye Bin (12):
  quota: pass read-only flag to ->acquire_dquot()
  shmem: support read-only dquot lookup
  ext4: use read-only dquot lookup in ext4_statfs_project()
  f2fs: use read-only dquot lookup in f2fs_statfs_project()
  f2fs: protect dquot acquisition against freezing
  quota: serialize dq_dqb initialization in qtree_read_dquot()
  ocfs2: support read-only dquot lookup in ->acquire_dquot()
  jfs: protect dquot acquisition against freezing
  ext2: protect dquot acquisition against freezing
  quota: use read-only dquot lookup for quota queries
  quota: wait for thaw for Q_SYNC
  ext4: protect ext4_acquire_dquot against freezing

 fs/ext2/super.c          | 31 ++++++++++++++++++-
 fs/ext4/super.c          | 39 ++++++++++++++++++++----
 fs/f2fs/super.c          | 22 +++++++++++---
 fs/jfs/super.c           | 35 +++++++++++++++++++++-
 fs/ocfs2/quota_global.c  | 33 +++++++++++++++++++--
 fs/quota/dquot.c         | 57 ++++++++++++++++++++++++++++++-----
 fs/quota/quota.c         | 16 +++++++---
 fs/quota/quota_tree.c    |  4 +++
 include/linux/quota.h    |  2 +-
 include/linux/quotaops.h |  3 +-
 mm/shmem_quota.c         | 64 +++++++++++++++++++++++++---------------
 11 files changed, 256 insertions(+), 50 deletions(-)

-- 
2.34.1

