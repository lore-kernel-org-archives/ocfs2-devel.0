Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611721;
	b=y28P0cgtTgVV6ZtJy5RpOkp3DDLTqoUl5OSSeuZESJXZaVsMfT9nR4iCdkOy/AJq5mRc
	 kPRNc0l5zae6fl4+Om/iP6eGnEoeYvMXbTElHAr06MlgNLoDSWyKhMDpuM3CORYWzp4DB
	 O7TVvtPFEZ8sUGKohLephsBmnyaxS+U27mX/I8P+yxnwkHVoBza1bxwnYtTMpouRy5cih
	 sGWyQfC0eNbaND9pYtxRMHjOKYaZS1D/JcR/5yM4Qd4+EZ4bP3ne1kzJWtAjx9DRHeyWa
	 iUh1TK59rqR6E7pR4hOCOLb25prTldqqi/OMerbO3/UBM3QIatyrdvEQvdlx2JqsCkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611721;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=bc1KQLPYABYYBDicb4EHRQQI9fcFaLIvkIQjfNwqOyI=;
	b=Xhc+9hJOy2RbKsUQT0nZHFWeJvPin1VQ1SZfFQtGCOLJLnTAj5Yti0bfXAnkMXnCuDYc
	 yIgZsuK8m3Irsn6Xjrrsz+Qwou9S1H8d4eMtRprmdKIgkEhtkisx0XTAStK9vjMnregaj
	 +w9jXLr4kaZden091OduBYGBvDZQnw1fbIESYZpvO6wVCxqNf+L+EpqbC207M5v1e9TL2
	 AFY0b6IQP17zZtXlnfe5q3BYXwN8RnefFjR+lZ1gVBmXQve8LvJck1xfUAMEdxA940rwf
	 6VSTro/Y9hN3mZv2TrTQ/4axoEsVHWDCHkyVgi3nz8ex+gaWe7XJjOaPXgbkryXhk9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=cFhMjLNa;
	arc=none smtp.remote-ip=115.124.30.118
Received: from out30-118.freemail.mail.aliyun.com (out30-118.freemail.mail.aliyun.com [115.124.30.118])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04C75606A335
	for <ocfs2-devel@lists.linux.dev>; Wed, 30 Dec 2026 06:21:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04C75606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=cFhMjLNa
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798611716; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=bc1KQLPYABYYBDicb4EHRQQI9fcFaLIvkIQjfNwqOyI=;
	b=cFhMjLNa1ob6Qj+gjt9K+Q2dJw9kT32fwg0o+NzshalLEFvuoUzzJP1q1YGpHdAigph08gHEoPJDwSoXZBEOilx3lSSucDsFDHeQiN/39fnF+v7ZfxnNUOVr0OxqMrIBe7l3Zo11gaW1/2+NnFD1o2csJUI9rphwLXp642LJAW4=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R141e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033068157011;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=6;SR=0;TI=SMTPD_---0XJ4YJDn_1798611714;
