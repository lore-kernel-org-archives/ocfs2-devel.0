Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797814801;
	b=NDFgooFSSyec5G6AN3K+DFUFCQutQ7Zl3Zfhx+P102uCFG/XB/vPxoW2gXutuH+/IoCK
	 PRw2Zlxgq/XBsyM2tR2fDPv2sla6Uq9rcb3OSfKhKRcPEaguNNfV+Y8pMQCqt6LngLaG6
	 7oaKr40p+wyGObWe/+FfxdZ3L6miCXHTm05nxIxPFsQVtzxkL7s6Zey9ejYIN6RNRppAD
	 rrlMWfqNPaw62YlLMe8A9v3ElHJDfRn8Ghh6Y9EqqR9Scd41TDMcEQRqN522R6Nggapp5
	 wFHpUg1jTETg4nRc/DjJyMsGzD7BYj7eRjkgZLNP74+6ZE9A/IK00OehlSEEGTvERKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797814801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=EX5hy82LkKYD2ijZWDPH3hz4oBvkGjxWm3xRjj6EFn4=;
	b=SN/bU9MAJubGWGcQ4uRA6C7GCN2G609AX8WReoEWhu0FDAbjODSJph/umckNXysYRyWR
	 vEc+zP0lKxe2/OHiAtR33aMGYl+Drdp44FI7J0b2OHTeuNtmIEbf9RF+nvplHs2b7y8oU
	 yU5pZ4tDcVWsBTAosw8Rx8F6zSVkmArIKoUQSOPyDtVuR7owEBawi79U8GAVDqg2yEWdg
	 MYL5NftYPL48V108ywRVerQ7YsM4d3xwE6EfFGOLZdUnza7T5XCWb9Ch4+cHDnNXSLeyc
	 G6SukHK5avMe9DHydhGW3JL4TZywY2BnB1pKGsEgC6DcU7s5Gkg1tUfBvnj3jdpIV1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=VKJKAPaI;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 399BB606A31A
	for <ocfs2-devel@lists.linux.dev>; Mon, 21 Dec 2026 01:00:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 399BB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=VKJKAPaI
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4efa726c156so80358f8f.0
        for <ocfs2-devel@lists.linux.dev>; Sun, 20 Dec 2026 17:00:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797814798; x=1798419598; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EX5hy82LkKYD2ijZWDPH3hz4oBvkGjxWm3xRjj6EFn4=;
        b=VKJKAPaIIAeKYUwj5qdRUXg0FD8BOt5JpUl8uX3vgjG/brL8G6HKyL6lCAnPrzv0nq
         jV/RbJ+zXnCZrCcwN7xzDVyibeeVAyXZYJSrBHrq+/lIiHMNnmjvR5v+sjExVT/QMMBT
         mNDEdsVAlMXKhwxgUvWxCTHf2DqPmC01jpJEf0x90zCgS2GBC4zF5/E/+nb9DpsIc3Bh
         Xw3BWbTrfC27ReuUepj1Lpb3doweJyZ8Rweua401BgHQrNRXaEvBZQfTTxCCSU+qxBhN
         ZeHE5luyPasfbM/ranlQYY4s+zTokcZT8hHQDPkpJ9aajLHc/+VD1/2dvgi/dMhO5tkN
         NVnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797814798; x=1798419598;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EX5hy82LkKYD2ijZWDPH3hz4oBvkGjxWm3xRjj6EFn4=;
        b=rl6mQwH9td8PQUja+nyu8v/UDA4OVzeHFbLeXYSc1DmfYJ/AC144MLgHgIPcbzffrB
         c4dX43rqYfaa9GUFnX9MTLOx8W6ivN2/GQYA8pw12X+dbfc5LRjdrrYD0y3BUP3bZHEj
         sY82Ks8PGiccOMXmkIEt2s0l2YeoS+WHh7W5zSW3iDNAXvRyqYU3OesD0yXzTQnDgo0x
         9S/UB7ZpbcYySDu5EeQZ/0flE5omgl4yY+LE+HL4q9nzA4GkpBCXzN9qI+FjtuUATTZV
         dhjaPnBsYK6L/5cE+WX0olHipHXQxv/TS6hzZHVlx5LvAz4QmGwGkSwmoprySDsuAwr8
         db1g==
X-Gm-Message-State: AB4q+uFwME0ii3tV6KuItbvNp7pAhoFghiXDmvruBLKWc9vY/0gs1ygW
	Z8ZcmK/c/wzzkrPOpfbhNRDlayUXZ745G97ocKBKrXLBPf7MgbpELnyJMgFDg6kA5E0=
