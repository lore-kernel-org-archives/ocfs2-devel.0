Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795963802;
	b=Ig32beVq4YC/fEJqirhTZ4pQV17XJu/1p90BlK671sfOMPWFHBxp9pgA0APlcUGOw7b3
	 6UzuZbt3b+pREZPsD4Ra98t41v7IkJqdgSU5dvr3lkNCPrbnS46vLzUtAOV4LoQMkDt/i
	 3jgPtQWwh+/xvrgzNtoSbwuklkJ+/KJZxV9HBP17EMn4Vdq0lgd8qMXz45RcMKJ/PjBRX
	 Nn2+6T2xjBS2PymdHHqZJcaDy2txbnakVlK53KdmYxjkp2yZzXQ1x8GPmFxriT9w28fnJ
	 pI+x50FUFAXI9ZlRES6jWyoJ/aRofYAnkCR0uRBNmZJ969ARgWVIvE+n8fRAPgZRCnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795963802;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=2kDFux3Xuk3dyJwm5cpxcRgnMfePWCKa7264GsnK2M0=;
	b=oGANKJjhO0HE2aURSMFJZrHGbIfdMDXuWvpsfBMYMwsud60VILdtkiRENMva7niDL6DK
	 T9cMF6RMdFF1kpmAc6jukEu/mXZG8vyTJan2ojPz4Rd+Ree/5F5DZRJ+yLAsmCMMsGKyj
	 5MTb8ETkIDue3oCHfT5egNsvb14FrCHpNBtz/CKIgSZvTIEcAaAZkT53W6vxzaJ+T1dF/
	 X1Eqe+gG5Zo3fsSrXfXYKCK8jJ4VN6p/eEcDyDHL3oeES+fXZHQhHOyYf4fGG0GFH39i+
	 dEqBFD/sRMc8N4gfRuBIAqI2F9+Cd1z55D6Qgd30lpx0IIIY7xXoBKkzKABU3gML25Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=sZJS2YnJ;
	arc=none smtp.remote-ip=115.124.30.131
