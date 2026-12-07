Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796610338;
	b=jql0kF4QtTfNRoynPXhCaDdy5ylvY0jhxVSqlplk2JK6wk+/3tZ9IVYEqRnaEMg1zgQR
	 owzv5Iobit74XI4370uyUofrQYH3OWbVmt2jDbFpyRnsmSbYJKcrDZR24TcighMAt0KsD
	 kDoHj6agI8AYzSCqZOYWYjV6wI2etkP4ssV00R2BPwdRmXFWym+tWaRIGdtYm72iRCv8l
	 PMY4I8uegmIFnpvKm69/G9afeuOXkTjEqlHHMAwOYQBzsGXrBoPCPS4ElKTnljm0boOn2
	 cGpR93Rb1K+5QZ+I6uaOgB9FmF9cqUHtuGSB9jQUnxXYlTKBfw+91K2sCAi9HRxz++A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610338;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=zGuthPSkuERmJEdlrZc9oDka73SNBxXV96HIFIrvxz8=;
	b=MQNU4lbVV+EUNBCu3jO2SL3c2gCSOMVGBQFWVHS5ha8Ddo7hc4WDCCZDRBW8p15u8B+g
	 uBs8XKCPASb+66Bgi9Ix2cCSso3GNUSU7yM6Pg1gUaQHJo2eOApiQxfoU6+AMOUvNBDAU
	 CR7cdNId3gaU9UYDwYWF0J6EYiSzTgKGW0TjphOzqsi93cM4yPbYBc7f0B8xFG8YTGpU6
	 l4xepTCsiJf8eToFlnr0B1kDuv/n5ZXsaB6yIN76fGVnoMBFqWzZmq5xieOaEBH2y7weJ
	 MC1LL/mEkNCR6c0kWbMhYjgE57Q+4gycGhuTfchapSLhDqkX3PSUSgnhifBV1jOH1Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=XhZp6IG4;
	arc=none smtp.remote-ip=115.124.30.132