X-Gm-Gg: AZFdTZcLj6RtcIQ2lMgJ91yrj3ZaSge7VdMGHML4ctlgAz0VqbrUM9QDiasDuXEFBqy
	QN5Ld+wOAhan6Hl7a8DcgTB/3BTSu7WDzQ7WkVxi4lgJSr1rJzkYgK4FUWVql6CmrOcaLWrq2h5
	52TQIif8FVgGxi5G12tkntVSq8WcEZgOMe7haua4stNuWn58DUAG3//K6BVwFCquwEzz3okobAr
	ceV2BXtTS2ALKNPXSBn7a0aPmJ2uwEPIc5u9Y2C4HchN2JmGgqXXgWPH99qYUvJLRO/9EZT4Im3
	A06vyu6oH/aJ5UE8MP+ZKLG06pcIyRBJcCDvNJSGvdM675RDyO5gjauHCRr02PXXHZlkfwFgyER
	HP3ULGr3DMPgao4sdkJ0vSG82+wdgoIXI/n7Ccv5hBQOdwu3ihPStd44mvLHuM90Jul4akMrZlx
	nAciOtHKE12Rm5QWAf8q1+6qt5+Qm7bBOHHbhWJW0TFdRwe43RJ3yve+XcKGAPhQe1rPgJJX9fC
	QNmtKGPpUkzFAy12Evs1MPmC3LSt2FIc34bZjASLI7zBKuuoz/H3Fd9+jgmSyHyU/gJZ+b91qpP
	r6OVLhsyjroDuH34VZb2YFNGU7Xm26YgTVwk9SQUaBdH5Cu4f+ZyAqgC
X-Received: by 2002:a05:600d:82c6:b0:4bd:bc2e:8baf with SMTP id 5b1f17b1804b1-4bdbc3dd068mr44772025e9.2.1797814798616;
        Sun, 20 Dec 2026 16:59:58 -0800 (PST)
Received: from [10.202.112.30] ([202.127.77.110])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f59abee659sm28385895ad.46.2026.12.20.16.59.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 16:59:57 -0800 (PST)
Message-ID: <8cf2462f-7c18-4608-8827-58b2d6881653@suse.com>
Date: Mon, 21 Dec 2026 08:59:52 +0800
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
Subject: Re: [PATCH] ocfs2: fix unlock of unheld dir lock in ocfs2_symlink()
 error path
To: Luyao Bai <bailuyao1997@gmail.com>, Mark Fasheh <mark@fasheh.com>,
 Joel Becker <jlbec@evilplan.org>, Joseph Qi <joseph.qi@linux.alibaba.com>,
 Jan Kara <jack@suse.com>, Junxiao Bi <junxiao.bi@oracle.com>
Cc: ocfs2-devel@lists.linux.dev, Andrew Morton <akpm@linux-foundation.org>,
 linux-kernel@vger.kernel.org
References: <20261220165959.3834244-1-bailuyao1997@gmail.com>
From: Heming Zhao <heming.zhao@suse.com>
Content-Language: en-US
In-Reply-To: <20261220165959.3834244-1-bailuyao1997@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/21/26 00:59, Luyao Bai wrote:
> When dquot_initialize(dir) fails, ocfs2_symlink() jumps to bail. The
> bail path always calls ocfs2_inode_unlock(dir, 1), but the parent
> directory cluster lock is only taken later with ocfs2_inode_lock().
> 
> On a cluster mount this drops an EX holder that was never taken: it
> hits BUG_ON(!lockres->l_ex_holders) in ocfs2_dec_holders(), or, if
> another task holds the lock, steals its holder count.
> 
> Return the error directly, as ocfs2_mknod(), ocfs2_link() and
> ocfs2_unlink() do for the same failure, and as ocfs2_symlink() itself
> does when taking the lock fails.
> 
> This was found with an experimental script that looks for error gotos
> whose cleanup chain releases something the function has not acquired
> yet. We wrote it for a research project that turns review feedback on
> earlier kernel patches into search rules. The hit was then checked by an
> AI code review agent, and I confirmed it by reading the code.
> 
> The bug was then reproduced in a QEMU guest on
> v7.4-rc7-58-gdb76e4b3b62c: an ocfs2 volume with usrquota and grpquota on
> a one-node o2cb cluster, and symlink(2) in a directory whose owner has
> no quota structure in memory yet, with the allocation in
> dquot_initialize() made to fail by fault injection (fail-nth):
> 
>    (p43_symlink,514,1):ocfs2_symlink:1846 ERROR: status = -12
>    kernel BUG at fs/ocfs2/dlmglue.c:857!
>    RIP: 0010:__ocfs2_cluster_unlock+0x108/0x110 [ocfs2]
>    Call Trace:
>     ocfs2_symlink+0x174/0x1910 [ocfs2]
>     vfs_symlink+0x86/0x180
> 
> With this patch the same test gets -ENOMEM from symlink(2) each time
> the allocation fails there, and the kernel keeps running.
> 
> Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
> warnings.
> 
> Fixes: 9c89fe0af826 ("ocfs2: Handle error from dquot_initialize()")
> Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>

Looks good to me
Reviewed-by: Heming Zhao <heming.zhao@suse.com>

> ---
>   fs/ocfs2/namei.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> The fix and this changelog were drafted with an AI coding assistant and
> checked by a separate AI review pass; I reviewed the analysis and the
> change before sending.
> 
> The test program and guest setup used for the reproduction above are not
> part of this patch; I can send them if that is useful.
> 
> diff --git a/fs/ocfs2/namei.c b/fs/ocfs2/namei.c
> index d8759605786c..a2f3a6a40f60 100644
> --- a/fs/ocfs2/namei.c
> +++ b/fs/ocfs2/namei.c
> @@ -1844,7 +1844,7 @@ static int ocfs2_symlink(const struct mnt_idmap *idmap,
>   	status = dquot_initialize(dir);
>   	if (status) {
>   		mlog_errno(status);
> -		goto bail;
> +		return status;
>   	}
>   
>   	sb = dir->i_sb;
> 
> base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2

