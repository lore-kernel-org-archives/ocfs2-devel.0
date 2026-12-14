Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275419;
	b=xpitxGmcrCf8ikgSSnSYWXX0h38I+lYKU6nEjr316iRYsIvw9uvXaBSnhzYHbZQ6ptaV
	 eogctUdV3C5+vhfCyRiueFpWB8Ntn4UIcaekPeoMVISbPZU05lBePeXh30SbCskxzLkk1
	 ww5OvOlH7U3+9XLRJYr2kqbOOlN0+U0Cvg/gPcne1BljKrT46RH7w4gogCVm6SdQnVRzQ
	 k6sPIJ5w/523kKn/xzylcmQAnZ4GH4dULtyxlJfiZR+HVERNVQKl+gdfg8KsJiWCuC9T7
	 DzTpMVkmu35wYtF/gsEg2l+XF9foPFJSWbBdqROyTGkJxdYiBnLF52oOfAoiWWJ/JQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275419;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type;
	bh=rFGFrHMzrIwUp0z5JtUv/l4GAJUG4a/Hv3ndyo+Fs6Y=;
	b=PFP+5PSQvhDOjQ5qfRyPW0gtM1zrHX4oXPX+7ThpOtE3VvbpPaVDdqzt7uAEsYB8rB6B
	 RucXWlLkWEkbBspfcTwrjgfMJlJLDrRn9+UoITvwL/j4RdJ9AAh6lk4mOCvk2bBvsqYrR
	 KQ4dEJ/h7sl+UWyJpx4Nc/OG+oMasXkKjuFOm15HxwEyoL+4P0N/nZ/2SqEWhrvvlgnkn
	 gjqUj2e4jGi3FK6/jaU87idq3dLQVUACBXcmEIMuQO5J6nADxgZ8iJ9iLA5p2+nG75vau
	 dfbcsUxkNDklf1TJSvv1jtcSI/2dqOHzNuyyLD1oxuZBUiey92LcnDDHK/LwYJzhY0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=R9rxTkwS;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8236A606A329
	for <ocfs2-devel@lists.linux.dev>; Mon, 14 Dec 2026 19:10:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8236A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=R9rxTkwS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797275417;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=rFGFrHMzrIwUp0z5JtUv/l4GAJUG4a/Hv3ndyo+Fs6Y=;
	b=R9rxTkwSERwNsdZLOoGFEZHjTm1+UoCX88BXuC31cGBDlOLWBdMXUmB1RTAt2GHu/cLQ/N
	eW3Q3TcNdF9ed0LBRrIzDTzoUECfFnKIlFosfsj+H/8jBp5rswq+2SY5sdtHTPH9mFjhCW
	KxyaM++Esd+mx+n+WOA2EklkRQKF6lo=
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com
 [74.125.224.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-372-N6pwZoXZPgOsMPqKGdRc6w-1; Mon, 14 Dec 2026 19:10:15 +0000
X-MC-Unique: N6pwZoXZPgOsMPqKGdRc6w-1
X-Mimecast-MFC-AGG-ID: N6pwZoXZPgOsMPqKGdRc6w_1797275415
Received: by mail-yx1-f72.google.com with SMTP id 956f58d0204a3-67c041acd09so5569620d50.3
        for <ocfs2-devel@lists.linux.dev>; Mon, 14 Dec 2026 11:10:15 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275415; x=1797880215;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rFGFrHMzrIwUp0z5JtUv/l4GAJUG4a/Hv3ndyo+Fs6Y=;
        b=KY2sVBm37YhdAhjvw0XIRVfPOOsX2Y+5yOFq9lYtCot9cYm9l7kdLnfzO8Q+7U56ym
         mOe52baFA3ug8lGAZ2K31judpZR9gffbuvL7TU+M4GP0w6SQms68D8XJlCXlEjvunuBh
         Hg9ODjaqDvYo1WtfAzEUAIup2JFG0jDuTdG+ze7R5R4kSNBTFZGmAX6dcr/DYsOJIW1M
         JDr82js64oPLXZgIEoyYcnLa+Jgul5OqPTZrZzK+spsqOEk9y46QUnb0QQepXCIfkoeb
         +KNFV7CKNF53ZHqk580Srq9UDK4VNT02+nP1oL840PMPN2XYm6QrRK8xYqJoZNSbOl45
         jrww==
X-Forwarded-Encrypted: i=1; AL+hErFzptENfMSE4pa3oYntCStnI+TE8tP2CHZa6GCkgQLwaXFVwpdHzze2WarwxvEm6iw0llJgEQQx9XIXrg==@lists.linux.dev
X-Gm-Message-State: AB4q+uGHr/4iieuEeXfw9MOQv2WeOGjZiCTxfhVHu8Fka3tz58vslWFW
	Qw9NVmG6M+7TNZ20y41m9yoYk7kNF45bMx3/Ly9Aa4HudDbCgJDjfaujSSXvOHsa05+fzgQvgjS
	nNbtuRsqcJIrMof/k1kpDdFak+MtzNUGhjIa6dTBHykSM/pta2BfM/n9fkpugeLDXlkSTrDS6Iv
	dP84Fe9ksxkxBQgPdnYOPwnNx3wi9yoi0Ts5xdoUc=
X-Gm-Gg: AZFdTZce6FU9n3TF5miLH6G1PAdJ62ShkXlVjxESiaszFTAzh0eVizD2v0oMhg+YSyZ
	OMNKPCpAvgVxW2ycXqlGNE74ZxWsQqMp5JLE26H1nbDU2SdvXw/L4t/h4IAAeIogP3rqAv5Nagy
	wFw2ZPzmzPz1ePCS5QiWm9QVdq/mgaeMVE98eT3vg743im8XrprmtG23Sckaykf0sXpnnjecvqg
	FK6xf2oi994AlzwbhHUJDJKLSDW9vlFDORm6I9R0qrMSw==
X-Received: by 2002:a05:690e:11c1:b0:67d:b995:a5af with SMTP id 956f58d0204a3-68067e16295mr2466114d50.116.1797275415174;
        Mon, 14 Dec 2026 11:10:15 -0800 (PST)
X-Received: by 2002:a05:690e:11c1:b0:67d:b995:a5af with SMTP id
 956f58d0204a3-68067e16295mr2466098d50.116.1797275414715; Mon, 14 Dec 2026
 11:10:14 -0800 (PST)
X-Mailing-List: ocfs2-devel@lists.linux.dev
List-Id: <ocfs2-devel.lists.linux.dev>
List-Post: <mailto:ocfs2-devel@lists.linux.dev>
List-Help: <mailto:ocfs2-devel+help@lists.linux.dev>
List-Subscribe: <mailto:ocfs2-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ocfs2-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ocfs2-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261214-work-fiemap-kbuf-v1-0-f7b64765130b@kernel.org> <20261214-work-fiemap-kbuf-v1-6-f7b64765130b@kernel.org>
In-Reply-To: <20261214-work-fiemap-kbuf-v1-6-f7b64765130b@kernel.org>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Mon, 14 Dec 2026 20:10:02 +0100
X-Gm-Features: Aa3M54q81AxzK5q0CBe70u0xA38VaSitncQ2tERB40OCIFM9ArxO8ZAEkeKLYJU
Message-ID: <CAHc6FU7xaLucNpiwT_MXLVU98uozRnKOCHcH4-YcroRN8rQ8Tw@mail.gmail.com>
Subject: Re: [PATCH 6/9] gfs2: don't handle page faults in gfs2_fiemap()
To: Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>, Christoph Hellwig <hch@lst.de>, linux-fsdevel@vger.kernel.org, 
	Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, linux-btrfs@vger.kernel.org, 
	linux-ext4@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, gfs2@lists.linux.dev, 
	ocfs2-devel@lists.linux.dev
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: ifPyhlcGW3WpdoRsC0JYsYfZUy5AvdprZKR51dBVRX4_1797275415
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 17:43, Christian Brauner <brauner@kernel.org> wrote:
> Commit e411d74cc5ba ("gfs2: fiemap page fault fix") disabled page faults
> around iomap_fiemap() and faulted in the extent array by hand because a
> page fault on the extent array could take the inode glock recursively.
>
> The extents are copied to userspace after ->fiemap() returned now so
> there can't be a page fault under the glock anymore. Remove it again.
>
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
> ---
>  fs/gfs2/inode.c | 16 ----------------
>  1 file changed, 16 deletions(-)
>
> diff --git a/fs/gfs2/inode.c b/fs/gfs2/inode.c
> index 2c2dc459c037..fccfa8d42873 100644
> --- a/fs/gfs2/inode.c
> +++ b/fs/gfs2/inode.c
> @@ -2206,14 +2206,6 @@ static int gfs2_getattr(const struct mnt_idmap *idmap,
>         return 0;
>  }
>
> -static bool fault_in_fiemap(struct fiemap_extent_info *fi)
> -{
> -       struct fiemap_extent __user *dest = fi->fi_extents_start;
> -       size_t size = sizeof(*dest) * fi->fi_extents_max;
> -
> -       return fault_in_safe_writeable((char __user *)dest, size) == 0;
> -}
> -
>  static int gfs2_fiemap(struct inode *inode, struct fiemap_extent_info *fieinfo,
>                        u64 start, u64 len)
>  {
> @@ -2223,22 +2215,14 @@ static int gfs2_fiemap(struct inode *inode, struct fiemap_extent_info *fieinfo,
>
>         inode_lock_shared(inode);
>
> -retry:
>         ret = gfs2_glock_nq_init(gl, LM_ST_SHARED, 0, &gh);
>         if (ret)
>                 goto out;
>
> -       pagefault_disable();
>         ret = iomap_fiemap(inode, fieinfo, start, len, &gfs2_iomap_ops);
> -       pagefault_enable();
>
>         gfs2_glock_dq_uninit(&gh);
>
> -       if (ret == -EFAULT && fault_in_fiemap(fieinfo)) {
> -               fieinfo->fi_extents_mapped = 0;
> -               goto retry;
> -       }
> -
>  out:
>         inode_unlock_shared(inode);
>         return ret;
>
> --
> 2.53.0

Reviewed-by: Andreas Gruenbacher <agruenba@redhat.com>

Thanks,
Andreas
