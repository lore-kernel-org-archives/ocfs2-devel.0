Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796882792;
	b=T/OX08lUB8Wq5KB7WDXHhc07Gmmumd3wLFqH1fEsxYzqA8jbfblA+V4tLLpsrAMjC6st
	 Pv/rogI328WCLHcQ1Wo5VVYnFuAleJ2Ga9xcbCKdZDQxURBW823KuqAj19O/fnbuloSOd
	 2Kz8Mw6he0PecSucrsWSXQc/5dx+fpbZ69OdM2l8x3aSDdyt1jmX1T1IpvwNoO80FjFsi
	 QTv6sZ98m2OG3IsPyEdU8dQZyyNZXRQpSnThb9xTJQ36jSR76AXsUgiGqWBPOBf09hWfA
	 fzr7gnL7oCYfmZ0aFFNM3vEZb/nIsaayVxfgCjA/ccUaVeeTSwA0Xs3lfOKrXJ6aGwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882792;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=fSAs/LgTsasLVPeSFlwAiGJ702NJDyhZ7+uSaHV8uBA=;
	b=QF7myd/rbQLrax4cAEKKiJ0iUzqVcL9X/YXgbR0z0kFtXzGhavo+QOKXH6DXQZfcXUNT
	 cbCaDZ8b5L9mx1f2H2OOCeM6XjVKNSFb51onx0gCMNlbi9zwS/S0UPTd8GV5pERaxbnOk
	 2JYGLcYnYHQMPxGf+fsFE8jIgEa3xk4zRDG+0A+Ayx+JANydmw9TTnUE4pMDS60ACqfoX
	 Qb4G8Fa8aOjSVLY+YCmj+cJzX4OCQlqyKuhaIKVqB0RQDQCVrUa+SWCDJmtPqIGEfZxzI
	 sqdSdraC3LKO8zf2ezZpfuANJPSJlcXvyII0fb99kdJkzFM4kNcVIEqrXKgTXe2l1fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=qPi8IA4t;
	arc=none smtp.remote-ip=115.124.30.124
