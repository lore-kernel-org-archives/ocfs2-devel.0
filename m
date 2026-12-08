Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737744;
	b=LVmQ3ucoUjgESHxUyXuDUWKjR6iqSVsOLfxVGBzVRWAbiJChkkJOz6JBwy24X+RkfB2A
	 YSVLCEIgy5S3hYHL3JmdUivOO5KvLzlLkcjWmI3HbXHOtkpGDkGGnkN30b9U/2ZydNvGE
	 Fl/O321CvPayyQFaSZeq2QIfgnlsCpTpueqHwrD4chH7axLmd7l8kdlPxd0LZCpq8Y+wn
	 LbpA/89HXgX55FSNi9BX1HOiVXDFuNRtAQkA3KNcQgveKHW2bVOkUzwS1Gbf329/QhFRb
	 BZpJsjPScjpIsyorThfWdevH56IX7fwsnDZ7z8Qwo3Y64IMCVEOnzRx7YZEgbWKZxbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=z0iu4yUv4rtIFZClNj0V39q/efpdILq1i5KnlKpSBoE=;
	b=kbZo8/YU0nSNMCL0xZL1IQgr4yrc3A3epE6pw+r3wRzP7Ftz+/qdmFPlD0HJ5fs8ub5N
	 esij0voAU2ezjaxi2M7fC1tRFJA1rfTXg5SvueyhATFY3Xis8m37OoQAWoNDD2IM3W4HZ
	 O1yWhweCSlG9JKoChCjfvZX4/fGX9uVe0MzzTqmOZfikB34cSm+aaWcMoPBoIcHmmHjR6
	 SVDJOiStHRBNQtMoLFTeZAfo2VLq5aVLoaGtDjcCWKi3u+2uE+NQzhezSv05CFKfxP7Jf
	 D559nqERiyNiQ4KM1DB0qgFgOaFqaMyo///UrJOtk4FRT0p9+GXBObi6hizC4+yPkEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=dnmsKDNO;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A12F606A31D
	for <ocfs2-devel@lists.linux.dev>; Tue,  8 Dec 2026 13:49:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A12F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=dnmsKDNO
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b8791443e0so727177a12.0
        for <ocfs2-devel@lists.linux.dev>; Tue, 08 Dec 2026 05:49:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796737742; x=1797342542; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=z0iu4yUv4rtIFZClNj0V39q/efpdILq1i5KnlKpSBoE=;
        b=dnmsKDNO5T4bA989SnvDXWrEntEMEvFTAb83HJHX5y1rZ269X0pnR0C7D2rIupdlZb
         rnNMvmapMUcvKAIqN1no58EhxH2p9uaXMtsr8ivuUcv3kU8Nvx9xTkd8dAmLTwa46wGJ
         Ti/4ttZg16l9n/1Q6AVM4bjsErg7yB/RHON0rjmnGagvBgcCABsWciMRbcTRtcaxj1R+
         loUvuEApl0nUmXW0TpLjtF83y8mbMVRXsCEK8NQZz8gGJBb2KswqT1ND3TWc8npbfYYH
         DjrhEzgzRMl3SkB+NPCbOol9bitjF99iBVp5CncWZy3l/UvnpiVv4AetGfTB6cysxhA2
         jeDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737742; x=1797342542;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z0iu4yUv4rtIFZClNj0V39q/efpdILq1i5KnlKpSBoE=;
        b=p5suFZDUMGECRduadg1vOKspH1uHx22vjum82YsLCSPsJlti+fedH1+tPIYkSDap9g
         9V0LQwL+Z9SP+s62zqHq+6yatHPUGvSlKTr94QrYNvttTj+2l0y0ktEVG4un+D+2fI0g
         HuEo8IccEvFeprBpOuisd5mRpFcdoBrRRcPzxEGHs/bFQH5scySRJ9W2bhMUAjkB/4lg
         uuTeB5c6QrfXjnsHNwbwQG8xrC4WRV+2/9EiCRtQ5/T/xouyxQEG2y3ApH5iZOThyqWH
         WzD8ookVApIgYOIV2JFrIT7nBGqc/veyYvWAUX/+s2y8840UsFsb9C704axqA8slt1eB
         QWDQ==
X-Gm-Message-State: APuU4Z8Bsfu1fylVI2g7dv5BpPslxCP95MUnjkegE9t8r0coR/wBKJtD
	NTmphOmgqrTh6jCQDNSPnfbgeGoa/s3P0cJ4cNfE2SHJ6tQJmiB/zpYjaCupFbpfbHZSvxOtBwA
	LsapbN+Y=