Received: from out30-131.freemail.mail.aliyun.com (out30-131.freemail.mail.aliyun.com [115.124.30.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E09C606A31C
	for <ocfs2-devel@lists.linux.dev>; Sun, 29 Nov 2026 14:50:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E09C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=sZJS2YnJ
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1795963792; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=2kDFux3Xuk3dyJwm5cpxcRgnMfePWCKa7264GsnK2M0=;
	b=sZJS2YnJi0VXgI52mvV3xpmNU4ANjjm90FRlSXqr2v1RKUaW1Cl/3J+A1CMtKTyDZQXY4zaj9wqbGWf+31mZH6igei0dICQMoVSxjoSDXEU43uhoIkGfvZLy9ZlwWh9LKiMn0JtgVMxH1HjTVa0Zs0b1iZ9Tfh7jYO+FsxlS/3c=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R161e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=6;SR=0;TI=SMTPD_---0XFcurWL_1795963790;
Received: from 30.180.33.101(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XFcurWL_1795963790 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sun, 29 Nov 2026 22:49:51 +0800
Message-ID: <870043d1-3763-4c57-affb-d6f32cd3f7fc@linux.alibaba.com>
Date: Sun, 29 Nov 2026 22:49:50 +0800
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
Subject: Re: [RFC PATCH v12.1 0/3] migrate ocfs2 DIO from buffer_head to iomap
To: Heming Zhao <heming.zhao@suse.com>
Cc: mark@fasheh.com, jlbec@evilplan.org, hch@lst.de,
 ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261127033313.9169-1-heming.zhao@suse.com>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261127033313.9169-1-heming.zhao@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

I have a new local version based on this series, which splits write
conversion into several patches, as well as some more fixes.

Will send out once the tests are done.

Thanks,
Joseph


On 11/27/26 11:33 AM, Heming Zhao wrote:
> This patch set migrates ocfs2 Direct I/O (DIO) from buffer_head mode
> to iomap mode. It is based on commit aebb72744764 (v7.4-rc3), and
> also incorporates Joseph's code and ideas.
> 
> v12.1 changelog:
> patch 1/3: no change
> 
> patch 2/3:
>  - patch [2/3]: add "Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>".
>    Joseph already gave his reviewed-by on v10.
> 
> patch 3/3:
> 
> sashiko: [High] ocfs2: missing fsync tid and i_blocks update in ocfs2_dio_end_io_write()
> fix: updating oi->i_sync_tid, oi->i_datasync_tid in ocfs2_write_end_nolock()
>      and ocfs2_dio_end_io_write()
> 
> sashiko: [High] ocfs2: ocfs2_dio_cleanup_range() fails on zeroed folios past i_size
> fix: rewrite the clean dirty pages api ocfs2_dio_cleanup_range(). Add a new
>      function ocfs2_write_range_buffers() which directly syncs dirty buffer
>      head. the previous code in v12 used filemap_write_and_wait_range() which
>      only clears folio dirty flag but leaves BH_Dirty set on the buffer_heads.
>  
> sashiko: [High] ocfs2: missing IOMAP_F_DIRTY in ocfs2_iomap_begin() for
>          uncommitted metadata
> fix: set IOMAP_F_DIRTY when oi->i_datasync_tid changes in ocfs2_iomap_begin.
>      without this change, the uncommitted metadata changes will be skipped 
>      in the iomap path.
> 
> sashiko: [Medium] ocfs2: overestimated metadata reservation in 
>         ocfs2_write_begin_nolock() for DIO
> fix: refactory ocfs2_lock_allocators(), change parameter extents_to_split to
>      max_recs_needed. this change fits for the new iomap direct write path
> 
> sashiko: [Medium] ocfs2: per-cluster multi-MB allocation thrashing on ENOSPC in
>          ocfs2_dio_wr_map_blocks()
> fix: remove retry logic in ocfs2_dio_wr_map_blocks() when ocfs2_write_begin_nolock()
>      returns -ENOSPC. This retry logic is ineffective when the disk space is
>      exhausted, as it only works if another process releases space while -ENOSPC
>      occurs.
> 
> sashiko: [Medium] ocfs2: stale inode state after lock drop in ocfs2_dio_upgrade_rw_lock()
> fix: remove ocfs2_dio_upgrade_rw_lock() and its calling logic. After this removal,
>      the rw_lock behavior is the same as before this patch set.
> 
> 
> 
> --------------
> # test report
> 
> This patch set has been tested on 7.4-rc3 kernel
> 
> ## ltp
> 
> runltp -f dio -d /mnt/ocfs2/
> 
> results: passed
> 
> 
> ## xfstests
> 
> ./check -g quick -T -b -s ocfs2 -e generic/081 \
> -e generic/266 -e generic/272 -e generic/281 \
> -e generic/338 -e generic/347 -e generic/361 \
> -e generic/628 -e generic/629 -e generic/648 -e generic/650 
> 
> OCFS2_MKFS_LOCAL_OPT="-b 2K -C 8K --fs-features=local --fs-feature-level=max-features"
> Failures: generic/003 generic/056 generic/075 generic/091 generic/094
> generic/112 generic/177 generic/211 generic/225 generic/263 generic/321
> generic/322 generic/329 generic/331 generic/370 generic/376 generic/424
> generic/448 generic/467 generic/477 generic/481 generic/498 generic/510
> generic/512 generic/513 generic/534 generic/537 generic/552 generic/557
> generic/563 generic/564 generic/578 generic/588 generic/607 generic/620
> generic/630 generic/755 generic/759 generic/760 generic/771 generic/777
> generic/779 generic/784 ocfs2/001
> Failed 44 of 632 tests
> 
> ## fio
> 
> no test
> 
> -------------
> patchset history
> 
> v1 patch set:
> https://lore.kernel.org/ocfs2-devel/20260724052559.15409-1-heming.zhao@suse.com/
> v2 patch set:
> https://lore.kernel.org/ocfs2-devel/20260727061802.18485-1-heming.zhao@suse.com/
> v3 patch set:
> https://lore.kernel.org/ocfs2-devel/20261018143319.22329-1-heming.zhao@suse.com/
> v3 sashiko review:
> https://sashiko.dev/#/patchset/20261018143319.22329-1-heming.zhao%40suse.com
> v4 patch set:
> https://lore.kernel.org/ocfs2-devel/20261103135605.22943-1-heming.zhao@suse.com/
> v4 sashiko review:
> https://sashiko.dev/#/patchset/20261103135605.22943-1-heming.zhao%40suse.com
> v5 patch set:
> https://lore.kernel.org/ocfs2-devel/20261105071930.16399-1-heming.zhao@suse.com/
> v5 sashiko review:
> https://sashiko.dev/#/patchset/20261105071930.16399-1-heming.zhao%40suse.com
> v6 patch set:
> https://lore.kernel.org/ocfs2-devel/20261115154013.9379-1-heming.zhao@suse.com/
> v6 sashiko review:
> https://sashiko.dev/#/patchset/20261115154013.9379-1-heming.zhao%40suse.com
> v7 patch set:
> https://lore.kernel.org/ocfs2-devel/20261118002050.9019-1-heming.zhao@suse.com/
> v7 sashiko review:
> - https://sashiko.dev/#/patchset/20261117150053.18417-1-heming.zhao%40suse.com
> - https://sashiko.dev/#/patchset/20261118002050.9019-1-heming.zhao%40suse.com
> v8 patch set:
> https://lore.kernel.org/ocfs2-devel/20261119064029.11910-1-heming.zhao@suse.com/
> v8 sashiko review:
> https://sashiko.dev/#/patchset/20261119064029.11910-1-heming.zhao%40suse.com
> v9 patch set:
> https://lore.kernel.org/ocfs2-devel/20261120060014.12087-1-heming.zhao@suse.com/
> v9 sashiko review:
> https://sashiko.dev/#/patchset/20261120060014.12087-1-heming.zhao%40suse.com
> v10 patch set:
> https://lore.kernel.org/ocfs2-devel/20261124045501.10281-1-heming.zhao@suse.com/
> v10 sashiko review:
> https://sashiko.dev/#/patchset/20261124045501.10281-1-heming.zhao%40suse.com
> v11 patch set:
> https://lore.kernel.org/ocfs2-devel/20261124152623.7838-1-heming.zhao@suse.com/
> v11 sashiko review:
> https://sashiko.dev/#/patchset/20261124152623.7838-1-heming.zhao%40suse.com
> v12 patch set:
> https://lore.kernel.org/ocfs2-devel/20261125154626.22335-1-heming.zhao@suse.com/
> v12 sashiko review:
> https://sashiko.dev/#/patchset/20261125154626.22335-1-heming.zhao%40suse.com 
> 
> -------------------
> Heming Zhao (3):
>   ocfs2: Add new ocfs2_map_blocks() to introduce iomap feature
>   ocfs2: switch DIO read path from buffer_head to iomap
>   ocfs2: switch dio write path from buffer_head to iomap
> 
>  fs/ocfs2/Kconfig        |    2 +-
>  fs/ocfs2/aops.c         | 1950 +++++++++++++++++++++++++++++++--------
>  fs/ocfs2/aops.h         |   43 +-
>  fs/ocfs2/extent_map.c   |   34 +-
>  fs/ocfs2/extent_map.h   |    3 +
>  fs/ocfs2/file.c         |  294 +++++-
>  fs/ocfs2/inode.h        |    9 +
>  fs/ocfs2/mmap.c         |    2 +-
>  fs/ocfs2/ocfs2.h        |   25 +-
>  fs/ocfs2/refcounttree.c |    2 +
>  fs/ocfs2/suballoc.c     |   50 +-
>  fs/ocfs2/suballoc.h     |    5 +
>  fs/ocfs2/super.c        |    3 +
>  13 files changed, 1976 insertions(+), 446 deletions(-)
> 

