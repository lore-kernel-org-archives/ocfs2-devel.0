Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796883888;
	b=4EFkNgoTHTJ0ia7dYv0faYRWYZC191XrXIYL8G/APhLWUaRgihmMKkIPVBz4Wl03bVv+
	 F1yJhWP5kiy+X76dN83TG2eUU9ZdP4oQypH8qa9AUvOpwx30/Q/T+D8nj36utPOgjM5qf
	 1/GS6jk3H6swuQrr49Qg4JI+8JYaRD1GE7d3spJuMALw8cMQp2AsrF0y/iTumiXf+hI16
	 8LAYA/wWdcCQX9wnmLYhS9rNg+isCnZUl4HBo6ugRSZaQL4uV9DrhzmGOOQGcrDOiOek+
	 kd7r6gd42aTBVnRhLcgtnXvTlONMYjtvgqd+fetbO4n2iIVrUSlpRWRgo7m7DbnslWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796883888;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=5bsR1mhOUH9hxZM4Boy2474qUDqg4FOhtu9pHLN7zh4=;
	b=q7KVQgYWMUtLBNlNcotLcpoafEqfp9ADMWX/WpGWnwDpmUg+LLJirUcamEu0KW+Po3ua
	 MUVX+Wn55SGXoVa1TYIjOi5q143LkrWFLHnF21K9lATQ6dtUY032UTg8s3NGitruJLdMg
	 +0lpTE47HWWZ86Vwj8JieSfs+u5awWO9QDDwAsA+vkglpfemXEInT/XZNblYqZBEqMIj+
	 l/Rh+DMX0h7GkaHqHkMVDow35VRGdgjP98+meDZWqsVouwwaUFPl5o2TWjIXb5nlwNllV
	 7ZpoYh3CDZ/2HllLS++uFQIcIzlBwxrHcY3udabqQvauqgQRiS5bKy4DfTgUgRXN74Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=BWTaQVl6;
	arc=none smtp.remote-ip=115.124.30.113
Received: from out30-113.freemail.mail.aliyun.com (out30-113.freemail.mail.aliyun.com [115.124.30.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E56A606A31A
	for <ocfs2-devel@lists.linux.dev>; Thu, 10 Dec 2026 06:24:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E56A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=BWTaQVl6
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796883884; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=5bsR1mhOUH9hxZM4Boy2474qUDqg4FOhtu9pHLN7zh4=;
	b=BWTaQVl6/wqfuTWWpPhd5SG4R/m2xLzGkcRAzq94MUI6VbrTd9VDhF0uCT49eMUwxThQIERsEZj8AytZ1vjNfAPVKKsDlP51DM3/5eP1rvaj1G0KJuCfg25Ew9RXr+jpLedz8EuqgDic6ujDkTshFYJhFxc322Ac/lQRq2Ghx9g=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R251e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=6;SR=0;TI=SMTPD_---0XGviOYr_1796883883;
Received: from 30.221.145.144(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XGviOYr_1796883883 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 10 Dec 2026 14:24:43 +0800
Message-ID: <84bd07f1-e179-4253-bba0-c5209e458f77@linux.alibaba.com>
Date: Thu, 10 Dec 2026 14:24:42 +0800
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
Subject: Re: [PATCH] ocfs2/cluster: clear a removed region's bit in the failed
 region bitmap
To: Nico Schmidt <nico.schmidt@pegaprox.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: mark@fasheh.com, jlbec@evilplan.org, heming.zhao@suse.com,
 ocfs2-devel@lists.linux.dev
References: <20261209171146.3492957-1-nico.schmidt@pegaprox.com>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261209171146.3492957-1-nico.schmidt@pegaprox.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/10/26 1:11 AM, Nico Schmidt wrote:
> In global heartbeat mode o2hb_write_timeout() fences the node once the
> failed regions reach half of the quorum regions.  A region that times
> out gets its bit set in o2hb_failed_region_bitmap, and the bit is
> cleared again only when that region arms its write timeout after a
> successful heartbeat.
> 
> o2hb_heartbeat_group_drop_item() clears the bit of a removed region in
> the region, live and quorum bitmaps, but not in the failed bitmap.  So
> when the admin removes a region whose device has failed, its failed bit
> stays behind: the node counts one failed region more than it runs, and
> the next timeout of any remaining region can fence the node although a
> majority of its regions is alive.  With four regions, one failed and
> then removed, the node runs three regions with failed = 1; one more
> timeout gives failed = 2 against quorum = 3, and it fences.  The stale
> bit also applies to the next region that gets the same region number,
> until that region arms its write timeout.
> 
> Reproduced on v7.4-rc5 with two QEMU nodes, four global heartbeat
> regions and a mounted volume: after the device of one region failed
> (SCSI device state "offline") and that region timed out and was removed
> the way o2cb does it, /sys/kernel/debug/o2hb/failed_regions still listed
> its number with three quorum regions left, and the timeout of a second
> region fenced the node.  With this change failed_regions was empty after
> the removal and the second timeout left failed = 1 of 3, without a
> fence.
> 
> Clear the bit together with the others when the region is dropped, as
> commit ffee223a9af4 ("ocfs2/cluster: Remove dropped region from o2hb
> quorum region bitmap") did for the quorum bitmap.  The analysis, the
> reproduction and this patch were prepared with the help of an AI coding
> assistant (Claude Code).
> 
> Fixes: b1c5ebfbe398 ("ocfs2/cluster: Maintain bitmap of failed regions")
> Cc: stable@vger.kernel.org
> Signed-off-by: Nico Schmidt <nico.schmidt@pegaprox.com>

Looks fine.
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>

> ---
> Tested on v7.4-rc5 in two QEMU guests with four global heartbeat regions
> and a mounted volume, fence_method=panic on the node under test: one
> region's device set to the SCSI "offline" state, its write timeout
> waited for, the region removed with "o2cb remove-heartbeat" plus
> "o2cb.init online" on both nodes, then a second region's device set
> offline. Without the patch failed_regions kept the removed region's
> number (quorum 0 1 2, failed 3) and the second timeout panicked the
> node; with it failed_regions was empty after the removal and the second
> timeout left only region 2 in failed_regions, without a fence. Not
> tested: a new region reusing the number of a removed failed region, real
> multipath or SAN, stable trees (the patch applies to v5.10 through
> v7.3).
> 
> The test was set up and run with Claude Code (an AI coding assistant,
> model Claude Opus 5.5), which also wrote the changelog.
> 
> Best regards,
> Nico
> 
>  fs/ocfs2/cluster/heartbeat.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/fs/ocfs2/cluster/heartbeat.c b/fs/ocfs2/cluster/heartbeat.c
> index 7a18e71b5..77e3dec06 100644
> --- a/fs/ocfs2/cluster/heartbeat.c
> +++ b/fs/ocfs2/cluster/heartbeat.c
> @@ -2262,6 +2262,7 @@ static void o2hb_heartbeat_group_drop_item(struct config_group *group,
>  		if (test_bit(reg->hr_region_num, o2hb_quorum_region_bitmap))
>  			quorum_region = 1;
>  		clear_bit(reg->hr_region_num, o2hb_quorum_region_bitmap);
> +		clear_bit(reg->hr_region_num, o2hb_failed_region_bitmap);
>  		spin_unlock(&o2hb_live_lock);
>  		printk(KERN_NOTICE "o2hb: Heartbeat %s on region %s (%pg)\n",
>  		       ((atomic_read(&reg->hr_steady_iterations) == 0) ?