X-Gm-Gg: AZFdTZdClvT+2N5ANrVL7TGgPb4BWpymKKTAFKjptCGeOXFHLE/Skp1xPwMxRAPR6v4
	jQFvszBm2xs7pszesAz+Tfwo3+fw8G6C9q9gN7sLH//voHj1t6pbQXIUeSukuysYHwl0EhiewI6
	MRwxeBAEMO1YI0mIUJaZ/5edIhaL4DCzOr79dfCjvExjctzwLrzCkWdulXxSTuswUAGak0tfL1s
	/JLlJ8SnHa3WNLT4jUs7ytKPIhzri2+78hJFdojTXIC2JqESIiU/pSmwTqTp+iw7zw2hKjWMpF9
	j8rMNB4//Ft61saR6fBS5Mpx6o1pft0SmavVVMxmfUXq9MOAbslHulkZX9oX8e6klUt7nVVuSVr
	zfux1GpyOD2YTQEznwc2AbhQgpGINmXhqOtetPeppmoz2QuP4VUQ0MbZ7YoYM+XDxpqYb1MZUwI
	R6XtzwpzcZdItg/H2HP+JxcdKiqPZr5bfwt/79DE+qR23StHJHsos8kGWr7kuo++v72Mf+1mkcj
	c+keMjV7Jip3LGTwb6F2qMxZR7d6ez8u8jaT54VoI1drrsspgfg9pEzhPOCLPiSwVSXzgRyS7PL
	2yGzsdh0whDAwQZ5T2tmlcOcPq40ZmOh8Q==
X-Received: by 2002:a17:906:4e92:b0:c52:5b66:ad5f with SMTP id a640c23a62f3a-c52b17df3c0mr761789366b.3.1796737741876;
        Tue, 08 Dec 2026 05:49:01 -0800 (PST)
Received: from [10.202.112.30] ([202.127.77.110])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b79405d5sm69421805ad.47.2026.12.08.05.48.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 05:49:00 -0800 (PST)
Message-ID: <5e2b431d-53e3-487f-9bf3-33b079aefa17@suse.com>
Date: Tue, 8 Dec 2026 21:48:57 +0800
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
Subject: Re: [PATCH] ocfs2: write out the folios zeroed for a direct write
To: Nico Schmidt <nico.schmidt@pegaprox.com>, mark@fasheh.com,
 jlbec@evilplan.org, joseph.qi@linux.alibaba.com
Cc: ocfs2-devel@lists.linux.dev
References: <20261208130948.644482-1-nico.schmidt@pegaprox.com>
From: Heming Zhao <heming.zhao@suse.com>
Content-Language: en-US
In-Reply-To: <20261208130948.644482-1-nico.schmidt@pegaprox.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

The direct IO was migrated from buffer_head to iomap in patch set [1], and
the issue mentioned here was also fixed in patch 9/10 [2].

[1]: https://lore.kernel.org/ocfs2-devel/20261205143959.704982-1-joseph.qi@linux.alibaba.com/
[2]: https://lore.kernel.org/ocfs2-devel/20261205143959.704982-10-joseph.qi@linux.alibaba.com/

Thanks,
Heming

