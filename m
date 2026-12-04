Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796392442;
	b=MmoNwrz3nAGgEVMQ6PEKwqx5khGhLCzojLbeaUPqEvDvfuMqYoxKFn3xK1GY2irlTHwy
	 tExJ0XARRDz+rfPED8T3reALqL++Xs3oePlAN8R0bpkae1OMdNTcwDcYhRfJNTD/5Rmpm
	 ygD9T8Kkblc56DojoAHRMDGeUUicIVh01d+hYZaydDLKDKq62m1jeGtn59K84toBYFuGE
	 J/JP3jQSrDeQXEUkh647dP/IO10zFmgj//+O3cyvgf1i647RfCKZlEHZysxPQN3U8djL9
	 39+CM+YntP2rQ79XduHLyPWPPpgMM++BYXjetiIyagh892iAd82KUqeBPzdZDWzV4wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=BghEw3BxIva7NcQxDSY7a81tCgFL20buPVS02AseiBo=;
	b=jsebA/Og4uL6mW83Ia8A1ilZDXoUkZLF2+1br/jf4LW8hDQRfrDtzcSeIFBl6YCqaaCO
	 O6giAwLVmp+TpblNQrBKEY7MG36yrT+wSi9Jvra/TxuWQOhyzAwbJnLfV+q3H/ZTsvCwy
	 Blid0XDQUJ3MuDMmMTc6hGUVV0EZL63jKCOi5GYuGXVEVpnY6ju2cNAFcNoLVdTygHGLB
	 ioaHnJXnVfo1wHU2zf457ckk1nHmnJYVa4Zjb0ryZErKelAVrapYUqN8hx98xpVmWtJ0z
	 oGrXSDJSP2nTXewNJ6YQONZ0eti1L29U7dAtRVYuBOXEhaQYy8/g47KDfmifTqDJ6Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=PbjhPrUE;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0BE0606A336
	for <ocfs2-devel@lists.linux.dev>; Fri,  4 Dec 2026 13:54:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0BE0606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=PbjhPrUE
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb995ade6cso532525e9.2
        for <ocfs2-devel@lists.linux.dev>; Fri, 04 Dec 2026 05:54:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796392440; x=1796997240; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BghEw3BxIva7NcQxDSY7a81tCgFL20buPVS02AseiBo=;
        b=PbjhPrUEu1A1PTIDP3bxes5lC2k3PpV4JBqf7Rq9LWzgft4uM249DgkaWJDLA0ah18
         r3vt9oiJR8SDFb03n2ukI1w70sgMdwJ5ozpSN9UzvEnbZQnaf3tkXHNlb2JcOW010/J5
         YQdSgaPlXKG/aPQfxex1NRkdcus1okY5kWvIrEoGIfQBxcYdZCYaZNNWg7kGdhj1E04A
         pmhDAkS8pqz87SMPdNVGNT+iJjMLq1pWYqib2fJpeYaU2/5dhcqpdBuG6OVK3l5667L3
         XVTYew+Udt1shNH/tccza82pSCq8uuJmYNmRV2GoQ+B/N+JlWe6+9gosrfbY8w5VnL6R
         5KcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796392440; x=1796997240;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BghEw3BxIva7NcQxDSY7a81tCgFL20buPVS02AseiBo=;
        b=EjzphUxu7jKaquiZeUGOZf0AJUELTTGUNG+nNIBUR0ygRU2GI7vpX234I02AqyH/Mr
         URHcJpSYYfRzPZhhI8dJzaFxNUwy+mfOYjLvd8hwyxKsRqSEAjAowJFHFW98RXH0sBOR
         PL02pvDIZ7HIjZUpNqajn6tUTMLvQER4PNSzBd7sN+t0asEcVBWqVSCIP/5EQhpmc+mX
         ZE5oV1vx0QghfvvLaFgsB4zIG6w1ijUr7AsaCdmgxKOBV8YNvCRqBiuytyI7VA/SLJEL
         6ycZSIPuLB4S0OW//eDTyBZVHb1QAQ6FlAD2s3OiWk/GqAqyh1tw7ocaEjCOJD4tLQYx
         3+vA==