Received: from 30.246.104.171(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XJ4YJDn_1798611714 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 30 Dec 2026 14:21:55 +0800
Message-ID: <b55aff47-e167-4ac8-9fe6-72a0380225c0@linux.alibaba.com>
Date: Wed, 30 Dec 2026 14:21:51 +0800
X-Mailing-List: ocfs2-devel@lists.linux.dev
List-Id: <ocfs2-devel.lists.linux.dev>
List-Post: <mailto:ocfs2-devel@lists.linux.dev>
List-Help: <mailto:ocfs2-devel+help@lists.linux.dev>
List-Subscribe: <mailto:ocfs2-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ocfs2-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ocfs2-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ocfs2/cluster: free default configfs groups on release
To: Heming Zhao <heming.zhao@suse.com>
Cc: mark@fasheh.com, jlbec@evilplan.org, ocfs2-devel@lists.linux.dev,
 linux-kernel@vger.kernel.org,
 syzbot+9920ce8b8f9a33afffaa@syzkaller.appspotmail.com
References: <20261230035246.8183-1-heming.zhao@suse.com>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261230035246.8183-1-heming.zhao@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/30/26 11:52 AM, Heming Zhao wrote:
> When a cluster directory is created in configfs,
> o2nm_cluster_group_make_group() dynamically allocates both a struct
> o2nm_node_group and a struct o2hb_heartbeat_group (via o2hb_alloc_hb_set())
> and attaches them as default subgroups of cluster->cl_group. When the
> cluster directory is removed, or when configfs_mkdir() unwinds after
> link_group(), o2nm_cluster_group_drop_item() calls
> configfs_remove_default_groups() to drop the default groups' references.
> However, neither o2hb_heartbeat_group_type nor o2nm_node_group_type defines
> ct_item_ops with a release callback, so config_item_cleanup() clears
> ci_name and returns without freeing either object. As a result, both
> allocations are leaked on cluster teardown, triggering kmemleak reports of
> unreferenced objects allocated in o2hb_alloc_hb_set() via
> o2nm_cluster_group_make_group().
> 
> Add static const struct configfs_item_operations tables with release
> callbacks to both default group types. In fs/ocfs2/cluster/heartbeat.c,
> define o2hb_heartbeat_group_release() calling the existing
> o2hb_free_hb_set() helper and assign it via
> o2hb_heartbeat_group_type.ct_item_ops. In fs/ocfs2/cluster/nodemanager.c,
> re-enable to_o2nm_node_group() by removing its #if 0 guard, define
> o2nm_node_group_release() to kfree() the struct o2nm_node_group, and assign
> it via o2nm_node_group_type.ct_item_ops. Also initialize ns->ns_group with
> config_group_init_type_name() before calling configfs_add_default_group()
> in o2nm_cluster_group_make_group().
> 

This paragraph just describes the code changes and seems redundant.

So better to drop the mechanical enumeration, keep one sentence saying the
node group is now initialised before being linked, and why.

e.g.
Initialise the node group before linking it as a default group, so the item
is fully set up before it becomes reachable.

Thanks,
Joseph

> Freeing each default group from its own release callback rather than from
> o2nm_cluster_release() ensures each allocation is freed only once its own
> config_item reference count drops to zero, avoiding premature frees if
> another reference outlives the parent cluster. o2hb_free_hb_set() remains
> unchanged because o2nm_cluster_group_make_group() still calls it on its
> pre-registration allocation failure path.
> 
> Fixes: a7f6a5fb4bde ("[PATCH] OCFS2: The Second Oracle Cluster Filesystem")
> Assisted-by: Gemini
> Reported-by: syzbot+9920ce8b8f9a33afffaa@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=9920ce8b8f9a33afffaa
> Signed-off-by: Heming Zhao <heming.zhao@suse.com>
> ---
> This patch was generated by syzbot[1], I reviewed the code.
> 
> [1]:
> - https://lore.kernel.org/syzbot/d76fc987-f751-46ef-93fb-3ee761b31f25@mail.kernel.org/T/#u
> - https://lore.kernel.org/ocfs2-devel/6b33be7c.00b9346b.be1cf.0768.GAE@google.com/T/#u
> 
> ---
>  fs/ocfs2/cluster/heartbeat.c   | 10 ++++++++++
>  fs/ocfs2/cluster/nodemanager.c | 18 ++++++++++++++----
>  2 files changed, 24 insertions(+), 4 deletions(-)
> 
> diff --git a/fs/ocfs2/cluster/heartbeat.c b/fs/ocfs2/cluster/heartbeat.c
> index 77e3dec0609b..0fbc2a17dbbc 100644
> --- a/fs/ocfs2/cluster/heartbeat.c
> +++ b/fs/ocfs2/cluster/heartbeat.c
> @@ -2374,7 +2374,17 @@ static const struct configfs_group_operations o2hb_heartbeat_group_group_ops = {
>  	.drop_item	= o2hb_heartbeat_group_drop_item,
>  };
>  
> +static void o2hb_heartbeat_group_release(struct config_item *item)
> +{
> +	o2hb_free_hb_set(to_config_group(item));
> +}
> +
> +static const struct configfs_item_operations o2hb_heartbeat_group_item_ops = {
> +	.release	= o2hb_heartbeat_group_release,
> +};
> +
>  static const struct config_item_type o2hb_heartbeat_group_type = {
> +	.ct_item_ops	= &o2hb_heartbeat_group_item_ops,
>  	.ct_group_ops	= &o2hb_heartbeat_group_group_ops,
>  	.ct_attrs	= o2hb_heartbeat_group_attrs,
>  	.ct_owner	= THIS_MODULE,
> diff --git a/fs/ocfs2/cluster/nodemanager.c b/fs/ocfs2/cluster/nodemanager.c
> index 91f8fcc6193f..0389966a634e 100644
> --- a/fs/ocfs2/cluster/nodemanager.c
> +++ b/fs/ocfs2/cluster/nodemanager.c
> @@ -419,14 +419,12 @@ struct o2nm_node_group {
>  	/* some stuff? */
>  };
>  
> -#if 0
>  static struct o2nm_node_group *to_o2nm_node_group(struct config_group *group)
>  {
>  	return group ?
>  		container_of(group, struct o2nm_node_group, ns_group)
>  		: NULL;
>  }
> -#endif
>  
>  static ssize_t o2nm_cluster_attr_write(const char *page, ssize_t count,
>                                         unsigned int *val)
> @@ -652,7 +650,19 @@ static const struct configfs_group_operations o2nm_node_group_group_ops = {
>  	.drop_item	= o2nm_node_group_drop_item,
>  };
>  
> +static void o2nm_node_group_release(struct config_item *item)
> +{
> +	struct o2nm_node_group *ns = to_o2nm_node_group(to_config_group(item));
> +
> +	kfree(ns);
> +}
> +
> +static const struct configfs_item_operations o2nm_node_group_item_ops = {
> +	.release	= o2nm_node_group_release,
> +};
> +
>  static const struct config_item_type o2nm_node_group_type = {
> +	.ct_item_ops	= &o2nm_node_group_item_ops,
>  	.ct_group_ops	= &o2nm_node_group_group_ops,
>  	.ct_owner	= THIS_MODULE,
>  };
> @@ -712,10 +722,10 @@ static struct config_group *o2nm_cluster_group_make_group(struct config_group *g
>  
>  	config_group_init_type_name(&cluster->cl_group, name,
>  				    &o2nm_cluster_type);
> -	configfs_add_default_group(&ns->ns_group, &cluster->cl_group);
> -
>  	config_group_init_type_name(&ns->ns_group, "node",
>  				    &o2nm_node_group_type);
> +
> +	configfs_add_default_group(&ns->ns_group, &cluster->cl_group);
>  	configfs_add_default_group(o2hb_group, &cluster->cl_group);
>  
>  	rwlock_init(&cluster->cl_nodes_lock);

