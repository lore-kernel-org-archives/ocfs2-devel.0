Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798614239;
	b=SsLcA0EQm6mMZz8ljSEIsrh2HhU357OEsmM8dma1vuFX0rcku64InjoTrJotypBMuNMv
	 KXOkaCNFKSbdghcvC4A01HiW67K7StvB1FhdcrthHfkk9TaBqkjzLuTzSZF7VPDWuWQpn
	 wK1Bj9meXzBrLqaOJH5qAaJ5419q1II9p7CVz7esWh3jMj4kn4LNWcGIHZmQjPR3j7mRt
	 I76MkbWv2nFiCZn5u4vxKjwtDzuGFOZkV7MiQj6/4il2p8c+LHGSoh7JAf9o20HswpZdW
	 dTiBbcky0t5Ja9Dh8oRs44U28tYezgGYGT0GS6Y47riKMQ5merhWxJy1XgMLZ7yJcyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798614239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zdijX7//eLk21gy8bnqw2DylnCXNBA0KstnW8mAi0fE=;
	b=x5AmcOrSaXXw3k91tbLzBSX6thI7j1Ktrzix5bidBbY5IdjlwTIzydG930r1ApLvXGXq
	 YNaVXLmbq/nJjC3iI3K8szNZ7Cca1/QwqSTgiQFTnplT1DOq5PlY5ExwTRkAFNHoT6NGk
	 hvpj4xJgl/5KBBxvWfTaupzvmz3OSIjSqmWoxzsVkr2WxxlJYA/mPdC2ubUvWFBWyJ4Jf
	 dIvKe7MVUc+Rq3lYGjF6thvAAum/1cR7I1gAmeO6UTw22NJMh0GtIZiBCh4KAZyFLx3gv
	 +XPVnDGUKppiWTD3wF5CSIFXPkUtL9h8INGpUPcVrKb8akt1bM3oPtSM03pkNaG9dAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=SbaPO3Fz;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA1F8606A31F
	for <ocfs2-devel@lists.linux.dev>; Wed, 30 Dec 2026 07:03:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA1F8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=SbaPO3Fz
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdc56e6f2bso1930335e9.2
        for <ocfs2-devel@lists.linux.dev>; Tue, 29 Dec 2026 23:03:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798614237; x=1799219037; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zdijX7//eLk21gy8bnqw2DylnCXNBA0KstnW8mAi0fE=;
        b=SbaPO3FzuKtlG6gtl6+UR67G5nUomQh2mdPuJuyT9yhH6GVFeJRfnx52YnIz/PBTVz
         ktliIOtLKL3c5BbxJVLMkWP//pRHFN3kvYt6aldxLH0ve3sm+vIewUxsLPyahrIZC5EK
         QsiS+AiRzLY2P7tG3zcTJ5Qqbi2QMVtw6QcEuagv+LWbBdjGeGxMMkbn10Pk8rIu5CGU
         qzXD5hd0DaiBYGafusncnPmvh/yA6mSHcWwAUCyRDfczjmb3lcxn85mIL54akkR9arLg
         4V00SyZcBdSpqfR56WkCmBtpz5RYTSLY7MvogJHpcN6DNtyLwv/k06LiYTf3GLTFKIEN
         s9Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798614237; x=1799219037;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zdijX7//eLk21gy8bnqw2DylnCXNBA0KstnW8mAi0fE=;
        b=p2YLHPljN2HDDvePBQ8Cyv6Dzitj2izk8Bk0EJSN9SsU7KP1a0y4NtiYTHqamC2xUI
         Mxr4SkG+TZ9OTNb1dIOrVIE/gEpqOTmm7bq/ooifSanFJX6jxkP45cmrPjLcddgf/uZx
         WHC9a7v6maGD/ns5yTJPEj7hmSL/0s7A9yoQPY20WGX9chBdYXRYd1zsZPk2gP4r5uNt
         7jfKsaNBaHxeAOGRnXVEsbb4zhLL6vTJN++34HlRjxOipRakoK5aZBwd3bZpl4OPb8Fj
         A6J2nQUbJkF8En1m+NB9x3HY56kVBAzTTM8c8p44YTvj5fYSXS4YYCGiyqBhSHWBWsUE
         cRZQ==