On 12/8/26 21:10, Nico Schmidt wrote:
> An O_DIRECT write that allocates a cluster, or writes into an unwritten
> one, zeroes the part of the cluster it does not cover through the page
> cache: ocfs2_dio_wr_get_block() runs ocfs2_write_begin_nolock() and
> ocfs2_write_end_nolock(), which leave the zeroed folios dirty for
> writeback.  i_size is only updated by ocfs2_dio_end_io_write() once the
> I/O is done.  With a cluster size larger than the page size, the folios
> in front of a write that extends the file therefore lie wholly beyond
> i_size until the write completes.
> 
> If writeback runs in that window, for example the ordered data flush of
> a jbd2 commit forced by an fsync() on the same file system, or an
> fdatasync() of the file itself, mpage_writepages() falls back to
> block_write_full_folio(), which unlocks a folio beyond i_size without
> writing it.  The folio ends up clean while its buffers stay dirty.  This
> has two effects:
> 
> - The zeroes never reach the disk.  When the direct write completes, the
>    cluster is marked written and i_size covers it, so everything that
>    reads the range from disk (O_DIRECT readers, other nodes, any reader
>    after the folio is dropped) gets the old contents of those blocks,
>    such as data of a deleted file.
> 
> - A later O_DIRECT write into the range cannot invalidate the folio,
>    since try_to_free_buffers() fails on the dirty buffers, and falls back
>    to a buffered write.  mark_buffer_dirty() returns early for a buffer
>    that is already dirty, so the folio stays clean, and the
>    filemap_write_and_wait_range() of the fallback writes nothing.  The
>    write returns the full length, but the data is only in the page cache:
>    O_DIRECT readers see the old blocks, and the data is lost once the
>    folio is dropped.
> 
> Write the zeroed buffers out in ocfs2_write_end_nolock() for direct
> writes, while the folios are still locked, and clear the folio dirty flag
> once they are on disk.  All buffers are submitted before waiting on any
> of them.  If the write fails, the mapping fails with -EIO; the cluster
> then stays unwritten and keeps reading as zeroes.  Patch 9/10 of the
> series that moves the ocfs2 direct I/O path to iomap [1] takes the same
> approach there; this does it for the buffer_head path.
> 
> The zero-extend path had the same problem and was fixed by commit
> 6bba4471f0cc ("ocfs2: fix data corruption by fallocate") by updating
> i_size before the folio is unlocked.  That cannot be done here, since
> i_size must not cover a direct write before its data is on disk.
> 
> The problem showed up as corrupted guest data in QEMU disk images
> (qcow2, cache=none) on OCFS2.  It was reproduced on v7.4-rc5 with a local
> mode volume (4K blocks, 1M clusters) and a test program that issues such
> writes while another thread calls fsync() or fdatasync(); the program is
> available on request.  The analysis, the test program and this patch
> were prepared with the help of an AI coding assistant (Claude Code).
> 
> Kernels before v6.14 keep the folios in w_pages and need an adapted
> backport.
> 
> Link: https://lore.kernel.org/r/20261201100724.2909559-10-joseph.qi@linux.alibaba.com [1]
> Fixes: c15471f79506 ("ocfs2: fix sparse file & data ordering issue in direct io")
> Cc: stable@vger.kernel.org # v6.14+
> Signed-off-by: Nico Schmidt <nico.schmidt@pegaprox.com>
> ---
>   fs/ocfs2/aops.c | 69 +++++++++++++++++++++++++++++++++++++++++++++++++
>   1 file changed, 69 insertions(+)
> 
> diff --git a/fs/ocfs2/aops.c b/fs/ocfs2/aops.c
> index 4acdbb708..3883f46bb 100644
> --- a/fs/ocfs2/aops.c
> +++ b/fs/ocfs2/aops.c
> @@ -1924,6 +1924,65 @@ static void ocfs2_write_end_inline(struct inode *inode, loff_t pos,
>   	     le16_to_cpu(di->i_dyn_features));
>   }
>   
> +/*
> + * A direct write into a new or unwritten cluster zeroes the part of the
> + * cluster it does not cover through the page cache, while i_size is only
> + * updated in ocfs2_dio_end_io_write().  Writeback that runs before that
> + * skips the folios lying beyond i_size: such a folio is cleaned without
> + * being written and its buffers stay dirty.  The zeroes never reach the
> + * disk, the cluster exposes its old blocks once it is marked written, and
> + * a later direct write cannot invalidate the folio and falls back to a
> + * buffered write that does not reach the disk either.
> + *
> + * Write the zeroed buffers out while the folios are still locked.
> + */
> +static int ocfs2_dio_write_zeroed_folios(struct ocfs2_write_ctxt *wc)
> +{
> +	struct buffer_head *head, *bh;
> +	int i, ret = 0;
> +
> +	/* Start all writes before waiting, a cluster may span many folios. */
> +	for (i = 0; i < wc->w_num_folios; i++) {
> +		if (!wc->w_folios[i])
> +			continue;
> +		head = folio_buffers(wc->w_folios[i]);
> +		if (!head)
> +			continue;
> +
> +		bh = head;
> +		do {
> +			clear_buffer_write_io_error(bh);
> +			write_dirty_buffer(bh, REQ_SYNC);
> +			bh = bh->b_this_page;
> +		} while (bh != head);
> +	}
> +
> +	for (i = 0; i < wc->w_num_folios; i++) {
> +		bool failed = false;
> +
> +		if (!wc->w_folios[i])
> +			continue;
> +		head = folio_buffers(wc->w_folios[i]);
> +		if (!head)
> +			continue;
> +
> +		bh = head;
> +		do {
> +			wait_on_buffer(bh);
> +			if (buffer_write_io_error(bh))
> +				failed = true;
> +			bh = bh->b_this_page;
> +		} while (bh != head);
> +
> +		if (failed)
> +			ret = -EIO;
> +		else
> +			folio_clear_dirty_for_io(wc->w_folios[i]);
> +	}
> +
> +	return ret;
> +}
> +
>   int ocfs2_write_end_nolock(struct address_space *mapping, loff_t pos,
>   		unsigned len, unsigned copied, void *fsdata)
>   {
> @@ -2012,6 +2071,14 @@ int ocfs2_write_end_nolock(struct address_space *mapping, loff_t pos,
>   		}
>   	}
>   
> +	if (wc->w_type == OCFS2_WRITE_DIRECT) {
> +		ret = ocfs2_dio_write_zeroed_folios(wc);
> +		if (ret) {
> +			mlog_errno(ret);
> +			copied = ret;
> +		}
> +	}
> +
>   out_write_size:
>   	/* Direct io do not update i_size here. */
>   	if (wc->w_type != OCFS2_WRITE_DIRECT) {
> @@ -2253,6 +2320,8 @@ static int ocfs2_dio_wr_get_block(struct inode *inode, sector_t iblock,
>   	}
>   
>   	ret = ocfs2_write_end_nolock(inode->i_mapping, pos, len, len, wc);
> +	if (ret < 0)
> +		goto unlock;
>   	BUG_ON(ret != len);
>   	ret = 0;
>   unlock:

