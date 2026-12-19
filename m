Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797724254;
	b=UyMaqkyWryLopKVLpBJS3i1QH9h3tvHokYucV/EcS5HWMmFrnQNvWm7ZAOTqTRb8AKy2
	 AI9sh2SBf8LQc/Ipj1yXXY6XcbVIl+6GodjWlCLZEBCg7GLHKAsZQUDWMJ+KqaIwm1GmF
	 qiuSwSAm6JNMfRK7xJEPugKZMDMkfwdUbSFIkGpWxWf4XnX720Ot0jll+0jBbOFDdKny0
	 PLWOn4HhTIjcTkCgrbzEjGD4YxNlS5gmuhFN54dZ/BcFpar5T8pl+YXNz8KGFpdVXlmli
	 l/xUSGVEvzd1zxaW2ThOTBygGC6pCyWaj7ffffjKeTFRWjTkFwmqtZI40QCulsSP2ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797724254;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6kqjfXnD8r3e2i7hb0Inn8KFKdPKxOe9z2Wclu2QvTQ=;
	b=zfrGpKGQD9glN/y6SKp9VQRuMzj+5A7hgbDDPR3R+uwNnFea9w6O8enZs0h8asYvDqWI
	 bTvXE23YGTAkO+wAODbDwdqJnAzK8OjgRo2p8nqzjOLzqs96vKCkBIN7VGCoS+V+aWfPl
	 AhfOQpvHBgOqajvBFoi1XL01vmT4/NIESS/YnBu1XOjCT7ERYrrMDYY+S+vFEYDYmZXsa
	 RCLzuJSqgQcom0pwVIkKbH0Ssf/o//gGqxzaiKAXXbw/ppjOaVoE7HjsVttmdD+ivsCgo
	 vEo57zA4X3FIjDHAzKEKU4Ze55AHUyVmEjivtQZVr7S2T4D7/adfckq/26yAqvvpL1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pvtq8xb1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6D62606A32F
	for <ocfs2-devel@lists.linux.dev>; Sat, 19 Dec 2026 23:50:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pvtq8xb1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5F411F000DA;
	Sat, 19 Dec 2026 23:50:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797724254;
	bh=6kqjfXnD8r3e2i7hb0Inn8KFKdPKxOe9z2Wclu2QvTQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Pvtq8xb18YZ9lhfMDFxuMi8sI46IBHb+aHooVtx4c1RzaU3u6anz08NxinE1n1oJv
	 2v80JiNpptu/x/sp58LJXwLpCd1ZgFXDHTIYdhCGLSGE/I3+6AKJ2cZ9rykuClOjlH
	 eqF7j28Ehk0fLygRy7aMxjR7vp/FGxa3tzwWyyr0reFdxaEpis+wSMu3R7/TawGOtC
	 C0aZfbw2y0EYjb65Xj7VVdVQKTB7l1/pTqWenvY7kWiT/t+lDWktInXOI2Uraghq3U
	 MsniVqjrMajye9Bw/wb/V3F5hJoQefu+uM6T2L/Y6cmYCaGlqehtGQ/vJkiwdbsfSd
	 kgmh4k5sdaOuQ==
From: Sasha Levin <sashal@kernel.org>
To: Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	Joseph Qi <joseph.qi@linux.alibaba.com>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Heming Zhao <heming.zhao@suse.com>,
	"Darrick J. Wong" <djwong@kernel.org>,
	ocfs2-devel@lists.linux.dev
Subject: [PATCH 2/2] ocfs2: use separate lockdep subclasses for the remap cluster locks
Date: Sat, 19 Dec 2026 18:50:51 -0500
Message-ID: <20261219235051.3716192-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219235051.3716192-1-sashal@kernel.org>
References: <20261219235051.3716192-1-sashal@kernel.org>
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

ocfs2_reflink_inodes_lock() takes the RW cluster locks of two inodes,
both at subclass 0, and then their inode cluster locks, both at
OI_LS_REFLINK_TARGET. On a cluster mount lockdep sees one class taken
twice and reports recursive locking on the first clone, dedupe or
copy_file_range() between two files, then turns itself off:

  WARNING: possible recursive locking detected
  remap/573 is trying to acquire lock:
  ff11000111a581d8 (Write/Read){+.+.}-{0:0}, at: ocfs2_reflink_inodes_lock+0x142/0x770
  but task is already holding lock:
  ff11000111a58fd8 (Write/Read){+.+.}-{0:0}, at: ocfs2_reflink_inodes_lock+0xb1/0x770

Both pairs are always taken in i_ino order, so this is a false
positive. Sharing OI_LS_REFLINK_TARGET with the new inode of
OCFS2_IOC_REFLINK also joins the two paths in lockdep: a clone within a
file followed by OCFS2_IOC_REFLINK reports a circular dependency through
ip_alloc_sem. The ioctl holds the source's i_rwsem throughout, which a
remap of that file takes first, so this cannot deadlock either.

Add ocfs2_rw_lock_nested(), take the second RW lock with
SINGLE_DEPTH_NESTING, and give the two inode locks subclasses of their
own, OI_LS_REMAP1 and OI_LS_REMAP2.

Found with slockdep.

Fixes: 29ac8e856cb3 ("ocfs2: implement the VFS clone_range, copy_range, and dedupe_range features")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/ocfs2/dlmglue.c      | 5 +++--
 fs/ocfs2/dlmglue.h      | 5 ++++-
 fs/ocfs2/refcounttree.c | 8 +++-----
 3 files changed, 10 insertions(+), 8 deletions(-)

diff --git a/fs/ocfs2/dlmglue.c b/fs/ocfs2/dlmglue.c
index a4131d4dd9569..110e2edc28f79 100644
--- a/fs/ocfs2/dlmglue.c
+++ b/fs/ocfs2/dlmglue.c
@@ -1755,7 +1755,7 @@ int ocfs2_create_new_inode_locks(struct inode *inode)
 	return ret;
 }
 
-int ocfs2_rw_lock(struct inode *inode, int write)
+int ocfs2_rw_lock_nested(struct inode *inode, int write, int subclass)
 {
 	int status, level;
 	struct ocfs2_lock_res *lockres;
@@ -1772,7 +1772,8 @@ int ocfs2_rw_lock(struct inode *inode, int write)
 
 	level = write ? DLM_LOCK_EX : DLM_LOCK_PR;
 
-	status = ocfs2_cluster_lock(osb, lockres, level, 0, 0);
+	status = __ocfs2_cluster_lock(osb, lockres, level, 0, 0, subclass,
+				      _RET_IP_);
 	if (status < 0)
 		mlog_errno(status);
 
diff --git a/fs/ocfs2/dlmglue.h b/fs/ocfs2/dlmglue.h
index faa58ed8699b1..ee33bed1e9e71 100644
--- a/fs/ocfs2/dlmglue.h
+++ b/fs/ocfs2/dlmglue.h
@@ -100,6 +100,8 @@ enum {
 	OI_LS_RENAME1,
 	OI_LS_RENAME2,
 	OI_LS_REFLINK_TARGET,
+	OI_LS_REMAP1,
+	OI_LS_REMAP2,
 };
 
 int ocfs2_dlm_init(struct ocfs2_super *osb);
@@ -123,7 +125,8 @@ void ocfs2_refcount_lock_res_init(struct ocfs2_lock_res *lockres,
 void ocfs2_lock_res_free(struct ocfs2_lock_res *res);
 int ocfs2_create_new_inode_locks(struct inode *inode);
 int ocfs2_drop_inode_locks(struct inode *inode);
-int ocfs2_rw_lock(struct inode *inode, int write);
+int ocfs2_rw_lock_nested(struct inode *inode, int write, int subclass);
+#define ocfs2_rw_lock(i, w) ocfs2_rw_lock_nested(i, w, 0)
 int ocfs2_try_rw_lock(struct inode *inode, int write);
 void ocfs2_rw_unlock(struct inode *inode, int write);
 int ocfs2_open_lock(struct inode *inode);
diff --git a/fs/ocfs2/refcounttree.c b/fs/ocfs2/refcounttree.c
index 8929b48335e91..0d3416f78dc7e 100644
--- a/fs/ocfs2/refcounttree.c
+++ b/fs/ocfs2/refcounttree.c
@@ -4883,7 +4883,7 @@ int ocfs2_reflink_inodes_lock(struct inode *s_inode,
 		goto out_i1;
 	}
 	if (!same_inode) {
-		status = ocfs2_rw_lock(inode2, 1);
+		status = ocfs2_rw_lock_nested(inode2, 1, SINGLE_DEPTH_NESTING);
 		if (status) {
 			mlog_errno(status);
 			goto out_i2;
@@ -4902,8 +4902,7 @@ int ocfs2_reflink_inodes_lock(struct inode *s_inode,
 		mlog_errno(-ENOLCK);
 
 	/* lock id1 */
-	status = ocfs2_inode_lock_nested(inode1, &bh1, 1,
-					 OI_LS_REFLINK_TARGET);
+	status = ocfs2_inode_lock_nested(inode1, &bh1, 1, OI_LS_REMAP1);
 	if (status < 0) {
 		if (status != -ENOENT)
 			mlog_errno(status);
@@ -4912,8 +4911,7 @@ int ocfs2_reflink_inodes_lock(struct inode *s_inode,
 
 	/* lock id2 */
 	if (!same_inode) {
-		status = ocfs2_inode_lock_nested(inode2, &bh2, 1,
-						 OI_LS_REFLINK_TARGET);
+		status = ocfs2_inode_lock_nested(inode2, &bh2, 1, OI_LS_REMAP2);
 		if (status < 0) {
 			if (status != -ENOENT)
 				mlog_errno(status);
-- 
2.53.0

