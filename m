Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798602784;
	b=hK9Mt8Rvj+4vchtefHZM+pdMTOmgfFxcV8ued5mk7mkpD5/frLxvHTiPxkiRjTCfAi8/
	 bwvIanBQGs78tV6VYRywdRg2x7ndpJfpiLQluBFDILoBzXrAAQEUkesprAdYeYXR+s+oZ
	 mywfouOqU4KltM+lZZyuTdV24oIZLKQCvmBl4ONWhvJw6eDcLSDmJ033/rkpeVvK6GlOV
	 G/giQEh/8gjlCgR8vv7vn53wHR4nsa+Pe9wkijk2t0bLINbJzzDr1eScW8QU7Qha9Z9/A
	 R48+inVCrnUILDNGsPRgrGeK4qFyLHB/3KXCDRq2dSNbjVDWISCRmjafa6gbJ2EcXlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798602784;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+XDeQsYHVdro+8paapFSoECuut3GPUiqXVA3qTRytfc=;
	b=CXeW7teUHBvg8fZLHT3wyUImMfCrt5KxD6kjcQbnrvDteUPaIXaSgIXsjI9+f5qYjO8N
	 F6ImCKdB/ZxsN94ovfnM2LLcKs0WSkagsGVh52kjs5cWbjn+SpYnFVhjEyk8SManujnta
	 7ao//q7WLCnDcKh2D6VRpNMJxVJqZ9nHWppR8gXIN6kYyWMKX3oPmrfJWbwLBc9UqDkHj
	 81su8+Qs3m0oxK/vrXPx2XLi3THkwlP8Vu3VOYoaAapsSh5LgV6blbw6WhOt3dKjtbPcT
	 UwxpGWVv7nej0XS/rlqPz5Hag2qszEh1ZgyYpjiea/tX497Lq4tM8p3hG5POxnW7Zkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b="Kg+ItbB/";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78661606A31F
	for <ocfs2-devel@lists.linux.dev>; Wed, 30 Dec 2026 03:53:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78661606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Kg+ItbB/
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdc2ff310eso5791385e9.3
        for <ocfs2-devel@lists.linux.dev>; Tue, 29 Dec 2026 19:53:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798602783; x=1799207583; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+XDeQsYHVdro+8paapFSoECuut3GPUiqXVA3qTRytfc=;
        b=Kg+ItbB/ZkXcTXJhdN0GN1MyYK0/+4+u4kHdYPqiDt0pOEI2CEm69eR16L54CA7pAH
         Xh+Pd+V/0n4bLw8M8R5kUTovybK7xfv/VqlBEh9iuFHXTHqu1LqD8de4wOqwReDsurP3
         OtlPxLpBa9H71Yfso4nBZ9l/bVhaI32ODf00S3JOEkoziqLkSyJ9n8MtA+haVPBw8XHY
         rtjLyfqWnwkG8s738IaOsqQFR75wr3ZCVFArKqmMouUshNvZ3iDvaIw8JrXAwW/SHXkq
         D0VKO/fTPyChvaWm1BXej6rNO/jRyBj2hck6q6Dlu8li/6VJZ6bvdMnBK8MlXb8bBhSG
         0pXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798602783; x=1799207583;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+XDeQsYHVdro+8paapFSoECuut3GPUiqXVA3qTRytfc=;
        b=VLK8s544q6tvtzg5ozPW0UB4zg99iXh3rv5GV7bJC6xxzZVaqiFMM5+jyBnz+3twWi
         6w6dALX794bAt+zadNV97Hq5bRJz+jogBjxIkqG/gAvqwsAQafz+ulnQdHkoDpVN0Emg
         8fdrXnE9thoK44rnLXGlIu98y1vquRhjqRQLcddO93l0hUYA3YTDf2O3v0gFWN+FaWIs
         5f6EvBR0hZRAFlJXr4T/YXUnvZ0lgrua+wygC2lc8cwepoKCtCT5xP4+p9UVljpzFeg4
         G4Pec7c3uiTLY0qAakB+HJvXRrN+enkaIzcFL6872OIJlYc3Zwwhk/xAQAbhCJsOdJRZ
         Nmew==