Received: from out30-124.freemail.mail.aliyun.com (out30-124.freemail.mail.aliyun.com [115.124.30.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DD89606A31A
	for <ocfs2-devel@lists.linux.dev>; Thu, 10 Dec 2026 06:06:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DD89606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=qPi8IA4t
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796882788; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=fSAs/LgTsasLVPeSFlwAiGJ702NJDyhZ7+uSaHV8uBA=;
	b=qPi8IA4tpWK7Up9+vCrwdxRIaodHLuDaapjNVCRzHY25qxr2o+kVPvUg7gH1WfCHh+NuFmoKY1Lj46MrsHw+h6oflGLfXPE0CP69oBnQmnqLUxNanZIY3mggYBKvxkpFC4CGWMORNNyF+RzZ9PIn+2v7U7a5uPRNS8SkjVY5shc=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R471e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XGvlCMs_1796882786;
Received: from 30.221.145.144(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XGvlCMs_1796882786 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 10 Dec 2026 14:06:27 +0800
Message-ID: <67ed5706-9ccf-438b-bf12-597ef850ee57@linux.alibaba.com>
Date: Thu, 10 Dec 2026 14:06:26 +0800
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
Subject: Re: [PATCH] ocfs2: respect the destination layout when remapping
 inline data
To: anhnh.4work@gmail.com, Andrew Morton <akpm@linux-foundation.org>
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 Heming Zhao <heming.zhao@suse.com>, "Darrick J. Wong" <djwong@kernel.org>,
 ocfs2-devel@lists.linux.dev, stable@vger.kernel.org
References: <20261206-kbug-l1981-v1-1-88598e038644@gmail.com>
From: Joseph Qi <joseph.qi@linux.alibaba.com>
In-Reply-To: <20261206-kbug-l1981-v1-1-88598e038644@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/7/26 11:39 AM, Anh Nguyen Hoang via B4 Relay wrote:
> From: Anh Nguyen Hoang <anhnh.4work@gmail.com>
> 
> A whole-file remap from an inline-data file calls
> ocfs2_duplicate_inline_data() on the existing destination. That helper
> is meant for a new reflink target. It sets id_count to the source's
> value and copies id_count bytes. If the destination has inline xattrs
> and the source has none, the destination loses them and is left with an
> id_count above its limit. If the destination has allocated clusters,
> its extent list is overwritten.
> 
> On a default mkfs.ocfs2 volume, a plain cp of a 12-byte file into a
> directory with a default ACL succeeds. After a remount, the copy fails
> validation and the volume goes read-only:
> 
>   Invalid dinode #17944: inline data id_count 3896 exceeds max 3640
> 
> Copy only i_size bytes and keep the destination's id_count. If the
> destination is not inline-data and has no clusters, make it inline
> first. If the data does not fit or the destination has clusters, return
> -EOPNOTSUPP and do not log it as an error.
> 
> Found by a static analysis tool.
> 
> Fixes: 29ac8e856cb3 ("ocfs2: implement the VFS clone_range, copy_range, and dedupe_range features")
> Cc: stable@vger.kernel.org
> Signed-off-by: Anh Nguyen Hoang <anhnh.4work@gmail.com>

Looks fine.
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>

> ---
> Tested in QEMU on 292ac9b693fa (x86_64 defconfig + CONFIG_OCFS2_FS=y),
> "mkfs.ocfs2 -M local" with default features and mount options, as uid
> 1000, cp from coreutils 9.4.
> 
> Before: the case above. Also: a clone over a file with a user xattr
> drops the xattr; a 3800-byte source puts file data in the xattr header;
> a clone over a 3-byte file that has a cluster leaks the cluster. Each
> ends with the volume read-only.
> 
> After: xattrs and ACLs are kept and fsck.ocfs2 -fn is clean. If the data
> does not fit or the destination has clusters, the clone gets -EOPNOTSUPP
> and plain cp falls back to a normal copy. Clones with no xattrs, onto a
> truncated file and onto a hole-only file still work.
> 
> This patch was drafted with AI assistance (Claude, claude-fable-5-2).
> 
> Testing:
> - Compile-tested on x86_64 (allmodconfig, W=1): fs/ocfs2/file.o
>   fs/ocfs2/refcounttree.o; no new warnings.
> - checkpatch.pl --strict: no errors or warnings.
> ---
>  fs/ocfs2/file.c         |  3 ++-
>  fs/ocfs2/refcounttree.c | 52 +++++++++++++++++++++++++++++++++++++++++++++++--
>  2 files changed, 52 insertions(+), 3 deletions(-)
> 
> diff --git a/fs/ocfs2/file.c b/fs/ocfs2/file.c
> index 82c88fa8e98f..698aace25987 100644
> --- a/fs/ocfs2/file.c
> +++ b/fs/ocfs2/file.c
> @@ -2792,7 +2792,8 @@ static loff_t ocfs2_remap_file_range(struct file *file_in, loff_t pos_in,
>  		up_write(&OCFS2_I(inode_out)->ip_alloc_sem);
>  	if (remapped < 0) {
>  		ret = remapped;
> -		mlog_errno(ret);
> +		if (ret != -EOPNOTSUPP)
> +			mlog_errno(ret);
>  		goto out_unlock;
>  	}
>  
> diff --git a/fs/ocfs2/refcounttree.c b/fs/ocfs2/refcounttree.c
> index 4f13b5a6faa7..385b3522f62e 100644
> --- a/fs/ocfs2/refcounttree.c
> +++ b/fs/ocfs2/refcounttree.c
> @@ -4654,6 +4654,54 @@ static loff_t ocfs2_reflink_remap_extent(struct inode *s_inode,
>  	return remapped_bytes > 0 ? remapped_bytes : ret;
>  }
>  
> +/* Copy inline data to t_inode, which keeps its own layout. */
> +static int ocfs2_remap_inline_data(struct buffer_head *s_bh,
> +				   struct inode *t_inode,
> +				   struct buffer_head *t_bh,
> +				   loff_t len)
> +{
> +	int ret;
> +	handle_t *handle;
> +	struct ocfs2_super *osb = OCFS2_SB(t_inode->i_sb);
> +	struct ocfs2_inode_info *t_oi = OCFS2_I(t_inode);
> +	struct ocfs2_dinode *s_di = (struct ocfs2_dinode *)s_bh->b_data;
> +	struct ocfs2_dinode *t_di = (struct ocfs2_dinode *)t_bh->b_data;
> +	bool t_inline = t_oi->ip_dyn_features & OCFS2_INLINE_DATA_FL;
> +
> +	if (t_inline) {
> +		if (len > le16_to_cpu(t_di->id2.i_data.id_count))
> +			return -EOPNOTSUPP;
> +	} else if (t_oi->ip_clusters != 0 ||
> +		   len > ocfs2_max_inline_data_with_xattr(t_inode->i_sb, t_di)) {
> +		return -EOPNOTSUPP;
> +	}
> +
> +	handle = ocfs2_start_trans(osb, OCFS2_INODE_UPDATE_CREDITS);
> +	if (IS_ERR(handle)) {
> +		ret = PTR_ERR(handle);
> +		mlog_errno(ret);
> +		goto out;
> +	}
> +
> +	ret = ocfs2_journal_access_di(handle, INODE_CACHE(t_inode), t_bh,
> +				      OCFS2_JOURNAL_ACCESS_WRITE);
> +	if (ret) {
> +		mlog_errno(ret);
> +		goto out_commit;
> +	}
> +
> +	if (!t_inline)
> +		ocfs2_set_inode_data_inline(t_inode, t_di);
> +	memcpy(t_di->id2.i_data.id_data, s_di->id2.i_data.id_data, len);
> +
> +	ocfs2_journal_dirty(handle, t_bh);
> +
> +out_commit:
> +	ocfs2_commit_trans(osb, handle);
> +out:
> +	return ret;
> +}
> +
>  /* Set up refcount tree and remap s_inode to t_inode. */
>  loff_t ocfs2_reflink_remap_blocks(struct inode *s_inode,
>  				  struct buffer_head *s_bh,
> @@ -4681,8 +4729,8 @@ loff_t ocfs2_reflink_remap_blocks(struct inode *s_inode,
>  	if (pos_in == pos_out && pos_in == 0 && len == i_size_read(s_inode) &&
>  	    i_size_read(t_inode) <= len &&
>  	    (OCFS2_I(s_inode)->ip_dyn_features & OCFS2_INLINE_DATA_FL)) {
> -		ret = ocfs2_duplicate_inline_data(s_inode, s_bh, t_inode, t_bh);
> -		if (ret)
> +		ret = ocfs2_remap_inline_data(s_bh, t_inode, t_bh, len);
> +		if (ret && ret != -EOPNOTSUPP)
>  			mlog_errno(ret);
>  		goto out;
>  	}
> 
> ---
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> change-id: 20261206-kbug-l1981-acc5820384f1
> 
> Best regards,
> --  
> Anh Nguyen Hoang <anhnh.4work@gmail.com>
> 