X-Forwarded-Encrypted: i=1; AL+hErFjl0NWsg6cWbC/otF8GYE1H7zFUkxdMYdWWIeDxmXbzOWJxKGfROAVXNdSWnBvJZsZPqycHO8D+LZKyA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEl2FS1mhQFFFdh2mWDISm1xiCv5RJ51h+mS1ZpngxxzL+zBNZ0
	DwbwkaEgxnyt0Erm89yJKEp06vTvYUqzWlcGKwlpt0HBJHaviqSo4628hYQ8wzwgm9A=
X-Gm-Gg: AZFdTZctNAI1gAsLre6aFUPuRhukEw/BrMq5Oev+k6ORshncXkS8So4t+sqtJSP5Tph
	o+OsFTQ3pnWFIszW4hqoNRE+xwCXNMQ+ok5suFgZMdHGQu3jeIecXJtVQe4qokZoMRU1yXCmGIU
	gyf20tDXxQuBJ1M4Q2nBnEgKmynwqo3JsALB62u8IJiKg6/ycwng42eteDqdU7QGOxdfLVwLNjG
	t2JUxurqpflXn5aVzky8smz+Py7omxqjU3u/TzpgoZd3wg6RsqMUrTkkWY+X9cy8gDapIwy7wZ1
	5g+47rU5yEnR9Al/VpwfTIN50bviiqfofm9QnCnTPvpwfo0nBdpAhpokE17NMkmvLyMyYPZMoqv
	BSeYZbAqof9eK+Vc/5FnWS8kbMpRfUSTZZajIJDgquMGzsd/Ori9oVdS4W5dYUGnlGaZylx+bsI
	VaoWX9R/13YP5E56+SWP2qXRr47KnD8CP/I4HJl+d8a4iXj5Vea3Kl01bBPTpYxD0WAWgjZvCv3
	yGhZD2aaxkh2ytxi9tGRxQdmgl10hX2bo578Vk4EJTt/PSzMCSQ/sgHADpRUqR0BV3uRg73h49g
	x2zj7nw7XmHHan//7pmDIRvhes78bgBH4IeNdFU3cSuAQgQhf/xXG+Yj4MsErc9r
X-Received: by 2002:a05:600c:8b74:b0:4bc:3a46:f6fc with SMTP id 5b1f17b1804b1-4bdcf88d743mr381111565e9.1.1798614237171;
        Tue, 29 Dec 2026 23:03:57 -0800 (PST)
Received: from localhost.localdomain ([202.127.77.110])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcaa9cb2bfsm10585847a91.3.2026.12.29.23.03.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 23:03:56 -0800 (PST)
From: Heming Zhao <heming.zhao@suse.com>
To: joseph.qi@linux.alibaba.com,
	mark@fasheh.com,
	jlbec@evilplan.org
Cc: Heming Zhao <heming.zhao@suse.com>,
	ocfs2-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	syzbot+9920ce8b8f9a33afffaa@syzkaller.appspotmail.com
Subject: [PATCH v2] ocfs2/cluster: free default configfs groups on release
Date: Wed, 30 Dec 2026 15:03:45 +0800
Message-ID: <20261230070347.10241-1-heming.zhao@suse.com>
X-Mailer: git-send-email 2.55.0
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

When a cluster directory is created in configfs,
o2nm_cluster_group_make_group() dynamically allocates both a struct
o2nm_node_group and a struct o2hb_heartbeat_group (via o2hb_alloc_hb_set())
and attaches them as default subgroups of cluster->cl_group. When the
cluster directory is removed, or when configfs_mkdir() unwinds after
link_group(), o2nm_cluster_group_drop_item() calls
configfs_remove_default_groups() to drop the default groups' references.
However, neither o2hb_heartbeat_group_type nor o2nm_node_group_type defines
ct_item_ops with a release callback, so config_item_cleanup() clears
ci_name and returns without freeing either object. As a result, both
allocations are leaked on cluster teardown, triggering kmemleak reports of
unreferenced objects allocated in o2hb_alloc_hb_set() via
o2nm_cluster_group_make_group().

To fix this, Add release callbacks for o2hb_heartbeat_group_type and
o2nm_node_group_type, so both default groups are freed when their
config_item reference count drops to zero. Also initialise the node
group before linking it as a default group, so the item is fully set
up before it becomes reachable.