X-Forwarded-Encrypted: i=1; AL+hErFlZMfZrA/D2+0Kp1UIL05VT/sC7HBcpOhfJUHmFOHGneb+wHWHRs8rFn6YJp6RSNcAjKWdMZcdweXwhQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z/9DfASMapES/ttSYNu8oWY4gs0p58sxCRK5ksa+suILbiCm/hl
	1lg1eBiRRLDaFkZdhsbp4SrE40UXCAum/+Jvojw3h3QdGfUUhI8HZjMcqYO4ApF3NZc=
X-Gm-Gg: AZFdTZfPzuCHvdsvfZB2Zx3ZdAm4GtQ2YipZoikLPV4rfNlGyOG+/lHfVPgPeB1AmPA
	+lrDev9fTKp0noebKKoWG2nvdGtKNIeaLE2w1KFEMyN6olK8oE+JyMOEYWeQtpVOxkh2eHmiEap
	cK0YNbP9frhISW1c8Sp+Aa5Cy7X4LpeDc7vP2d1wRzXUN+zUlpYFs8G2/VblGglFvx9gSFj9LYg
	tx0NCDu/PbtzE4DSCP1YTGRRMFFr6LgC3T+mnme1kU/9pQXytmOhHoRB3UUwoP26gEABsQZtv7i
	YAS5DItKlGJ+KSoy42rFMvuT7HqjEuQuvFN+RBx5CrmPbp9abeNLDB2sMrcE7Qmd87FePXsKeqG
	vY6iBmhw4ByrzxHHUTzSw6JZlYrd5Syw2/18bJE+uyp9Fic0rQViLiuLJA8TxB6DKJAGpXQAlOF
	ZPth84Q+FwP0EhhSrH/kn00Of1agF845pEScV8kMszgDbZLyWDMGNc/GpLMZOkZBITb+NRwR8CZ
	QBxDBmUTjL0hSepHVZ88nrON5uARr/0JUEvO9skcbvNkXlXyFUfZiPxyZrvb2ckk+ET4EGC+Y+p
	5G2z72dZPH9lBmgvWjP0MFo813Fc2FUPmQ==
X-Received: by 2002:a05:600c:621b:b0:4bb:b631:92e3 with SMTP id 5b1f17b1804b1-4bbeb850ed3mr38718965e9.2.1796392440151;
        Fri, 04 Dec 2026 05:54:00 -0800 (PST)
Received: from [10.202.112.30] ([202.127.77.110])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7941c5dsm12392785ad.54.2026.12.04.05.53.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 05:53:59 -0800 (PST)
Message-ID: <f1c990be-4a77-48d7-bb21-f21c1d708f4c@suse.com>
Date: Fri, 4 Dec 2026 21:53:54 +0800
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
Subject: Re: [PATCH v16 01/10] ocfs2: Add new ocfs2_map_blocks() to introduce
 iomap feature
To: Joseph Qi <joseph.qi@linux.alibaba.com>,
 Andrew Morton <akpm@linux-foundation.org>, hch@lst.de
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 ocfs2-devel@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261203124037.4112319-1-joseph.qi@linux.alibaba.com>
 <20261203124037.4112319-2-joseph.qi@linux.alibaba.com>
From: Heming Zhao <heming.zhao@suse.com>
Content-Language: en-US
In-Reply-To: <20261203124037.4112319-2-joseph.qi@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 20:40, Joseph Qi wrote:
> From: Heming Zhao <heming.zhao@suse.com>
> 
> As part of migrating OCFS2 DIO read/write code paths towards the modern
> and performant iomap framework, here introduces ocfs2_map_blocks() to
> replace the legacy, high-overhead buffer_head based block mapping
> routines.
> 
> In addition, OCFS2_MAP_* flags are defined to bridge OCFS2 internal block
> mapping flags with the iomap API requirements.
> 
> Subsequent iomap integration patches will build on this core block mapping
> routine. The implementation draws inspiration from ext4_map_blocks().
> 
> Signed-off-by: Heming Zhao <heming.zhao@suse.com>
> Reviewed-by: Christoph Hellwig <hch@lst.de>
> Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
> ---
>   fs/ocfs2/aops.c  | 70 ++++++++++++++++++++++++++++++++++++++++++++++++
>   fs/ocfs2/aops.h  |  2 ++
>   fs/ocfs2/ocfs2.h | 25 ++++++++++++++++-
>   3 files changed, 96 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/ocfs2/aops.c b/fs/ocfs2/aops.c
> index 4acdbb70882cd..64fcf6eb3d89b 100644
> --- a/fs/ocfs2/aops.c
> +++ b/fs/ocfs2/aops.c
> @@ -126,6 +126,76 @@ static int ocfs2_lock_get_block(struct inode *inode, sector_t iblock,
>   	return ret;
>   }
>   
> +/* ocfs2 never allocates in this function */
> +int ocfs2_map_blocks(struct inode *inode, struct ocfs2_map_block *map,
> +		    int flags)
> +{
> +	int err = 0;
> +	unsigned int ext_flags;
> +	u64 max_blocks = map->len;
> +	u64 p_blkno, count, past_eof;
> +	struct ocfs2_super *osb = OCFS2_SB(inode->i_sb);
> +	int create = flags & OCFS2_GET_BLOCKS_CREATE;
> +
> +	if (OCFS2_I(inode)->ip_flags & OCFS2_INODE_SYSTEM_FILE)
> +		mlog(ML_NOTICE, "map_block on system inode 0x%p (%llu)\n",
> +		     inode, inode->i_ino);
> +
> +	err = ocfs2_extent_map_get_blocks(inode, map->lblk, &p_blkno, &count,
> +					  &ext_flags);
> +	if (err) {
> +		mlog(ML_ERROR, "get_blocks() failed, inode: 0x%p, "
> +		     "block: %llu\n", inode, map->lblk);
> +		goto bail;
> +	}
> +
> +	if (max_blocks < count)
> +		count = max_blocks;
> +
> +	map->pblk = p_blkno;
> +	map->len = count;
> +
> +	/*
> +	 * If we see this on a sparse file system, then a truncate has
> +	 * raced us and removed the cluster. We treat this as a hole
> +	 * and skip setting the iomap flags. The caller will set
> +	 * iomap->type to IOMAP_HOLE.
> +	 */
> +	if (create && map->pblk == 0 && ocfs2_sparse_alloc(osb))
> +		goto bail;
> +
> +	if (p_blkno) {
> +		if (ext_flags & OCFS2_EXT_UNWRITTEN)
> +			map->flags |= OCFS2_MAP_UNWRITTEN;
> +		else
> +			map->flags |= OCFS2_MAP_MAPPED;
> +	}
> +
> +	if (!ocfs2_sparse_alloc(osb)) {
> +		if (map->pblk == 0) {
> +			err = -EIO;
> +			mlog(ML_ERROR,
> +			     "iblock = %llu p_blkno = %llu blkno=(%llu)\n",
> +			     (unsigned long long)map->lblk,
> +			     (unsigned long long)map->pblk,
> +			     (unsigned long long)OCFS2_I(inode)->ip_blkno);
> +			mlog(ML_ERROR, "Size %llu, clusters %u\n",
> +			     (unsigned long long)i_size_read(inode),
> +			     OCFS2_I(inode)->ip_clusters);
> +			dump_stack();
> +			goto bail;
> +		}
> +	}
> +
> +	past_eof = ocfs2_blocks_for_bytes(inode->i_sb, i_size_read(inode));
> +
> +	if (create && (map->lblk >= past_eof))
> +		map->flags |= OCFS2_MAP_NEW;
> +
> +bail:
> +	return err;
> +}
> +
>   int ocfs2_get_block(struct inode *inode, sector_t iblock,
>   		    struct buffer_head *bh_result, int create)
>   {
> diff --git a/fs/ocfs2/aops.h b/fs/ocfs2/aops.h
> index 114efc9111e43..8dd6edd7c1a13 100644
> --- a/fs/ocfs2/aops.h
> +++ b/fs/ocfs2/aops.h
> @@ -42,6 +42,8 @@ int ocfs2_size_fits_inline_data(struct buffer_head *di_bh, u64 new_size);
>   
>   int ocfs2_get_block(struct inode *inode, sector_t iblock,
>   		    struct buffer_head *bh_result, int create);
> +int ocfs2_map_blocks(struct inode *inode, struct ocfs2_map_block *map,
> +		    int flags);
>   /* all ocfs2_dio_end_io()'s fault */
>   #define ocfs2_iocb_is_rw_locked(iocb) \
>   	test_bit(0, (unsigned long *)&iocb->private)
> diff --git a/fs/ocfs2/ocfs2.h b/fs/ocfs2/ocfs2.h
> index 8bee145e48887..0c2674615c3d6 100644
> --- a/fs/ocfs2/ocfs2.h
> +++ b/fs/ocfs2/ocfs2.h
> @@ -515,7 +515,30 @@ struct ocfs2_super
>   	struct ocfs2_filecheck_sysfs_entry osb_fc_ent;
>   };
>   
> -#define OCFS2_SB(sb)	    ((struct ocfs2_super *)(sb)->s_fs_info)
> +/*
> + * Logical to physical block mapping, used by ocfs2_map_blocks()
> + *
> + * This structure is used to pass requests into ocfs2_map_blocks()
> + * as well as to store the information returned by ocfs2_map_blocks().
> + * It takes less room on the stack than a struct buffer_head.
> + */
> +#define OCFS2_MAP_NEW			BIT(BH_New)
> +#define OCFS2_MAP_MAPPED		BIT(BH_Mapped)
> +#define OCFS2_MAP_UNWRITTEN		BIT(BH_Unwritten)
> +#define OCFS2_MAP_FLAGS		(OCFS2_MAP_NEW | OCFS2_MAP_MAPPED |\
> +				 OCFS2_MAP_UNWRITTEN)
> +

sashiko didn't send review result to list/me, so I past them here:
```
Do OCFS2_MAP_NEW, OCFS2_MAP_MAPPED, and OCFS2_MAP_UNWRITTEN need to be
tied to BH_* bit positions?
In ext4, EXT4_MAP_* mirrors BH_* because ext4_update_bh_state() copies
map.m_flags directly into bh->b_state using EXT4_MAP_FLAGS.  Here,
map->flags is never copied to or from bh->b_state, and OCFS2_MAP_FLAGS
has no users anywhere in the series.
Similarly, ocfs2_map_blocks() duplicates the bulk of ocfs2_get_block()
right above it without refactoring ocfs2_get_block() to share the common
mapping logic.
Either share the mapping core between ocfs2_get_block() and
ocfs2_map_blocks(), or define OCFS2_MAP_* with standalone bit positions
and drop OCFS2_MAP_FLAGS.
```

I suggest keeping the current define style. Migrating direct IO to iomap
is the first step, and we should plan to migrate buffered IO later. These
BH_* defines may be useful at that time. If all the IO paths have been
switched to iomap and the BH_* are no longer used, it won't be late to
remove them.

Thanks,
Heming


> +struct ocfs2_map_block {
> +	u64 pblk; /* physical block# */
> +	u64 lblk; /* logical block# */
> +	u64 len;  /* number of block */
> +	unsigned int flags;
> +};
> +
> +/* Flags used by ocfs2_map_blocks() */
> +#define OCFS2_GET_BLOCKS_CREATE	(0x0001)
> +
> +#define OCFS2_SB(sb)	((struct ocfs2_super *)(sb)->s_fs_info)
>   
>   /* Useful typedef for passing around journal access functions */
>   typedef int (*ocfs2_journal_access_func)(handle_t *handle,