Received: from out30-132.freemail.mail.aliyun.com (out30-132.freemail.mail.aliyun.com [115.124.30.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A310D606A31F
	for <ocfs2-devel@lists.linux.dev>; Mon,  7 Dec 2026 02:25:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A310D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=XhZp6IG4
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796610327; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=zGuthPSkuERmJEdlrZc9oDka73SNBxXV96HIFIrvxz8=;
	b=XhZp6IG4eEpvApC8zbepYq6TX1Bm/nCSTLO+oXM/m47pb6nIkB/eslPPXvUw+p8OiHwxBHI1d4lX0qhLxcp7pdn5G0cKRT3Vd7aDYy2M8RjopFFHQB1xgRCs+9jjR/EJWySq85UfuHesYqEN661QmjAD4Mk2EhKhJAmtnTYtiQw=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R551e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=9;SR=0;TI=SMTPD_---0XGMw5zA_1796610325;
Received: from 30.221.146.93(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XGMw5zA_1796610325 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 07 Dec 2026 10:25:26 +0800
Message-ID: <68b95ae9-0191-414a-a9d2-f118088cec55@linux.alibaba.com>
Date: Mon, 7 Dec 2026 10:25:25 +0800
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
Subject: Re: [PATCH] ocfs2: cluster: Dynamically allocate mlog_kset
To: Ian Rogers <irogers@google.com>, Andrew Morton <akpm@linux-foundation.org>
Cc: Danilo Krummrich <dakr@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Heming Zhao <heming.zhao@suse.com>, Mark Fasheh <mark@fasheh.com>,
 Joel Becker <jlbec@evilplan.org>, ocfs2-devel@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <20261206172151.3909847-1-irogers@google.com>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261206172151.3909847-1-irogers@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/7/26 1:21 AM, Ian Rogers wrote:
> mlog_kset is a static struct kset in tristate module ocfs2_nodemanager
> whose mlog_ktype lacked a .release callback. When unloading the module
> with CONFIG_DEBUG_KOBJECT_RELEASE=y, kobject_delayed_cleanup() can run
> after the module text and static storage have been unmapped. Even with
> a module-resident release callback waiting on a completion,
> free_module() only calls synchronize_rcu() and does not wait for a
> preempted kworker to finish returning from module text.
> 
> Allocate mlog_kset dynamically with kset_create_and_add() and attach
> mlog_default_groups via sysfs_create_groups() using kobj_attribute
> (matching o2cb_kset in fs/ocfs2/cluster/sys.c), so final release runs
> in built-in lib/kobject.c code.
> 
> Fixes: 52fd3d6fea44 ("[PATCH] OCFS2: The Second Oracle Cluster Filesystem")
> Signed-off-by: Ian Rogers <irogers@google.com>

Looks fine.
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>

> ---
> Context:
>   Following the Linux Plumbers Conference discussion [1], the __must_init
>   attribute (wrapping Clang's require_explicit_initialization) was queued
>   in driver-core-next for v7.5-rc1 via commit b8a53320a885 ("Compiler
>   Attributes: Add __must_init macro"), and commit 45eeed1f8094 ("kobject:
>   Require explicit initialization of struct kobj_type::release") annotated
>   struct kobj_type::release and marked remaining sites with broken kobject
>   lifetime using FIXME comments. This patch resolves one of those FIXME
>   sites.
> 
>   [1] https://lpc.events/event/20/contributions/2392/
> 
> Notes:
>   Based on driver-core-next (commit 45eeed1f8094, queued for v7.5-rc1).
>   If this looks good, please let us know whether you prefer to Ack it for
>   driver-core-next ahead of v7.5-rc1 or pick it up via the subsystem tree
>   after v7.5-rc1.
> 

Since it depends on commit b8a53320a885 and 45eeed1f8094 in linux-next, so
I'd prefer you pick it together in driver-core-next.

Hi Andrew, what's your opinion?

Joseph

>   An AI coding assistant helped audit teardown/error paths and locking,
>   verify Fixes commits, and draft the changelog. Build-tested with
>   LLVM=1 (x86_64 allmodconfig) and checked with scripts/checkpatch.pl --strict;
>   not runtime-tested on hardware.
> 
>  fs/ocfs2/cluster/masklog.c | 85 ++++++++++++++++----------------------
>  1 file changed, 36 insertions(+), 49 deletions(-)
> 
> diff --git a/fs/ocfs2/cluster/masklog.c b/fs/ocfs2/cluster/masklog.c
> index 5a30f73d8d67..bd8ce86ebdc5 100644
> --- a/fs/ocfs2/cluster/masklog.c
> +++ b/fs/ocfs2/cluster/masklog.c
> @@ -83,18 +83,31 @@ void __mlog_printk(const u64 *mask, const char *func, int line,
>  EXPORT_SYMBOL_GPL(__mlog_printk);
>  
>  struct mlog_attribute {
> -	struct attribute attr;
> +	struct kobj_attribute attr;
>  	u64 mask;
>  };
>  
>  #define to_mlog_attr(_attr) container_of(_attr, struct mlog_attribute, attr)
>  
> -#define define_mask(_name) {			\
> -	.attr = {				\
> -		.name = #_name,			\
> -		.mode = S_IRUGO | S_IWUSR,	\
> -	},					\
> -	.mask = ML_##_name,			\
> +static ssize_t mlog_show(struct kobject *obj, struct kobj_attribute *attr,
> +			 char *buf)
> +{
> +	struct mlog_attribute *mlog_attr = to_mlog_attr(attr);
> +
> +	return mlog_mask_show(mlog_attr->mask, buf);
> +}
> +
> +static ssize_t mlog_store(struct kobject *obj, struct kobj_attribute *attr,
> +			  const char *buf, size_t count)
> +{
> +	struct mlog_attribute *mlog_attr = to_mlog_attr(attr);
> +
> +	return mlog_mask_store(mlog_attr->mask, buf, count);
> +}
> +
> +#define define_mask(_name) {					\
> +	.attr = __ATTR(_name, 0644, mlog_show, mlog_store),	\
> +	.mask = ML_##_name,					\
>  }
>  
>  static struct mlog_attribute mlog_attrs[MLOG_MAX_BITS] = {
> @@ -123,59 +136,33 @@ static struct mlog_attribute mlog_attrs[MLOG_MAX_BITS] = {
>  static struct attribute *mlog_default_attrs[MLOG_MAX_BITS] = {NULL, };
>  ATTRIBUTE_GROUPS(mlog_default);
>  
> -static ssize_t mlog_show(struct kobject *obj, struct attribute *attr,
> -			 char *buf)
> -{
> -	struct mlog_attribute *mlog_attr = to_mlog_attr(attr);
> -
> -	return mlog_mask_show(mlog_attr->mask, buf);
> -}
> -
> -static ssize_t mlog_store(struct kobject *obj, struct attribute *attr,
> -			  const char *buf, size_t count)
> -{
> -	struct mlog_attribute *mlog_attr = to_mlog_attr(attr);
> -
> -	return mlog_mask_store(mlog_attr->mask, buf, count);
> -}
> -
> -static const struct sysfs_ops mlog_attr_ops = {
> -	.show  = mlog_show,
> -	.store = mlog_store,
> -};
> -
> -static struct kobj_type mlog_ktype = {
> -	.default_groups = mlog_default_groups,
> -	.sysfs_ops      = &mlog_attr_ops,
> -	/*
> -	 * FIXME: Broken kobject lifetime (needs follow-up fix): mlog_kset is
> -	 * a static struct kset in tristate module ocfs2_nodemanager, and
> -	 * mlog_sys_shutdown() calls kset_unregister(); unloading the module
> -	 * unmaps the static storage without waiting for final kobject cleanup.
> -	 */
> -	.release        = NULL,
> -};
> -
> -static struct kset mlog_kset = {
> -	.kobj   = {.ktype = &mlog_ktype},
> -};
> +static struct kset *mlog_kset;
>  
>  int mlog_sys_init(struct kset *o2cb_kset)
>  {
>  	int i = 0;
> +	int ret;
>  
> -	while (mlog_attrs[i].attr.mode) {
> -		mlog_default_attrs[i] = &mlog_attrs[i].attr;
> +	while (mlog_attrs[i].attr.attr.mode) {
> +		mlog_default_attrs[i] = &mlog_attrs[i].attr.attr;
>  		i++;
>  	}
>  	mlog_default_attrs[i] = NULL;
>  
> -	kobject_set_name(&mlog_kset.kobj, "logmask");
> -	mlog_kset.kobj.kset = o2cb_kset;
> -	return kset_register(&mlog_kset);
> +	mlog_kset = kset_create_and_add("logmask", NULL, &o2cb_kset->kobj);
> +	if (!mlog_kset)
> +		return -ENOMEM;
> +
> +	ret = sysfs_create_groups(&mlog_kset->kobj, mlog_default_groups);
> +	if (ret) {
> +		kset_unregister(mlog_kset);
> +		mlog_kset = NULL;
> +	}
> +	return ret;
>  }
>  
>  void mlog_sys_shutdown(void)
>  {
> -	kset_unregister(&mlog_kset);
> +	kset_unregister(mlog_kset);
> +	mlog_kset = NULL;
>  }
> 
> base-commit: f62fba71a846ebe59423bfd057af023b418935a0
> prerequisite-patch-id: 0c92fd08a2376cb98bfbdcef5ba7bcb32075d477
> prerequisite-patch-id: 1e2cd2b77bef1c236921c67ffb4806ee7cded3b1