X-Forwarded-Encrypted: i=1; AL+hErEPISPlMrhPfvilYfWg29+2GE4w7E0cb91uF0zpf/FWrwuZGl9GCYevEMhmTK22vkAD4RZIZaxP8aIY2w==@lists.linux.dev
X-Gm-Message-State: AB4q+uGGXOaf9ok4RAYqZ9ThoJs1HsK3bkJ6OQfOBT1POfvUkJodjVsH
	qnAKj4e3g51c99HCIqKneiHtBwT6D6zaBRRVQOwS2J/PeuflUtUZFURTyq8NtS6GHd8=
X-Gm-Gg: AZFdTZe3FzHjF/P8AkiNncr62+DXFYRyu8+QFchWUZnGuD3P+3TXnbTqOVNgdL8Lxdx
	/KzrJLiHiHiPID3PP+RxWdspTbLx0v9Z4ZTxh3onOf5tiyYQ/G92BYsRcsbj3ws9xX7ONCEEs6l
	5K25SEvCMNQrk51yCRvttfuKrrwJBX6rVccTXoUMWdVRsYjwIKR1N6P6+hZVn9FdWe765kZHGeD
	19R5U+VMHvHEUu5w42gC1phUm934dRWh98M3LVl1sMeUe+voxfLXTZSkYJhheTiYRX8BFEjcxO5
	EjWrVwdt9qLCFx2I5i33PHSTK2fxfa3zSDIjxuqwGBroVhVvnOMK0pYnAMC0EjfKot37DjpdGjs
	SGWYA3xUkXRsmyEvhkf1ZhmnIhn0VvfVd5QAbK1B3FczJK4m+NxQmNVrImUSehc5jw1rtdI161o
	dz7LoFXcfiw6yWfRdxOSpXuu0/9vZH/j11faZHo8ygsDHb4FNVzqk6b0cRpjS4RdMi9jEKgkAh0
	50NUJGyG4dwVBWJPOgRyP/80O/eZsTcXPM5YKjIraNpol8s1uFwqM12Rp/aATToK+d4noaKu09O
	dmanqmJsU+/L2xkVUu0Gm6rjmdqCRxTbDA/pD14r7M03amftKweQrokqrRusIf4I
X-Received: by 2002:a05:600c:2188:b0:4bb:b884:7ec6 with SMTP id 5b1f17b1804b1-4bdcf80d573mr291787995e9.0.1798602782887;
        Tue, 29 Dec 2026 19:53:02 -0800 (PST)
Received: from localhost.localdomain ([202.127.77.110])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7b6f4b66esm114113005ad.7.2026.12.29.19.52.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 19:53:01 -0800 (PST)
From: Heming Zhao <heming.zhao@suse.com>
To: joseph.qi@linux.alibaba.com,
	mark@fasheh.com,
	jlbec@evilplan.org
Cc: Heming Zhao <heming.zhao@suse.com>,
	ocfs2-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	syzbot+9920ce8b8f9a33afffaa@syzkaller.appspotmail.com
Subject: [PATCH] ocfs2/cluster: free default configfs groups on release
Date: Wed, 30 Dec 2026 11:52:43 +0800
Message-ID: <20261230035246.8183-1-heming.zhao@suse.com>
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

Add static const struct configfs_item_operations tables with release
callbacks to both default group types. In fs/ocfs2/cluster/heartbeat.c,
define o2hb_heartbeat_group_release() calling the existing
o2hb_free_hb_set() helper and assign it via
o2hb_heartbeat_group_type.ct_item_ops. In fs/ocfs2/cluster/nodemanager.c,
re-enable to_o2nm_node_group() by removing its #if 0 guard, define
o2nm_node_group_release() to kfree() the struct o2nm_node_group, and assign
it via o2nm_node_group_type.ct_item_ops. Also initialize ns->ns_group with
config_group_init_type_name() before calling configfs_add_default_group()
in o2nm_cluster_group_make_group().

Freeing each default group from its own release callback rather than from
o2nm_cluster_release() ensures each allocation is freed only once its own
config_item reference count drops to zero, avoiding premature frees if
another reference outlives the parent cluster. o2hb_free_hb_set() remains
unchanged because o2nm_cluster_group_make_group() still calls it on its
pre-registration allocation failure path.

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