Fixes: a7f6a5fb4bde ("[PATCH] OCFS2: The Second Oracle Cluster Filesystem")
Assisted-by: Gemini
Reported-by: syzbot+9920ce8b8f9a33afffaa@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=9920ce8b8f9a33afffaa
Signed-off-by: Heming Zhao <heming.zhao@suse.com>
---
This patch was generated by syzbot[1], I reviewed the code.

[1]:
- https://lore.kernel.org/syzbot/d76fc987-f751-46ef-93fb-3ee761b31f25@mail.kernel.org/T/#u
- https://lore.kernel.org/ocfs2-devel/6b33be7c.00b9346b.be1cf.0768.GAE@google.com/T/#u

v1->v2: revise the commit log to remove redundant content.
---
 fs/ocfs2/cluster/heartbeat.c   | 10 ++++++++++
 fs/ocfs2/cluster/nodemanager.c | 18 ++++++++++++++----
 2 files changed, 24 insertions(+), 4 deletions(-)

diff --git a/fs/ocfs2/cluster/heartbeat.c b/fs/ocfs2/cluster/heartbeat.c
index 77e3dec0609b..0fbc2a17dbbc 100644
--- a/fs/ocfs2/cluster/heartbeat.c
+++ b/fs/ocfs2/cluster/heartbeat.c
@@ -2374,7 +2374,17 @@ static const struct configfs_group_operations o2hb_heartbeat_group_group_ops = {
 	.drop_item	= o2hb_heartbeat_group_drop_item,
 };
 
+static void o2hb_heartbeat_group_release(struct config_item *item)
+{
+	o2hb_free_hb_set(to_config_group(item));
+}
+
+static const struct configfs_item_operations o2hb_heartbeat_group_item_ops = {
+	.release	= o2hb_heartbeat_group_release,
+};
+
 static const struct config_item_type o2hb_heartbeat_group_type = {
+	.ct_item_ops	= &o2hb_heartbeat_group_item_ops,
 	.ct_group_ops	= &o2hb_heartbeat_group_group_ops,
 	.ct_attrs	= o2hb_heartbeat_group_attrs,
 	.ct_owner	= THIS_MODULE,
diff --git a/fs/ocfs2/cluster/nodemanager.c b/fs/ocfs2/cluster/nodemanager.c
index 91f8fcc6193f..0389966a634e 100644
--- a/fs/ocfs2/cluster/nodemanager.c
+++ b/fs/ocfs2/cluster/nodemanager.c
@@ -419,14 +419,12 @@ struct o2nm_node_group {
 	/* some stuff? */
 };
 
-#if 0
 static struct o2nm_node_group *to_o2nm_node_group(struct config_group *group)
 {
 	return group ?
 		container_of(group, struct o2nm_node_group, ns_group)
 		: NULL;
 }
-#endif
 
 static ssize_t o2nm_cluster_attr_write(const char *page, ssize_t count,
                                        unsigned int *val)
@@ -652,7 +650,19 @@ static const struct configfs_group_operations o2nm_node_group_group_ops = {
 	.drop_item	= o2nm_node_group_drop_item,
 };
 
+static void o2nm_node_group_release(struct config_item *item)
+{
+	struct o2nm_node_group *ns = to_o2nm_node_group(to_config_group(item));
+
+	kfree(ns);
+}
+
+static const struct configfs_item_operations o2nm_node_group_item_ops = {
+	.release	= o2nm_node_group_release,
+};
+
 static const struct config_item_type o2nm_node_group_type = {
+	.ct_item_ops	= &o2nm_node_group_item_ops,
 	.ct_group_ops	= &o2nm_node_group_group_ops,
 	.ct_owner	= THIS_MODULE,
 };
@@ -712,10 +722,10 @@ static struct config_group *o2nm_cluster_group_make_group(struct config_group *g
 
 	config_group_init_type_name(&cluster->cl_group, name,
 				    &o2nm_cluster_type);
-	configfs_add_default_group(&ns->ns_group, &cluster->cl_group);
-
 	config_group_init_type_name(&ns->ns_group, "node",
 				    &o2nm_node_group_type);
+
+	configfs_add_default_group(&ns->ns_group, &cluster->cl_group);
 	configfs_add_default_group(o2hb_group, &cluster->cl_group);
 
 	rwlock_init(&cluster->cl_nodes_lock);
-- 
2.55.0

